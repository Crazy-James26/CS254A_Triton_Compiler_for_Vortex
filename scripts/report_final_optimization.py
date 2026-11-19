#!/usr/bin/env python3
"""Publish the selected compiler matrix together with frozen T0/native coverage."""
import argparse
import csv
import datetime
import fcntl
import hashlib
import json
import math
import os
from pathlib import Path
import statistics
import sys

from report_r7 import archived

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records
from benchmarks.compare import matched_speedup


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def median(records, field, group='performance'):
    values = [r.get(group, {}).get(field) for r in records]
    values = [v for v in values if v is not None]
    return statistics.median(values) if values else None


def collect(gate, registry, records):
    by_id = {r['run_id']: r for r in records}
    freeze = json.loads((PROJECT/'reports/baseline60/freeze.json').read_text())
    baseline = PROJECT/'experiments/snapshots/BASELINE60_coverage.csv'
    assert sha(baseline) == freeze['experiments/snapshots/BASELINE60_coverage.csv']
    old = {(r['case_id'], r['implementation']): r for r in csv.DictReader(baseline.open())}
    final = {(r['case_id'], r['implementation']): r for r in gate['final_matrix']['cases']}
    cases = [f'gemm_{n}' for n in [64, 128, 256, 512, 1024]]
    cases += [f'attention_s{s}_d{d}' for d in [64, 128] for s in [64, 128, 256, 512, 1024]]
    rows, chosen = [], {}
    for case in cases:
        native = 'native_wgmma_dxa' if case.startswith('gemm') else 'native_unfused_tcu'
        for implementation in ['triton_t0', 'triton_t1', 'triton_t2', 'triton_t3', native]:
            key = case, implementation
            current = implementation in {'triton_t1', 'triton_t2', 'triton_t3'}
            selection = final[key] if current else old[key]
            status = selection['status']
            ids = ([selection['run_id']] if selection.get('verified') else []) if current else selection['run_ids'].split(';')
            found = [by_id[run] for run in ids]
            measured = [r for r in found if not r.get('warmup')]
            values = measured or found
            if found:
                shape = found[0]['shape']
            else:
                spec = json.loads((PROJECT/f"benchmarks/cases/{'gemm' if case.startswith('gemm') else 'attention'}.json").read_text())
                shape = next(c['shape'] for c in spec['cases'] if c['id'] == case)
            for record in found:
                assert record['input_sha256'] == registry['input_sha256'][case]
                assert record['hw_config_hash'] == registry['hw_config_hash']
                assert record['status'] == status
            passed = status == 'PASS'
            cycles = median(values, 'device_cycles') if passed else None
            if passed:
                assert all(r['correctness']['passed'] for r in values)
                assert cycles == int(selection['device_cycles'])
            workload = 'gemm' if case.startswith('gemm') else 'attention'
            flops = 2*shape['M']*shape['N']*shape['K'] if workload == 'gemm' else 4*math.prod(shape[n] for n in ['B', 'H', 'D'])*shape['S']**2
            row = dict(workload=workload, case_id=case, shape=shape, implementation=implementation,
                       label='Naive/T0' if implementation == 'triton_t0' else ('Native' if implementation == native else implementation.replace('triton_t', 'T')),
                       status=status, verified=passed, device_cycles=cycles,
                       flops_per_cycle=flops/cycles if cycles else None, native_speedup=None,
                       source_kind='final R10 selection' if current else 'frozen historical baseline',
                       run_ids=ids, sample_count=len(values) if passed else 0,
                       cycle_min=min(r['performance']['device_cycles'] for r in values) if passed else None,
                       cycle_max=max(r['performance']['device_cycles'] for r in values) if passed else None,
                       requested_timeout_seconds=max((r['requested_timeout_seconds'] for r in values), default=None),
                       source_sha256=values[0].get('source_sha256') if values else None,
                       hw_config_hash=registry['hw_config_hash'])
            for field in ['compile_time_ms', 'simulator_wall_time_ms', 'retired_instructions', 'tcu_retired_uops',
                          'lsu_retired_traces', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes',
                          'tcu_utilization', 'dxa_utilization']:
                row[field] = median(values, field)
            for field in ['code_size_bytes', 'shared_bytes']:
                row[field] = median(values, field, 'compiler_metrics')
            row['native_build_time_ms'] = median(values, 'native_build_time_ms', 'native_build')
            for field in ['max_abs_error', 'max_rel_error', 'nrmse']:
                errors = [r['correctness'].get(field) for r in values if r.get('correctness', {}).get(field) is not None]
                row[field] = max(errors) if passed and errors else None
            for field in ['compared_elements', 'output_sha256', 'reference_sha256']:
                row[field] = values[0]['correctness'].get(field) if passed else None
            rows.append(row)
            chosen[key] = values
    assert len(rows) == 75
    for row in rows:
        if row['status'] != 'PASS' or row['label'] == 'Native':
            continue
        native = 'native_wgmma_dxa' if row['workload'] == 'gemm' else 'native_unfused_tcu'
        baseline = next(r for r in rows if (r['case_id'], r['implementation']) == (row['case_id'], native))
        if baseline['status'] == 'PASS':
            for one in chosen[row['case_id'], native]:
                for two in chosen[row['case_id'], row['implementation']]:
                    matched_speedup(one, two)
            row['native_speedup'] = baseline['device_cycles']/row['device_cycles']
    return rows, chosen


def repeated(registry, records, rows):
    if 'repeat_validation' not in registry:
        return dict(passed=False, cases=[])
    info = registry['repeat_validation']
    manifest = json.loads(Path(info['manifest']).read_text())
    selected = [r for r in records if r.get('phase') == 'R10'
                and r.get('host_resources', {}).get('array_job_id') == info['array']]
    proofs = []
    for case in manifest['cases']:
        found = [r for r in selected if r['case_id'] == case['case_id'] and r['implementation'] == case['implementation']]
        measured = [r for r in found if not r['warmup']]
        target = next(r for r in rows if r['case_id'] == case['case_id'] and r['implementation'] == case['implementation'])
        valid = (len(found) == 4 and len(measured) == 3 and all(r['status'] == 'PASS' for r in found)
                 and all(r['source_sha256'] == registry['source_sha256']
                         and r['input_sha256'] == registry['input_sha256'][case['case_id']]
                         and r['tuning'] == case['tuning'] and archived(r, 'R10') for r in found))
        cycles = [r['performance']['device_cycles'] for r in measured if r['status'] == 'PASS']
        stable = len(cycles) == 3 and min(cycles) == max(cycles) == target['device_cycles']
        proofs.append(dict(case_id=case['case_id'], implementation=case['implementation'],
                           passed=bool(valid and stable), measured_cycles=cycles,
                           exact_cycles_reproduced=stable, run_ids=[r['run_id'] for r in found]))
    return dict(passed=len(proofs) == 6 and all(p['passed'] for p in proofs), cases=proofs)


def report(data, destination):
    def link(path): return os.path.relpath(PROJECT/path, destination.parent)
    def number(row):
        if row['status'] == 'PASS': return f"{int(row['device_cycles']):,}"
        return 'TIMEOUT (1 h)' if row['status'] == 'TIMEOUT' else row['status']
    rows = data['rows']
    selected = [r for r in rows if r['source_kind'] == 'final R10 selection']
    done = sum(r['status'] == 'PASS' for r in selected)
    title = '# Triton Compiler for Vortex: final implementation and evaluation'
    lines = [title, '', 'Jiahao Zhang and Qiangsheng Yin — CS254', '',
             f"Evidence snapshot: {data['generated_utc']}. Provisional: {data['provisional']}.", '',
             '## Scope and outcome', '',
             f'The selected T1/T2/T3 matrix has {done}/45 complete timed SimX runs with full CPU-output checks.',
             'It covers GEMM64/128/256/512/1024 and causal attention at S64/128/256/512/1024, D64/D128, B1/H8.',
             '2048 GEMM is outside this evaluation. Unfinished or interrupted runs never count as a numerical pass.',
             f"The combined75-cell table retains {sum(r['status']=='TIMEOUT' for r in rows)} historical T0/native timeouts;"]
    lines += ['these baseline timings remain unavailable. They are not relabelled as successful by proxy.', '',
              'The compiler lowers a supported TTIR subset structurally to cooperative C++, then uses Vortex LLVM',
              'to produce RV32 IR/assembly/device binaries. It does not dispatch by GEMM or attention kernel name.',
              'Masked loads/stores, pointwise arithmetic, loops, reductions and FP16/FP32 dots are tested.',
              'Unsupported forms fail explicitly. This is a version-pinned text-TTIR backend prototype, not a',
              'complete native TritonGPU lowering or a demonstration of arbitrary-GPU portability.', '',
              '## Hardware and baseline provenance', '',
              'All reported cycles use the same one-core RV32 Vortex model: four threads/warp,16 resident warps,',
              'issue width4,16KiB local memory, enabled WGMMA/TCU/DXA. This is the official multicast GEMM',
              'regression configuration selected in P0. Global defaults instead have four resident warps,',
              'issue width1 and disabled tensor/DMA extensions. RV32, warp width4 and16KiB are retained defaults.', '',
              'Naive/T0 is compiler-generated ordinary SIMT with tensor/DMA lowering disabled; it is a compiler',
              'ablation, not an independently tuned handwritten implementation. Native GEMM directly compiles',
              'the pinned official sgemm_tcu_wg_dxa_mcast/kernel.cpp with our common-input host driver.',
              'Native attention is our unfused transpose/QK/causal-softmax/PV implementation; both GEMMs reuse',
              'that upstream kernel. It materializes S×S intermediates and rounds normalized P to FP16.',
              'The fused compiler kernel rounds unnormalized block probabilities for PV. Attention speedups',
              'therefore include fusion, causal tile elimination and rounding-order differences, and do not',
              'establish superiority over the best equivalently fused handwritten kernel.', '',
              f"See [compiler scope]({link(Path('reports/compiler_scope.md'))}) and [baseline hashes]({link(Path('experiments/configs/native_artifacts.json'))}).", '',
              '## Five new rounds', '',
              '| Round | Accepted mechanism | Measured cycle reduction | Checks / pairs |',
              '| --- | --- | ---: | ---: |']
    for phase, mechanism, reduction, checks, pairs in data['rounds']:
        lines.append(f'| {phase} | {mechanism} | {reduction} | {checks} / {pairs} |')
    lines += ['', 'R6 preserves mutable/aliasing pointees while snapshotting launch values. R7 forms raw packed A',
              'fragments only in proved readonly regions, with rectangular full-tile and masked-tail paths.',
              'R8 reuses dead row state and stable non-carried loop yields. Its FP16 conversion preserves IEEE-RNE',
              'and the original device NaN payload policy; exp range specialization keeps the existing degree-eight',
              'FP32 approximation and operation order, with the original fallback outside[-87,0].',
              'R9 streams outer Q only when all writes form a terminal top-level epilogue. K prefetch uses two pinned',
              'banks/barrier1, serial V uses barrier2. Full BO128 removes duplicated QK/softmax work from BO64.',
              'R10 uses guarded paired FP16 reads, including direct K-major B placement, with scalar masked fallbacks.',
              'All65536 half bit patterns pass the paired-copy test. FP32-to-half tests cover245760 normal boundaries,',
              '8192 subnormal boundaries and2094 special values;34845 exp samples match original-device bits.',
              'These samples supplement the guarded arithmetic proof; they are not an exhaustive FP32 exp proof.', '',
              'Rejected attempts remain: early argument promotion missed its target; unguarded direct-A fragments',
              'regressed; three in-place B-packing designs regressed; the first R10 attention candidate improved',
              'only10.62% against its15% target. Thresholds were retained. Per-round controls, binary hashes,',
              'counter evidence, failures and accepted snapshots are linked from the goal queue.', '',
              '## Final policies and method', '',
              '| Workload | T1 | T2 | T3 |', '| --- | --- | --- | --- |',
              '| GEMM | BM16/BN8/BK64, direct A, paired packed B | Same tile, serial DXA | Same tile, two-stage A/B DXA |',
              '| Attention D64 | BN32/BO64/NRC16, direct Q/B and paired loads | BN32/BO64/NRC16, serial DXA | BN8/BO64/NRC8, K/V pipeline |',
              '| Attention D128 | BN16/BO128/NRC16, direct Q/B and paired loads | BN8/BO128/NRC16, serial DXA | BN8/BO128/NRC16, direct Q, K pipeline and serial V |', '',
              'NRC controls accumulator width. All attention variants use BM16, FP16 inputs/probabilities and',
              'FP32 scores/state. Tile policies differ, so T3/T2 comparisons combine scheduling and tile effects.',
              'The T3 source contains real next-iteration prefetch, but an overlap percentage is not measured.', '',
              'The CPU reference evaluates quantized inputs in float64. The unchanged elementwise criterion is',
              '|error|<=0.003+0.003·|reference|; small compiler probes also use1e-4. Each final selected record',
              'retains complete output size, output/reference hashes, error metrics, generated code and archives.',
              'All15 shape input hashes match frozen historical attempts. TCU and DXA work are independently',
              'calculated from grid/tile/causal bounds and checked against actual counters.', '',
              'One fresh worker/device is used per attempt. Final cells each have one timed sample. Six key small',
              f"cells additionally have one warmup and three measurements; repeat verification passed={data['repeat_validation']['passed']}.",
              'Warmup prepares compiler/host caches, not a persistent simulated-device cache. Compiler API time',
              'and host simulation duration remain separate from device cycles. Native build time is separate',
              'from Triton compile time. Large cells are not assigned statistical error bars from one sample.', '',
              'Builds and simulations run on c02/c03/c04 own scratch with8 host CPUs and1GiB per simulation.',
              'The model still has one GPU core. More allocated host CPUs do not create more simulated cores.',
              'New small deadlines are1200s; previously unsuccessful/large retries use3600s. Low-QOS preemptions',
              'are retained separately from timeouts; permitted default normal QOS is used for retries. Active',
              'jobs are never restarted merely because an observation call ends. Completed scratch is retired',
              'only after compilation archives are checked.', '',
              '## Complete size results', '', 'Values are device cycles. TIMEOUT retains a one-hour bound, not zero cycles.', '']
    for workload, dimension in [('gemm', None), ('attention', 64), ('attention', 128)]:
        lines += [f"### {'Square GEMM' if workload=='gemm' else f'Causal attention D={dimension}'}", '',
                  '| Size | Naive/T0 | T1 | T2 | T3 | Native |', '| ---: | ---: | ---: | ---: | ---: | ---: |']
        for size in [64, 128, 256, 512, 1024]:
            case = f'gemm_{size}' if workload == 'gemm' else f'attention_s{size}_d{dimension}'
            items = [r for r in rows if r['case_id'] == case]
            lines.append('| '+' | '.join([str(size)]+[number(r) for r in items])+' |')
        lines.append('')
    lines += ['FLOPs/cycle uses2MNK for GEMM and4BHS²D dense-equivalent work for every attention curve.',
              'Causal tile work and padded tensor operations differ from dense-equivalent FLOPs. No target MHz',
              'or TFLOPS conversion is assumed. Missing native pairs have no reported speedup.', '']
    for name, caption in [('gemm_cycles', 'GEMM cycles'), ('gemm_speedup', 'GEMM native/Triton'),
                          ('gemm_ablation', 'Selected T1/T2/T3 GEMM'), ('attention_cycles', 'Attention cycles'),
                          ('attention_speedup', 'Attention native/Triton'), ('counters', 'Measured counters and local memory'),
                          ('compilation', 'Compiler API time and device binary size'), ('rounds', 'Sequential optimization targets')]:
        lines += [f"![{caption}]({link(Path(f'reports/figures/final_{name}.png'))})", '']
    lines += ['## Remaining limits and next questions', '',
              'T2 generally remains faster than T3 in the selected results. A prefetch schedule alone does not',
              'establish latency hiding: double-buffer/local-memory costs and tile choices can outweigh overlap.',
              'Direct global Q fragments trade local capacity for repeated ordinary reads. The next useful study',
              'is a matched-tile pipeline ablation with validated overlap counters, followed by layout/register',
              'pressure and occupancy analysis. Static spill sites are not dynamic spill traffic, and LSU/DXA',
              'event counts are not DRAM-byte or utilization measurements. TCU/DXA utilization stays null.', '',
              'Portability beyond pinned RV32/warp4/TCU/DXA/16KiB is unverified. The compiler requires four-warps',
              'for the supported WGMMA geometry and reads core0 counters. Partial overlapping host views,',
              'arbitrary Triton operations and standard kernel[grid] launch syntax remain outside tested support.',
              'RTL crosschecking did not reach numerical execution because the pinned Verilator FPU DPI build',
              'failed with retained bounds-check errors. No RTL timing, FPGA board result or arbitrary-GPU claim',
              'is made. Historical P0–P6 and R1–R5 evidence remains intact.', '',
              '## Evidence and reproduction', '',
              f"- [Exact final invocations and policies]({link(Path('experiments/configs/R10_final.json'))})",
              f"- [Scheduling, retries and source/input hashes]({link(Path('experiments/configs/R10_final_submission.json'))})",
              f"- [All75 selected rows and metrics]({link(Path('experiments/summaries/R6_R10_final.csv'))})",
              f"- [Five-round goals and evidence]({link(Path('doc/optimization_goals_R6_R10.md'))})",
              f"- [R10 per-cell verification]({link(Path('reports/optimization_next/R10/acceptance.json'))})",
              f"- [Reproduction commands]({link(Path('reports/optimization_next/reproduction.md'))})", '']
    destination.write_text('\n'.join(lines))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--draft', action='store_true')
    args = parser.parse_args()
    gate = json.loads((PROJECT/'reports/optimization_next/R10/acceptance.json').read_text())
    if not args.draft and not gate['accepted']:
        raise RuntimeError('all R10 probes and45 final cells must pass before publishing a final report')
    registry = json.loads((PROJECT/'experiments/configs/R10_final_submission.json').read_text())
    stem = 'R6_R10_progress' if args.draft else 'R6_R10_delivery'
    raw = PROJECT/f'experiments/snapshots/{stem}_results.jsonl'
    if args.draft or not raw.exists():
        with (PROJECT/'experiments/results.jsonl').open('rb') as stream:
            fcntl.flock(stream, fcntl.LOCK_SH)
            raw.write_bytes(stream.read())
    records = load_records(raw)
    rows, chosen = collect(gate, registry, records)
    repeats = repeated(registry, records, rows)
    if not args.draft and not repeats['passed']:
        raise RuntimeError('the selected-binary warmup/repeat validation must finish first')
    rounds = []
    mechanisms = ['Launch values and copy loops', 'Readonly direct A fragments',
                  'Row state, exact casts and guarded exp', 'Full-output T3 and first-load K pipeline',
                  'Paired ordinary/packed B reads and direct B layout']
    for phase, mechanism in zip(range(6, 11), mechanisms):
        acceptance = json.loads((PROJECT/f'reports/optimization_next/R{phase}/acceptance.json').read_text())
        submission = json.loads((PROJECT/f'experiments/configs/R{phase}_submission.json').read_text())
        ratio = acceptance.get('t1_cycle_geomean_ratio', acceptance.get('target_cycle_ratio'))
        gain = (f'{100*(1-ratio):.2f}%' if ratio is not None else
                f"GEMM{100*(1-acceptance['t1_gemm_cycle_geomean_ratio']):.2f}%; "
                f"attention{100*(1-acceptance['t1_attention_cycle_ratio']):.2f}%")
        if phase == 10 and not acceptance['accepted']:
            mechanism += ' (small probes; full matrix pending)'
        rounds.append([f'R{phase}', mechanism, gain,
                       submission.get('expected_correctness_checks', 18 if phase == 6 else 21), acceptance['completed_pairs']])
    data = dict(provisional=args.draft, generated_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                raw_snapshot=str(raw.relative_to(PROJECT)), raw_snapshot_sha256=sha(raw),
                final_source_sha256=registry['source_sha256'], hw_config_hash=registry['hw_config_hash'],
                selected_complete=gate['final_matrix']['completed'], selected_expected=45,
                rows=rows, rounds=rounds, repeat_validation=repeats)
    summary = PROJECT/'experiments/summaries/R6_R10_final.json'
    summary.write_text(json.dumps(data, indent=2)+'\n')
    csv_path = summary.with_suffix('.csv')
    with csv_path.open('w', newline='') as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        for row in rows:
            writer.writerow(dict(row, shape=json.dumps(row['shape'], sort_keys=True), run_ids=';'.join(row['run_ids'])))
    target = PROJECT/('reports/optimization_next/progress_report.md' if args.draft else 'reports/final_report.md')
    report(data, target)
    if not args.draft:
        report(data, PROJECT/'reports/optimization_next/final_report.md')
    manifest = dict(provisional=args.draft, raw_snapshot=data['raw_snapshot'], raw_snapshot_sha256=data['raw_snapshot_sha256'],
                    final_source_sha256=registry['source_sha256'], hw_config_hash=registry['hw_config_hash'],
                    selected_complete=data['selected_complete'], selected_expected=45,
                    combined_pass=sum(r['status']=='PASS' for r in rows), combined_timeout=sum(r['status']=='TIMEOUT' for r in rows),
                    round_gates={f'R{i}': sha(PROJECT/f'reports/optimization_next/R{i}/acceptance.json') for i in range(6, 11)},
                    selected_runs={f"{r['case_id']}|{r['implementation']}": r['run_ids'] for r in rows},
                    artifacts={str(p.relative_to(PROJECT)): sha(p) for p in [raw, summary, csv_path, target]},
                    repeat_validation=repeats, figures={})
    code = {}
    for (case, implementation), found in chosen.items():
        if implementation not in {'triton_t1', 'triton_t2', 'triton_t3'} or not found:
            continue
        record = found[0]
        directory = Path(record['artifacts']['binary']).parent
        paths = [Path(record['artifacts']['binary']), directory/'kernel.elf', directory/'compiled_metadata.json']
        paths += [directory/f"{record['workload']}.{ext}" for ext in ['ttir', 'vxcpp', 'llir', 'asm']]
        paths += [directory/name for name in ['fp32_math.h', 'fp16_round.h', 'b_pack.h'] if (directory/name).exists()]
        code[f'{case}|{implementation}'] = {str(path.relative_to(PROJECT)): sha(path) for path in paths}
    manifest['selected_code_artifacts'] = code
    (PROJECT/'reports/optimization_next/final_manifest.json').write_text(json.dumps(manifest, indent=2)+'\n')
    print(json.dumps(dict(provisional=args.draft, selected_complete=data['selected_complete'],
                         combined_pass=manifest['combined_pass'], combined_timeout=manifest['combined_timeout'],
                         repeat_validation_passed=repeats['passed'], report=str(target))))


if __name__ == '__main__':
    main()
