"""Select measured, comparable runs and retain the full coverage matrix."""
import csv
import hashlib
import json
from pathlib import Path
import re
import statistics
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from benchmarks.records import load_records
from benchmarks.compare import matched_speedup

# Preserve the original delivery while optimization appends new raw records.
RAW_RESULTS = ROOT/'experiments/snapshots/P0_P6_results.jsonl'
if not RAW_RESULTS.exists(): RAW_RESULTS = ROOT/'experiments/results.jsonl'


def timestamp(record):
    match = re.search(r'\d{8}T\d{12}Z', record['run_id'])
    return match[0] if match else record['run_id']


def median(values):
    known = [value for value in values if value is not None]
    return statistics.median(known) if known else None


def write_csv(path, rows):
    with path.open('w') as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)


def collect():
    cases = []
    for workload in ['gemm', 'attention']:
        cases.extend(json.loads((ROOT/f'benchmarks/cases/{workload}.json').read_text())['cases'])
    records = load_records(RAW_RESULTS)
    hardware = json.loads((ROOT/'experiments/configs/vortex.json').read_text())['variants']['tensor_dxa']['sha256']
    phases = {f'P{i}': i for i in range(7)}
    selected, rows = {}, []
    for case in cases:
        implementations = (['native_wgmma_dxa', 'triton_t0', 'triton_t1', 'triton_t2']
                           if case['workload'] == 'gemm' else
                           ['native_unfused_tcu', 'triton_t0', 'triton_t2'])
        for implementation in implementations:
            found = [r for r in records if r.get('case_id') == case['id']
                     and r.get('implementation') == implementation and r.get('simulator') == 'simx_timed'
                     and r.get('hw_config_hash') == hardware and r.get('pattern') == 'random'
                     and r.get('seed') == 0 and not r.get('warmup')]
            row = dict(case_id=case['id'], workload=case['workload'], primary=case['primary'],
                       shape=json.dumps(case['shape'], sort_keys=True), implementation=implementation,
                       status='NOT_RUN', phase=None, samples=0, device_cycles=None, min_cycles=None,
                       max_cycles=None, flops_per_cycle=None, compile_time_ms=None,
                       simulator_wall_time_ms=None, code_size_bytes=None, shared_bytes=None,
                       retired_instructions=None, tcu_retired_uops=None, lsu_retired_traces=None,
                       dxa_transfers=None, dxa_gmem_reads=None, dxa_lmem_writes=None,
                       tcu_utilization=None, dxa_utilization=None,
                       max_abs_error=None, max_rel_error=None, nrmse=None, run_ids='', reason='')
            if found:
                phase = max((r['phase'] for r in found), key=lambda p: phases[p])
                pool = [r for r in found if r['phase'] == phase]
                latest = max(pool, key=timestamp)
                pool = [r for r in pool if r.get('source_sha256') == latest.get('source_sha256')]
                passing = [r for r in pool if r['status'] == 'PASS']
                pool = passing or pool
                latest = max(pool, key=timestamp)
                row.update(status=latest['status'], phase=phase,
                           run_ids=';'.join(r['run_id'] for r in pool),
                           reason=latest.get('reason', ''))
                selected[case['id'], implementation] = latest
                if passing:
                    cycles = [r['performance']['device_cycles'] for r in pool]
                    assert all(value is not None and value > 0 for value in cycles)
                    row.update(samples=len(pool), device_cycles=median(cycles),
                               min_cycles=min(cycles), max_cycles=max(cycles))
                    shape = case['shape']
                    operations = (2*shape['M']*shape['N']*shape['K'] if case['workload'] == 'gemm' else
                                  4*shape['B']*shape['H']*shape['S']**2*shape['D'])
                    row['flops_per_cycle'] = operations/row['device_cycles']
                    for key in ['retired_instructions', 'tcu_retired_uops', 'lsu_retired_traces',
                                'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes',
                                'compile_time_ms', 'simulator_wall_time_ms']:
                        row[key] = median([r['performance'].get(key) for r in pool])
                    for key in ['code_size_bytes', 'shared_bytes']:
                        row[key] = median([r.get('compiler_metrics', {}).get(key) for r in pool])
                    for key in ['max_abs_error', 'max_rel_error', 'nrmse']:
                        known = [r['correctness'].get(key) for r in pool if r['correctness'].get(key) is not None]
                        row[key] = max(known) if known else None
                else:
                    row['compile_time_ms'] = latest['performance'].get('compile_time_ms')
            else:
                row['reason'] = ('only GEMM 64 was selected for the T0 performance ablation'
                                 if implementation == 'triton_t0' else 'no finalized record yet')
            rows.append(row)
    pairs = []
    for case in cases:
        native = 'native_wgmma_dxa' if case['workload'] == 'gemm' else 'native_unfused_tcu'
        for implementation in ['triton_t1', 'triton_t2'] if case['workload'] == 'gemm' else ['triton_t2']:
            one, two = selected.get((case['id'], native)), selected.get((case['id'], implementation))
            if one and two and one['status'] == two['status'] == 'PASS':
                matched_speedup(one, two)  # Validate input, precision, mode and hardware identity.
                n = next(r for r in rows if r['case_id'] == case['id'] and r['implementation'] == native)
                t = next(r for r in rows if r['case_id'] == case['id'] and r['implementation'] == implementation)
                pairs.append(dict(case_id=case['id'], implementation=implementation,
                                  native_cycles=n['device_cycles'], triton_cycles=t['device_cycles'],
                                  speedup=n['device_cycles']/t['device_cycles'],
                                  native_run_ids=n['run_ids'], triton_run_ids=t['run_ids']))
    primary = [row for row in rows if row['primary'] and row['implementation'] == 'triton_t2']
    assert len(primary) == 16
    if '--draft' not in sys.argv:
        assert all(row['status'] != 'NOT_RUN' for row in primary)
    return cases, records, rows, pairs


def main():
    cases, records, rows, pairs = collect()
    destination = ROOT/'experiments/summaries'
    write_csv(destination/'final_results.csv', rows)
    write_csv(destination/'matched_speedups.csv', pairs)
    tiles = [r for r in records if r.get('implementation') in {'triton_t2_tile', 'triton_t2_tile_reuse'}]
    if tiles:
        tile_rows = []
        for depth, reuse in sorted({(r['constants']['BK'], r['options'].get('reuse_local_buffers', False)) for r in tiles}):
            group = [r for r in tiles if (r['constants']['BK'], r['options'].get('reuse_local_buffers', False)) == (depth, reuse)]
            assert len({r['compilation_hash'] for r in group}) == 1
            assert len({json.dumps(r['input_sha256'], sort_keys=True) for r in group}) == 1
            latest = group[-1]
            tile_rows.append(dict(BK=depth, reuse=reuse, status=latest['status'], samples=len(group),
                cycles=median([r['performance'].get('device_cycles') for r in group]),
                shared_bytes=latest.get('metadata', {}).get('shared'),
                dxa_transfers=latest['performance'].get('dxa_transfers'),
                tcu_uops=latest['performance'].get('tcu_retired_uops'), run_ids=';'.join(r['run_id'] for r in group)))
        write_csv(destination/'tile_ablation.csv', tile_rows)
    output = dict(cases=cases, rows=rows, pairs=pairs)
    (destination/'final_results.json').write_text(json.dumps(output, indent=2)+'\n')
    primary = [r for r in rows if r['primary'] and r['implementation'] == 'triton_t2']
    table = ['# Primary T2 coverage', '',
             '| Case | Status | Device cycles | Max absolute error | Selected runs |',
             '| --- | --- | ---: | ---: | --- |']
    for row in primary:
        cycles = f"{row['device_cycles']:,.0f}" if row['device_cycles'] is not None else '—'
        error = f"{row['max_abs_error']:.3g}" if row['max_abs_error'] is not None else '—'
        run = row['run_ids'].split(';')[-1]
        links = (f'[{row["phase"]}, n={row["samples"]}](../experiments/runs/{row["phase"]}/{run}/result.json)'
                 if run else 'no finalized record')
        table.append(f'| {row["case_id"]} | {row["status"]} | {cycles} | {error} | {links} |')
    table += ['', 'TIMEOUT means numerically unverified within the recorded deadline. '
              'A previous short timeout does not invalidate a later complete passing run.', '']
    (ROOT/'reports/results_tables.md').write_text('\n'.join(table))
    raw = RAW_RESULTS
    manifest = dict(raw_results_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),
                    raw_records=sum(bool(line.strip()) for line in raw.read_text().splitlines()),
                    effective_records=len(records), selected_primary_cases=len(primary),
                    primary_pass=sum(r['status'] == 'PASS' for r in primary),
                    selected_run_ids=sorted({run for row in rows for run in row['run_ids'].split(';') if run}),
                    provisional='--draft' in sys.argv,
                    policy='latest phase/source group; median passing non-warmup seed-0 random timed cycles; '
                           'otherwise latest explicit status; null missing measurements')
    (ROOT/'reports/evaluation_manifest.json').write_text(json.dumps(manifest, indent=2)+'\n')
    print(json.dumps({key: manifest[key] for key in ['raw_records', 'selected_primary_cases', 'primary_pass']}))


if __name__ == '__main__':
    main()
