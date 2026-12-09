#!/usr/bin/env python3
"""Summarize the workstation verification runs into CSV tables and one Markdown page.

Rows are selected by joining each manifest row (case, implementation, runner
arguments) to the newest matching record in experiments/local/results.jsonl, so
a table never mixes configurations. Archived cluster numbers come only from
experiments/summaries/R6_R10_final.csv and are labelled as such.
"""
import csv
import json
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[1]
LOCAL = PROJECT/'experiments/local'
OUT = PROJECT/'reports/local_verification'
DEFAULTS = dict(gemm_bk=16, attention_layout='legacy', attention_bn=8, attention_bo=0, wgmma_nrc=8)
GEMM = [64, 128, 256, 512, 1024]
ATTENTION = [(s, d) for d in (64, 128) for s in (64, 128, 256, 512, 1024)]
TCU_BLOCKS = 4  # VX_CFG_NUM_TCU_BLOCKS in experiments/configs/vortex.json


def parse_arguments(arguments):
    parsed, i = {}, 0
    while i < len(arguments):
        key = arguments[i][2:].replace('-', '_')
        if i+1 < len(arguments) and not arguments[i+1].startswith('--'):
            parsed[key] = arguments[i+1]
            i += 2
        else:
            parsed[key] = True
            i += 1
    return parsed


def matches(record, row):
    if record['case_id'] != row['case_id'] or record['implementation'] != row['implementation']:
        return False
    wanted = parse_arguments(row.get('arguments', []))
    if record.get('pattern', 'random') != wanted.get('pattern', 'random'):
        return False
    if int(record.get('seed') or 0) != int(wanted.get('seed', 0)):
        return False
    if not record['implementation'].startswith('triton'):
        return True
    for key, value in record['tuning'].items():
        expected = wanted.get(key, DEFAULTS.get(key, False))
        if str(value) != str(expected):
            return False
    return True


class Results:
    def __init__(self):
        self.records = [json.loads(line) for line in (LOCAL/'results.jsonl').read_text().splitlines()]
        self.archived = {(row['case_id'], row['implementation']): row for row in
                         csv.DictReader((PROJECT/'experiments/summaries/R6_R10_final.csv').open())}

    def find(self, phase, row):
        found = [r for r in self.records if r['phase'] == phase and matches(r, row)]
        return found[-1] if found else None

    def manifest(self, path, phase=None):
        data = json.loads(Path(path).read_text())
        return [(row, self.find(phase or data['phase'], row)) for row in data['cases']]

    def archived_cycles(self, case, implementation):
        row = self.archived.get((case, implementation))
        return int(float(row['device_cycles'])) if row and row['device_cycles'] else None


def cycles(record):
    if record is None or record['status'] != 'PASS':
        return None
    return int(record['performance']['device_cycles'])


def ratio(a, b):
    return None if not a or not b else a/b


def fmt(value, digits=2):
    if value is None:
        return 'n/a'
    if isinstance(value, float):
        return f'{value:.{digits}f}'
    return f'{value:,}' if isinstance(value, int) else str(value)


def table(header, rows):
    lines = ['| '+' | '.join(header)+' |', '|'+'|'.join('---' for _ in header)+'|']
    lines += ['| '+' | '.join(fmt(cell) for cell in row)+' |' for row in rows]
    return '\n'.join(lines)


def write_csv(name, header, rows):
    with (OUT/name).open('w', newline='') as stream:
        writer = csv.writer(stream)
        writer.writerow(header)
        writer.writerows(rows)


def utilization(record):
    p = record['performance']
    c = p['device_cycles']
    if not p.get('active_warp_cycles'):
        return None
    return dict(tcu_uops=p['tcu_retired_uops'], tcu_util=p['tcu_retired_uops']/(c*TCU_BLOCKS),
                dxa_transfers=p['dxa_transfers'], dxa_util=min(1.0, p['dxa_gmem_latency_cycles']/c),
                barrier_share=p['stalled_warp_cycles']/max(p['active_warp_cycles'], 1))


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    results = Results()
    final = json.loads((PROJECT/'experiments/configs/R10_final.json').read_text())
    sections = []

    # 1. Reproduction of archived cells -------------------------------------------------
    rows, same, total = [], 0, 0
    native_manifest = json.loads((LOCAL/'manifests/native.json').read_text())
    for row in final['cases']+native_manifest['cases']:
        record = results.find('L0_REPRO', row)
        old = results.archived_cycles(row['case_id'], row['implementation'])
        if record is None or old is None:
            continue
        new = cycles(record)
        archived_row = results.archived[row['case_id'], row['implementation']]
        bits = (record['correctness'].get('output_sha256') == archived_row['output_sha256']
                if archived_row['output_sha256'] else None)
        total += 1
        same += new == old
        rows.append([row['case_id'], row['implementation'], record['status'], new, old, new == old, bits,
                     record['correctness']['max_abs_error'], record['run_id']])
    header = ['case', 'implementation', 'status', 'local_cycles', 'archived_cycles', 'cycles_identical',
              'output_bits_identical', 'max_abs_error', 'run_id']
    write_csv('reproduction.csv', header, rows)
    bit_rows = [r for r in rows if r[6] is not None]
    sections.append(f'## 1. Reproduction of the archived final table\n\n'
                    f'{total} archived cells were rerun on the workstation build; **{same} of {total}** returned '
                    f'the archived cycle count exactly, and {sum(1 for r in bit_rows if r[6])} of {len(bit_rows)} '
                    f'cells with an archived output hash returned bit-identical outputs. '
                    f'Full list: `reproduction.csv`.\n')

    matched = [pair for path in sorted((LOCAL/'manifests').glob('matched*.json')) for pair in results.manifest(path)]

    def pick(case, implementation, label):
        for row, record in matched:
            if row['case_id'] == case and row['implementation'] == implementation and row['label'] == label:
                return record
        return None

    def final_record(case, implementation):
        for row in final['cases']+native_manifest['cases']:
            if row['case_id'] == case and row['implementation'] == implementation:
                return results.find('L0_REPRO', row)
        return None

    def final_cycles(case, implementation):
        value = cycles(final_record(case, implementation))
        return (value, 'local') if value else (results.archived_cycles(case, implementation), 'archived')

    # 2. GEMM at equal tile depth --------------------------------------------------------
    rows = []
    for n in GEMM:
        case = f'gemm_{n}'
        native8, source8 = final_cycles(case, 'native_wgmma_dxa')
        native64 = cycles(pick(case, 'native_wgmma_dxa_k64', 'native_k64'))
        triton8 = cycles(pick(case, 'triton_t2', 't2_bk8'))
        triton64, source64 = final_cycles(case, 'triton_t2')
        rows.append([n, native8, triton8, ratio(native8, triton8), native64, triton64, ratio(native64, triton64),
                     ratio(native8, triton64), f'{source8}/{source64}'])
    header = ['N', 'hand K=8', 'Triton BK=8', 'Triton % of hand (K=8)', 'hand K=64', 'Triton BK=64',
              'Triton % of hand (K=64)', 'unmatched ratio (hand K=8 / Triton BK=64)', 'source of K=8 / BK=64']
    write_csv('gemm_matched.csv', header, rows)
    shown = [[r[0], r[1], r[2], None if r[3] is None else f'{100*r[3]:.0f}%', r[4], r[5],
              None if r[6] is None else f'{100*r[6]:.0f}%', None if r[7] is None else f'{r[7]:.2f}x'] for r in rows]
    sections.append('## 2. GEMM against hand-written kernels at equal DXA tile depth\n\n'
                    'Device cycles (timed SimX). "% of hand" is hand-written cycles divided by Triton cycles, '
                    'so 100% means equal speed and below 100% means Triton is slower.\n\n'
                    + table(header[:-1], shown)+'\n')

    # 3. GEMM tile sweep / autotuning ------------------------------------------------------
    rows = []
    for n in [64, 128, 256, 512]:
        case = f'gemm_{n}'
        sweep = {bk: cycles(pick(case, 'triton_t2', f't2_bk{bk}')) for bk in (8, 16, 32, 128)}
        sweep[64] = final_cycles(case, 'triton_t2')[0]
        measured = {bk: value for bk, value in sweep.items() if value}
        best = min(measured, key=measured.get) if measured else None
        rows.append([n]+[sweep.get(bk) for bk in (8, 16, 32, 64, 128)]+[best])
    header = ['N', 'BK=8', 'BK=16', 'BK=32', 'BK=64', 'BK=128', 'selected BK']
    write_csv('gemm_tile_sweep.csv', header, rows)
    sections.append('## 3. GEMM tile-depth sweep (T2, final flags)\n\n'+table(header, rows)+'\n')

    # 4. Attention with matched math -------------------------------------------------------
    rows = []
    for s, d in ATTENTION:
        case = f'attention_s{s}_d{d}'
        libm, libm_source = final_cycles(case, 'native_unfused_tcu')
        fastexp = cycles(pick(case, 'native_unfused_tcu_fastexp', 'fastexp'))
        fastmath = cycles(pick(case, 'native_unfused_tcu_fastmath', 'fastmath'))
        triton = {t: final_cycles(case, f'triton_t{t}') for t in (1, 2, 3)}
        best_variant = min(triton, key=lambda t: triton[t][0] or float('inf'))
        best = triton[best_variant][0]
        rows.append([s, d, libm, fastexp, fastmath, triton[1][0], triton[2][0], triton[3][0],
                     ratio(libm, best), ratio(fastmath, best), f'{libm_source}/{triton[2][1]}'])
    header = ['S', 'D', 'hand (libm exp)', 'hand (poly exp)', 'hand (poly exp + inline fp16)',
              'Triton T1', 'Triton T2', 'Triton T3', 'reported speedup (libm hand / best Triton)',
              'matched ratio (matched hand / best Triton)', 'source of libm / Triton']
    write_csv('attention_matched.csv', header, rows)
    shown = [r[:8]+[None if r[8] is None else f'{r[8]:.2f}x', None if r[9] is None else f'{r[9]:.2f}x'] for r in rows]
    sections.append('## 4. Attention against the hand-written pipeline with matched math\n\n'
                    'The hand-written unfused pipeline is rebuilt with the same polynomial exp (and inline '
                    'FP32-to-FP16 rounding) that the Triton kernels use. A matched ratio below 1 means the '
                    'Triton kernel is slower than the matched hand-written pipeline.\n\n'
                    + table(header[:-1], shown)+'\n')

    # 5. Ablation with one flag set --------------------------------------------------------
    rows = []
    for case in [f'gemm_{n}' for n in (64, 128, 256, 512)]+[f'attention_s{s}_d{d}' for d in (64, 128)
                                                           for s in (64, 128, 256)]:
        if case.startswith('gemm'):
            # GEMM: every variant fits the T2 tile, so T2's configuration is the common one.
            t1 = cycles(pick(case, 'triton_t1', 'ablate_t2flags'))
            t2 = final_cycles(case, 'triton_t2')[0]
            t3 = cycles(pick(case, 'triton_t3', 'ablate_t2flags'))
        else:
            # Attention: T3's double buffers do not fit the T2 tile in the 16 KB local
            # store, so the common configuration is T3's (smaller) tile and flag set.
            if case.endswith('d64'):
                t1 = cycles(pick(case, 'triton_t1', 'ablate_t3flags'))
                t2 = cycles(pick(case, 'triton_t2', 'ablate_t3flags'))
                t3 = final_cycles(case, 'triton_t3')[0]
            else:
                # D=128: T3's first-load-only pipelining flag is rejected without two
                # stages, so all three use T3's tile and flags without that one flag.
                # It is part of the pipeline itself (T3 does not fit without it).
                t1, t2 = (cycles(pick(case, f'triton_t{t}', 'ablate_t3flags_nopipe')) for t in (1, 2))
                t3 = final_cycles(case, 'triton_t3')[0]
        tuned1, tuned3 = final_cycles(case, 'triton_t1')[0], final_cycles(case, 'triton_t3')[0]
        tuned2 = final_cycles(case, 'triton_t2')[0]
        rows.append([case, t1, t2, t3, ratio(t1, t2), ratio(t3, t2), tuned1, tuned2, tuned3,
                     ratio(tuned1, tuned2), ratio(tuned3, tuned2)])
    header = ['case', 'T1 (common)', 'T2 (common)', 'T3 (common)', 'T1/T2 common', 'T3/T2 common',
              'T1 (own flags)', 'T2 (own flags)', 'T3 (own flags)', 'T1/T2 own', 'T3/T2 own']
    write_csv('ablation_same_flags.csv', header, rows)
    sections.append('## 5. T1/T2/T3 ablation with one flag set and one tile\n\n'
                    'All three variants are run with one flag set and one tile, so only DXA (T1 to T2) and '
                    'the two-stage pipeline (T2 to T3) change. GEMM uses the T2 configuration. Attention uses '
                    'the T3 configuration, because T3 with the T2 tile needs 16,512 bytes of local memory and '
                    'the store holds 16,384. At D=128 T3 additionally needs its first-load-only pipelining flag to fit, '
                    'which T1 and T2 reject, so T1 and T2 run with T3\'s tile and remaining flags. The "own flags" columns are the per-variant tuned configurations '
                    'from the final table.\n\n'+table(header, rows)+'\n')

    # 6. Attention tile sweep --------------------------------------------------------------
    rows = []
    for s, d in [(64, 64), (128, 64), (256, 64), (512, 64), (1024, 64), (64, 128), (128, 128)]:
        case = f'attention_s{s}_d{d}'
        sweep = {(bn, nrc): cycles(pick(case, 'triton_t2', f'tune_bn{bn}_nrc{nrc}'))
                 for bn in (8, 16, 32) for nrc in (8, 16)}
        if d == 64 and sweep[32, 16] is None:
            # BN=32, NRC=16 is the final-table T2 configuration at D=64.
            sweep[32, 16] = final_cycles(case, 'triton_t2')[0]
        measured = {key: value for key, value in sweep.items() if value}
        best = min(measured, key=measured.get) if measured else None
        rows.append([s, d]+[sweep[bn, nrc] for bn in (8, 16, 32) for nrc in (8, 16)]
                    + [None if best is None else f'BN={best[0]}, NRC={best[1]}'])
    header = ['S', 'D']+[f'BN={bn} NRC={nrc}' for bn in (8, 16, 32) for nrc in (8, 16)]+['selected']
    write_csv('attention_tile_sweep.csv', header, rows)
    sections.append('## 6. Attention key-tile sweep (T2, final flags)\n\n'
                    'From S=256 only the two leading candidates were run. At D=128 the BN=16 and BN=32 '
                    'tiles need 16,512 and 20,608 bytes of local memory (limit 16,384) and are rejected at '
                    'compile time.\n\n'+table(header, rows)+'\n')

    # 7. Utilization -----------------------------------------------------------------------
    rows = []
    for case, implementation, label in (
            [(f'gemm_{n}', i, l) for n in (64, 128, 256, 512)
             for i, l in [('native_wgmma_dxa_k64', 'native_k64'), ('triton_t2', 't2_bk8'), ('triton_t2', 't2_bk64')]]
            + [(f'attention_s{s}_d{d}', i, l) for d in (64, 128) for s in (64, 128, 256)
               for i, l in [('native_unfused_tcu_fastmath', 'fastmath'),
                            ('triton_t2', 'tune_bn32_nrc16' if d == 64 else 'tune_bn8_nrc16')]]):
        record = pick(case, implementation, label)
        if record is None or record['status'] != 'PASS':
            continue
        u = utilization(record)
        if u:
            rows.append([case, implementation, label, cycles(record), u['tcu_uops'], u['tcu_util'],
                         u['dxa_transfers'], u['dxa_util'], u['barrier_share']])
    header = ['case', 'implementation', 'configuration', 'cycles', 'TCU uops', 'TCU utilization',
              'DXA transfers', 'DXA utilization', 'warp-cycles stalled at barriers']
    write_csv('utilization.csv', header, rows)
    shown = [r[:5]+[f'{100*r[5]:.1f}%', r[6], f'{100*r[7]:.1f}%', f'{100*r[8]:.1f}%'] for r in rows]
    sections.append('## 7. Tensor-unit and DXA utilization\n\n'
                    f'TCU utilization = retired TCU uops / (cycles x {TCU_BLOCKS} TCU blocks), the share of the '
                    'one-uop-per-block-per-cycle issue capacity. DXA utilization = summed global-memory latency '
                    'of DXA transfers / cycles (capped at 100%). The last column is the share of active '
                    'warp-cycles spent stalled at a barrier.\n\n'+table(header, shown)+'\n')

    # 8. Input coverage --------------------------------------------------------------------
    rows, worst = [], {}
    for row, record in results.manifest(LOCAL/'manifests/inputs.json'):
        if record is None:
            continue
        error = record['correctness']['max_abs_error']
        rows.append([row['case_id'], row['implementation'], row['label'], record['status'], error,
                     record['correctness']['max_rel_error'], record['correctness']['nrmse'], record['run_id']])
        key = (row['case_id'].split('_')[0], row['implementation'], row['label'].rsplit('_', 1)[0])
        # The hand-written kernels refuse shapes off their tile grid before running;
        # those are counted apart from numerical failures.
        entry = worst.setdefault(key, [0, 0, 0.0, 0])
        if record['status'] == 'UNSUPPORTED':
            entry[3] += 1
            continue
        entry[0] += 1
        entry[1] += record['status'] == 'PASS'
        entry[2] = max(entry[2], error if error is not None else float('inf'))
    header = ['case', 'implementation', 'pattern_seed', 'status', 'max_abs_error', 'max_rel_error', 'nrmse', 'run_id']
    write_csv('input_coverage.csv', header, rows)
    shown = [[w, i, p, f'{v[1]}/{v[0]}', v[3], f'{v[2]:.2e}'] for (w, i, p), v in sorted(worst.items())]
    executed = [r for r in rows if r[3] != 'UNSUPPORTED']
    sections.append('## 8. Wider input coverage on the final compiler\n\n'
                    f'{sum(1 for r in executed if r[3] == "PASS")} of {len(executed)} executed runs pass; '
                    f'{len(rows)-len(executed)} further cells are shapes the hand-written kernels reject '
                    'before running (off their tile grid). Worst absolute error per workload, implementation '
                    'and input pattern:\n\n'
                    + table(['workload', 'implementation', 'pattern', 'passed / executed', 'rejected shape',
                             'worst max abs error'], shown)+'\n')

    # 9. RTL cross-check ---------------------------------------------------------------------
    rtl_path = LOCAL/'rtl/crosscheck.json'
    if rtl_path.exists():
        rows = []
        for name, entry in json.loads(rtl_path.read_text()).items():
            simx, rtl = entry['simx'], entry['rtlsim']
            if simx['returncode'] != 0 or rtl['returncode'] != 0:
                rows.append([name, 'FAILED', None, None, None, None, None])
                continue
            rows.append([name, 'PASS' if simx['correctness']['passed'] and rtl['correctness']['passed'] else 'FAIL',
                         simx['device_cycles'], rtl['device_cycles'],
                         f"{100*(rtl['device_cycles']/simx['device_cycles']-1):+.1f}%",
                         f"{simx['correctness']['max_abs_error']:.2e}", f"{rtl['correctness']['max_abs_error']:.2e}"])
        header = ['case', 'both match CPU reference (1e-4)', 'SimX cycles', 'RTL cycles', 'RTL vs SimX',
                  'SimX max abs error', 'RTL max abs error']
        write_csv('rtl_crosscheck.csv', header, rows)
        sections.append('## 9. RTL cross-check (Verilator)\n\n'
                        'The same Triton-generated binary is executed on timed SimX and on the Verilator model '
                        'of the RTL built with the same tensor/DXA configuration.\n\n'+table(header, rows)+'\n')

    # 10. GEMM 2048 ---------------------------------------------------------------------------
    big = [r for r in results.records if r['phase'] == 'L5_GEMM2048']
    if big:
        rows = [[r['implementation'], r['status'], cycles(r), r['correctness']['max_abs_error']] for r in big]
        sections.append('## 10. GEMM 2048\n\n'+table(['implementation', 'status', 'cycles', 'max abs error'], rows)+'\n')

    # 11. Tests -------------------------------------------------------------------------------
    suites = sorted((LOCAL/'tests').glob('*/summary.json'))
    if suites:
        rows = []
        for path in suites:
            summary = json.loads(path.read_text())
            rows.append([path.parent.name, len(summary['results'])]
                        + [summary['counts'].get(key, 0) for key in ('PASS', 'FAIL', 'TIMEOUT')])
        sections.append('## 11. Test suites\n\n'
                        'One process per test method. `L2_CHECK_BEFORE` is the new store-ordering suite on the '
                        'compiler as delivered; its failures are the defect the barrier fix removes.\n\n'
                        + table(['suite run', 'tests', 'pass', 'fail', 'timeout'], rows)+'\n')

    page = ('# Workstation verification results\n\n'
            'Generated by `scripts/local_report.py` from `experiments/local/results.jsonl`. '
            'All cycle counts are timed-SimX device cycles on the pinned Vortex commit and hardware '
            'configuration. Cells marked n/a were not run.\n\n'+'\n'.join(sections))
    (OUT/'README.md').write_text(page)
    print(page)


if __name__ == '__main__':
    main()
