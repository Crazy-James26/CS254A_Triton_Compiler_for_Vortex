#!/usr/bin/env python3
"""Verify the final round's paired probes and complete selected size matrix."""
import hashlib
import csv
import json
import math
from pathlib import Path
import sys

from report_r7 import archived

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records


def final_matrix(records):
    manifest_path = PROJECT/'experiments/configs/R10_final.json'
    submission_path = PROJECT/'experiments/configs/R10_final_submission.json'
    if not manifest_path.exists() or not submission_path.exists():
        return dict(accepted=False, completed=0, expected=45, cases=[])
    manifest, submission = (json.loads(path.read_text()) for path in [manifest_path, submission_path])
    expected = {(c['case_id'], c['implementation']) for c in manifest['cases']}
    required = {(f'gemm_{n}', f'triton_t{tier}') for n in [64, 128, 256, 512, 1024]
                for tier in [1, 2, 3]}
    required |= {(f'attention_s{s}_d{d}', f'triton_t{tier}')
                 for s in [64, 128, 256, 512, 1024] for d in [64, 128] for tier in [1, 2, 3]}
    assert len(manifest['cases']) == len(expected) == 45 and expected == required
    policies = {(c['case_id'], c['implementation']): c for c in manifest['cases']}
    arrays = set(submission['arrays'])
    selected = [r for r in records if r.get('phase') == 'R10'
                and r['host_resources']['array_job_id'] in arrays]
    preferred = submission.get('preferred_arrays', {})
    latest = {}
    for row in selected:
        key = row['case_id'], row['implementation']
        assigned = preferred.get('|'.join(key))
        if assigned is None or row['host_resources']['array_job_id'] == assigned:
            latest[key] = row
    by_id = {r['run_id']: r for r in records}
    rows, valid = [], True
    for key in sorted(expected):
        row = latest.get(key)
        if row is None or row['status'] != 'PASS':
            rows.append(dict(case_id=key[0], implementation=key[1],
                             status=row['status'] if row else 'AWAITING_RESULT', verified=False))
            valid = False
            continue
        metrics = row['compiler_metrics']
        shape = row['shape']
        if row['workload'] == 'gemm':
            elements = shape['M']*shape['N']
            output_shape = [shape['M'], shape['N']]
            tile = metrics['tile']
            tiles = math.ceil(shape['M']/16)*math.ceil(shape['N']/8)*math.ceil(shape['K']/tile['BK'])
            tcu = tiles*(tile['BK']//8)*4*16
            dxa = 0 if key[1] == 'triton_t1' else tiles*2
        else:
            elements = math.prod(shape[name] for name in ['B', 'H', 'S', 'D'])
            output_shape = [shape[name] for name in ['B', 'H', 'S', 'D']]
            bn, bo = metrics['tile']['BN'], metrics['tile']['BO']
            queries = math.ceil(shape['S']/16)
            keys = sum(math.ceil(min((i+1)*16, shape['S'])/bn) for i in range(queries))
            heads, outputs = shape['B']*shape['H'], math.ceil(shape['D']/bo)
            tcu = 64*(bn//8)*((shape['D']//8)+(bo//8))*heads*outputs*keys
            dxa = (0 if key[1] == 'triton_t1' else heads*outputs*
                   ((0 if row['tuning']['stream_outer_a'] else queries)+2*keys))
        proof = (row['source_sha256'] == submission['source_sha256']
                 and row['hw_config_hash'] == submission['hw_config_hash']
                 and row['vortex_commit'] == submission['vortex_commit']
                 and row['triton_commit'] == submission['triton_commit']
                 and row['input_sha256'] == submission['input_sha256'][key[0]]
                 and row['tuning'] == policies[key]['tuning'] and shape == policies[key]['shape']
                 and row['pattern'] == 'random' and row['seed'] == 0 and row['dtype'] == 'fp16_accfp32'
                 and row['host_resources']['requested_cpus'] == '8'
                 and row['simulator'] == 'simx_timed' and row['correctness']['passed']
                 and row['correctness']['compared_elements'] == elements
                 and row['correctness']['output_shape'] == output_shape
                 and row['correctness']['reference_dtype'] == 'float64'
                 and row['correctness']['atol'] == row['correctness']['rtol'] == 0.003
                 and len(row['correctness']['output_sha256']) == len(row['correctness']['reference_sha256']) == 64
                 and row['performance']['device_cycles'] > 0 and metrics['shared_bytes'] <= 16384
                 and metrics['expected_tcu_retired_uops'] == row['performance']['tcu_retired_uops'] == tcu
                 and metrics['expected_dxa_transfers'] == row['performance']['dxa_transfers'] == dxa
                 and archived(row, 'R10'))
        profile = by_id[policies[key]['profile_run_id']]
        if row['tuning'] == profile['tuning'] and (row['workload'] == 'gemm' or key[0] == profile['case_id']):
            # GEMM dimensions are runtime arguments; its selected binary is shared across sizes.
            proof &= (hashlib.sha256(Path(row['artifacts']['binary']).read_bytes()).hexdigest()
                      == hashlib.sha256(Path(profile['artifacts']['binary']).read_bytes()).hexdigest())
            if key[0] == profile['case_id']:
                proof &= row['performance']['device_cycles'] == profile['performance']['device_cycles']
        options = metrics['compiler_options']
        proof &= options['enable_wgmma'] and options['enable_dxa'] == (key[1] != 'triton_t1')
        proof &= options['num_stages'] == (2 if key[1] == 'triton_t3' else 1)
        proof &= bool(metrics['pipelined_loops']) == (key[1] == 'triton_t3')
        valid &= proof
        rows.append(dict(case_id=key[0], implementation=key[1], status=row['status'], verified=bool(proof),
                         run_id=row['run_id'], device_cycles=row['performance']['device_cycles'],
                         local_bytes=metrics['shared_bytes'], performance=row['performance']))
    return dict(accepted=bool(valid and len(rows) == 45), completed=sum(r['verified'] for r in rows),
                expected=45, cases=rows)


def main():
    controls = json.loads((PROJECT/'experiments/configs/R10_controls.json').read_text())['cases']
    submission = json.loads((PROJECT/'experiments/configs/R10_submission.json').read_text())
    records = load_records(PROJECT/'experiments/results.jsonl')
    arrays = {submission['comparison_array'], submission.get('candidate_array', submission['comparison_array'])}
    selected = [r for r in records if r.get('phase') == 'R10' and r['host_resources']['array_job_id'] in arrays]
    latest = {(r['case_id'], r['implementation'], int(r['host_resources']['array_task_id']) % 2): r
              for r in selected}
    pairs, gemm, others, attention_ratio = [], [], [], None
    valid = True
    for baseline in controls:
        key = baseline['case_id'], baseline['implementation']
        t1_gemm = key[1] == 'triton_t1' and key[0].startswith('gemm')
        t1_attention = key == ('attention_s128_d128', 'triton_t1')
        before, after = latest.get((*key, 0)), latest.get((*key, 1))
        pair = dict(case_id=key[0], implementation=key[1], complete=False,
                    control_status=before['status'] if before else 'NOT_RUN',
                    candidate_status=after['status'] if after else 'NOT_RUN')
        if before is None or after is None or before['status'] != 'PASS' or after['status'] != 'PASS':
            pairs.append(pair)
            valid = False
            continue
        for enabled, row in [(False, before), (True, after)]:
            expected = dict(baseline['tuning'], paired_b_loads=t1_gemm and enabled,
                            direct_b_loads=t1_attention and enabled,
                            paired_fp16_loads=t1_attention and enabled)
            if t1_attention and enabled:
                expected.update(attention_bn=16, stream_outer_a=True)
            assert row['tuning'] == expected
            assert row['hw_config_hash'] == baseline['hw_config_hash']
            assert row['input_sha256'] == baseline['input_sha256']
            assert row['dtype'] == baseline['dtype']
            assert row['intermediate_precision'] == baseline['intermediate_precision']
            assert row['correctness']['passed'] and row['simulator'] == 'simx_timed'
            assert row['host_resources']['requested_cpus'] == '8'
            assert row['compiler_metrics']['shared_bytes'] <= 16384
        old, new = before['performance'], after['performance']
        frozen = (hashlib.sha256(Path(before['artifacts']['binary']).read_bytes()).hexdigest()
                  == baseline['baseline_binary_sha256'] and old['device_cycles'] == baseline['baseline_cycles'])
        saved = archived(before, 'R10') and archived(after, 'R10')
        same_work = all(old[name] == new[name] for name in
                        ['tcu_retired_uops', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes'])
        if t1_gemm:
            same_work &= after['compiler_metrics']['paired_b_sites'] == 1
        if t1_attention:
            same_work &= after['compiler_metrics']['streamed_outer_a_sites'] == 1
            same_work &= after['compiler_metrics']['direct_b_load_sites'] == 1
            same_work &= after['compiler_metrics']['paired_fp16_sites'] == 2
            same_work &= after['performance']['dxa_transfers'] == 0
        valid &= frozen and saved and same_work
        ratio = new['device_cycles']/old['device_cycles']
        if t1_gemm:
            gemm.append(ratio)
        elif t1_attention:
            attention_ratio = ratio
        else:
            others.append(ratio)
        pair.update(complete=True, control_run_id=before['run_id'], candidate_run_id=after['run_id'],
                    control_cycles=old['device_cycles'], candidate_cycles=new['device_cycles'],
                    cycle_ratio=ratio, control_matches_frozen=frozen, fixed_work_matches=bool(same_work),
                    archives_checked=saved, control_performance=old, candidate_performance=new,
                    candidate_local_bytes=after['compiler_metrics']['shared_bytes'])
        pairs.append(pair)
    suite_dir = PROJECT/'experiments/runs/R10_CHECK'/f"suite-{submission['correctness_job']}"
    suite_path = suite_dir/'suite.json'
    suite = json.loads(suite_path.read_text()) if suite_path.exists() else {}
    checks = [r for r in records if r.get('phase') == 'R10_CHECK' and r.get('job_id') == submission['correctness_job']]
    correctness = (suite.get('complete', False) and suite.get('passed', False)
                   and len(checks) == len(suite['expected_checks']) == submission['expected_correctness_checks']
                   and all(r['status'] == 'PASS' for r in checks)
                   and any(r['workload'] == 'offset_b_dot' and r['metadata']['paired_b_sites'] == 1 for r in checks)
                   and any(r['workload'] == 'write_between_load_and_dot'
                           and r['metadata']['paired_b_sites'] == 1 for r in checks))
    cleanup_path = suite_dir/'cleanup.json'
    if cleanup_path.exists():
        cleanup = json.loads(cleanup_path.read_text())
        correctness &= (cleanup['cleaned'] and cleanup['runner_returncode'] == 0
                        and hashlib.sha256(Path(cleanup['archive']).read_bytes()).hexdigest() == cleanup['archive_sha256'])
    else:
        correctness = False
    geometric = math.sqrt(math.prod(gemm)) if len(gemm) == 2 else None
    gemm_target = geometric is not None and geometric <= 0.90
    attention_target = attention_ratio is not None and attention_ratio <= 0.85
    no_regression = len(others) == 6 and max(others) <= 1.05
    probes = bool(valid and correctness and gemm_target and attention_target and no_regression)
    matrix = final_matrix(records)
    result = dict(accepted=probes and matrix['accepted'], small_probe_accepted=probes,
                  correctness_passed=bool(correctness), matched_controls_and_work_valid=bool(valid),
                  completed_pairs=sum(p['complete'] for p in pairs), expected_pairs=9,
                  t1_gemm_cycle_geomean_ratio=geometric, gemm_target_met=gemm_target,
                  t1_attention_cycle_ratio=attention_ratio, attention_target_met=attention_target,
                  other_controls_no_more_than_5_percent_regression=no_regression,
                  final_matrix=matrix, comparisons=pairs)
    output = PROJECT/'reports/optimization_next/R10'
    output.mkdir(parents=True, exist_ok=True)
    (output/'acceptance.json').write_text(json.dumps(result, indent=2)+'\n')
    (output/'probe_results.json').write_text(json.dumps(selected, indent=2)+'\n')
    with (output/'final_matrix.csv').open('w', newline='') as stream:
        fields = ['case_id', 'implementation', 'status', 'verified', 'device_cycles', 'local_bytes', 'run_id']
        writer = csv.DictWriter(stream, fieldnames=fields, extrasaction='ignore')
        writer.writeheader()
        writer.writerows(matrix['cases'])
    by_case = {(r['case_id'], r['implementation']): r for r in matrix['cases']}
    final_lines = ['# Final selected T1/T2/T3 matrix', '',
                   f"Verified {matrix['completed']}/45 cells. All cycle values are actual timed SimX.",
                   'AWAITING_RESULT means an allocation has no completed benchmark record yet;',
                   'it does not imply a timeout or a passing test. Missing cycles stay empty.', '',
                   '| Case | T1 cycles | T2 cycles | T3 cycles |', '| --- | ---: | ---: | ---: |']
    order = [f'gemm_{n}' for n in [64, 128, 256, 512, 1024]]
    order += [f'attention_s{s}_d{d}' for d in [64, 128] for s in [64, 128, 256, 512, 1024]]
    for case in order:
        values = []
        for tier in [1, 2, 3]:
            row = by_case.get((case, f'triton_t{tier}'), {})
            values.append(str(row['device_cycles']) if row.get('verified') else row.get('status', 'AWAITING_RESULT'))
        final_lines.append('| '+' | '.join([case, *values])+' |')
    final_lines += ['', 'Source/tuning/input/hardware and complete-output checks are verified per cell.',
                    'Each task requests8 host CPUs and1GiB. The simulated machine remains one core.',
                    'T1 uses ordinary loads, T2 serial DXA, and T3 an actual two-stage DXA schedule.', '']
    (output/'final_matrix.md').write_text('\n'.join(final_lines))
    lines = ['# R10: paired B reads, T1 BN16 and complete final size matrix', '',
             f"Acceptance: {result['accepted']}; small probes: {probes}; matched pairs: {result['completed_pairs']}/9.",
             f'T1 GEMM geometric-mean ratio: {geometric}, required<=0.90.',
             f'T1 S128D128 ratio: {attention_ratio}, required<=0.85.',
             f"Final selected matrix verified: {matrix['completed']}/45.", '',
             '| Case | Variant | Control cycles | Candidate cycles | Ratio | Status |',
             '| --- | --- | ---: | ---: | ---: | --- |']
    for pair in pairs:
        lines.append('| '+' | '.join(str(pair.get(name, 'pending')) for name in
                     ['case_id', 'implementation', 'control_cycles', 'candidate_cycles', 'cycle_ratio', 'candidate_status'])+' |')
    lines += ['', 'Full completion requires all45 final T1/T2/T3 cells through1024 with actual',
              'timed SimX cycles, CPU-checked complete outputs and checked compilation archives.',
              'Small-probe acceptance alone does not finish R10. Missing/timeout cycles remain null.', '']
    (output/'report.md').write_text('\n'.join(lines))
    print(json.dumps({k: v for k, v in result.items() if k not in {'comparisons', 'final_matrix'}}, indent=2))
    print(f"Final matrix: {matrix['completed']}/45")


if __name__ == '__main__':
    main()
