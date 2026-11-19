#!/usr/bin/env python3
"""Verify R8's fixed-work row-state comparisons and performance target."""
import hashlib
import json
from pathlib import Path
import sys

from report_r7 import archived

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records


def main():
    controls = json.loads((PROJECT/'experiments/configs/R8_controls.json').read_text())['cases']
    submission = json.loads((PROJECT/'experiments/configs/R8_submission.json').read_text())
    records = load_records(PROJECT/'experiments/results.jsonl')
    rows = [r for r in records if r.get('phase') == 'R8']
    selected = [r for r in rows if r['host_resources']['array_job_id'] ==
                submission.get('candidate_array', submission['comparison_array'])
                or (not r['tuning']['reuse_pointwise_state']
                    and r['host_resources']['array_job_id'] == submission['comparison_array'])]
    latest = {(r['case_id'], r['implementation'], r['tuning']['reuse_pointwise_state']): r for r in selected}
    pairs, regressions, target_ratio = [], [], None
    valid = True
    for baseline in controls:
        key = baseline['case_id'], baseline['implementation']
        before, after = latest.get((*key, False)), latest.get((*key, True))
        pair = dict(case_id=key[0], implementation=key[1], complete=False)
        if before is None or after is None or before['status'] != 'PASS' or after['status'] != 'PASS':
            pair.update(control_status=before['status'] if before else 'NOT_RUN',
                        candidate_status=after['status'] if after else 'NOT_RUN')
            if before:
                pair['control_run_id'] = before['run_id']
                pair['control_cycles'] = before['performance']['device_cycles']
            if after:
                pair['candidate_run_id'] = after['run_id']
            valid = False
            pairs.append(pair)
            continue
        for enabled, row in [(False, before), (True, after)]:
            expected = dict(baseline['tuning'], reuse_pointwise_state=enabled)
            if 'repack_kmajor_b' in row['tuning']:
                expected['repack_kmajor_b'] = enabled and submission.get('repack_kmajor_b', False)
            if 'inline_fp16_casts' in row['tuning']:
                expected['inline_fp16_casts'] = enabled and submission.get('inline_fp16_casts', False)
            if 'specialize_exp_range' in row['tuning']:
                expected['specialize_exp_range'] = enabled and submission.get('specialize_exp_range', False)
            assert row['tuning'] == expected
            assert row['hw_config_hash'] == baseline['hw_config_hash']
            assert row['input_sha256'] == baseline['input_sha256']
            assert row['dtype'] == baseline['dtype']
            assert row['intermediate_precision'] == baseline['intermediate_precision']
            assert row['correctness']['passed'] and row['simulator'] == 'simx_timed'
            assert row['host_resources']['requested_cpus'] == '8'
            assert row['compiler_metrics']['shared_bytes'] <= 16384
            assert row['compiler_metrics']['direct_a_sites'] == int(key[1] == 'triton_t1')
            assert row['compiler_metrics'].get('repacked_b_tiles', 0) == int(
                enabled and submission.get('repack_kmajor_b', submission.get('candidate_version', 1) in {2, 3, 4})
                and key == ('attention_s128_d128', 'triton_t2'))
            if row['workload'] == 'attention':
                assert row['compiler_metrics']['cached_pointwise_values'] >= int(enabled)
                if enabled:
                    assert row['compiler_metrics']['reused_pointwise_buffers'] > 0
                    assert row['compiler_metrics']['elided_loop_yields'] > 0
                    if submission.get('inline_fp16_casts', False):
                        assert row['compiler_metrics']['inline_fp16_sites'] > 0
                    if submission.get('specialize_exp_range', False):
                        assert row['compiler_metrics']['specialized_exp_sites'] > 0
        old, new = before['performance'], after['performance']
        digest = hashlib.sha256(Path(before['artifacts']['binary']).read_bytes()).hexdigest()
        same_control = digest == baseline['baseline_binary_sha256'] and old['device_cycles'] == baseline['baseline_cycles']
        same_work = all(old[name] == new[name] for name in
                        ['tcu_retired_uops', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes'])
        saved = archived(before, 'R8') and archived(after, 'R8')
        valid &= same_control and same_work and saved
        ratio = new['device_cycles']/old['device_cycles']
        if key == ('attention_s128_d128', 'triton_t2'):
            target_ratio = ratio
        else:
            regressions.append(ratio)
        pair.update(complete=True, control_run_id=before['run_id'], candidate_run_id=after['run_id'],
                    control_cycles=old['device_cycles'], candidate_cycles=new['device_cycles'],
                    cycle_ratio=ratio, control_matches_frozen=same_control,
                    tensor_dma_work_matches=same_work, archives_checked=saved,
                    control_local_bytes=before['compiler_metrics']['shared_bytes'],
                    candidate_local_bytes=after['compiler_metrics']['shared_bytes'],
                    control_performance=old, candidate_performance=new,
                    candidate_binary_sha256=hashlib.sha256(Path(after['artifacts']['binary']).read_bytes()).hexdigest())
        pairs.append(pair)
    suite_dir = PROJECT/'experiments/runs/R8_CHECK'/f"suite-{submission['correctness_job']}"
    suite_path = suite_dir/'suite.json'
    suite = json.loads(suite_path.read_text()) if suite_path.exists() else {}
    checks = [r for r in records if r.get('phase') == 'R8_CHECK' and r.get('job_id') == submission['correctness_job']]
    correctness = (suite.get('complete', False) and suite.get('passed', False)
                   and len(checks) == len(suite['expected_checks']) == submission['expected_correctness_checks']
                   and all(r['status'] == 'PASS' and r['options']['reuse_pointwise_state'] for r in checks)
                   and {r['metadata']['reused_pointwise_buffers'] for r in checks if r['workload'] == 'shared_max'} == {0, 1}
                   and any(r['workload'] == 'temporary_yield' and r['metadata']['elided_loop_yields'] > 0 for r in checks)
                   and all(r['metadata']['elided_loop_yields'] == 0 for r in checks if r['workload'] == 'swap_carries'))
    if submission.get('candidate_version', 1) >= 2:
        correctness &= {r['metadata']['repacked_b_tiles'] for r in checks
                        if r['workload'] == 'transposed_dot'} == {0, 1}
    if submission.get('inline_fp16_casts', False):
        correctness &= any(r['workload'] == 'round_half' and r['correctness']['compared_elements'] >= 245760
                           and r['correctness']['bit_mismatches'] == 0
                           and r['correctness']['nan_policy'] == 'bit_exact' for r in checks)
    half_proof = None
    exp_proof = None
    if submission.get('candidate_version', 1) >= 6:
        references = [r for r in checks if r['workload'] == 'round_half'
                      and not r['options'].get('inline_fp16_casts', False)]
        special = [r for r in checks if r['workload'] == 'round_half'
                   and r['options'].get('inline_fp16_casts', False)
                   and r['correctness']['compared_elements'] == 2094]
        subnormal = [r for r in checks if r['workload'] == 'round_half'
                     and r['correctness']['compared_elements'] == 8192]
        reference_path = suite_dir/'half_special_reference.npy'
        reference_matches = (len(references) == len(special) == 1 and reference_path.exists()
                             and references[0]['input_sha256']['0'] == special[0]['input_sha256']['0']
                             and special[0]['correctness']['nan_policy'] == 'bit_exact'
                             and special[0]['correctness']['bit_mismatches'] == 0)
        subnormal_matches = (len(subnormal) == 1 and subnormal[0]['correctness']['bit_mismatches'] == 0
                             and subnormal[0]['correctness']['nan_policy'] == 'bit_exact')
        correctness &= reference_matches and subnormal_matches
        half_proof = dict(original_device_special_values_match=reference_matches,
                          subnormal_midpoints_match=subnormal_matches,
                          reference_sha256=hashlib.sha256(reference_path.read_bytes()).hexdigest()
                          if reference_path.exists() else None)
    if submission.get('specialize_exp_range', False):
        reference = [r for r in checks if r['workload'] == 'pointwise_exp'
                     and not r['options']['specialize_exp_range']]
        specialized = [r for r in checks if r['workload'] == 'pointwise_exp'
                       and r['options']['specialize_exp_range']]
        reference_path = suite_dir/'exp_original_reference.npy'
        same_exp = (len(reference) == len(specialized) == 1 and reference_path.exists()
                    and reference[0]['input_sha256']['0'] == specialized[0]['input_sha256']['0']
                    and specialized[0]['correctness']['bit_mismatches'] == 0
                    and specialized[0]['correctness']['nan_policy'] == 'bit_exact'
                    and specialized[0]['correctness']['compared_elements'] >= 32769)
        correctness &= same_exp
        exp_proof = dict(original_device_bits_match=same_exp,
                         reference_sha256=hashlib.sha256(reference_path.read_bytes()).hexdigest()
                         if reference_path.exists() else None)
    cleanup_path = suite_dir/'cleanup.json'
    if cleanup_path.exists():
        cleanup = json.loads(cleanup_path.read_text())
        correctness &= (cleanup['cleaned'] and cleanup['runner_returncode'] == 0
                        and hashlib.sha256(Path(cleanup['archive']).read_bytes()).hexdigest() == cleanup['archive_sha256'])
    else:
        correctness = False
    target = target_ratio is not None and target_ratio <= 0.90
    no_regression = len(regressions) == 7 and max(regressions) <= 1.05
    result = dict(accepted=bool(valid and correctness and target and no_regression),
                  correctness_passed=bool(correctness), matched_controls_and_work_valid=bool(valid),
                  completed_pairs=sum(p['complete'] for p in pairs), expected_pairs=8,
                  target_cycle_ratio=target_ratio, performance_target_met=target,
                  other_controls_no_more_than_5_percent_regression=no_regression, comparisons=pairs)
    if half_proof is not None:
        result['half_conversion_proof'] = half_proof
    if exp_proof is not None:
        result['exp_range_proof'] = exp_proof
    output = PROJECT/'reports/optimization_next/R8'
    output.mkdir(parents=True, exist_ok=True)
    (output/'acceptance.json').write_text(json.dumps(result, indent=2)+'\n')
    (output/'results.json').write_text(json.dumps(rows, indent=2)+'\n')
    lines = ['# R8: shared row state and loop-yield lifetimes', '',
             f"Acceptance: {result['accepted']}; completed matched pairs: {result['completed_pairs']}/8.",
             f'Correctness suite: {bool(correctness)}. T2 S128D128 cycle ratio: {target_ratio}, target <=0.90.',
             f'Other seven controls each <=1.05: {no_regression}.', '',
             '| Case | Variant | Control cycles | Candidate cycles | Ratio | Local bytes | Status |',
             '| --- | --- | ---: | ---: | ---: | ---: | --- |']
    for pair in pairs:
        pair['status'] = 'PASS' if pair['complete'] else pair.get('candidate_status', 'NOT_RUN')
        lines.append('| '+' | '.join(str(pair.get(name, 'pending')) for name in
                     ['case_id', 'implementation', 'control_cycles', 'candidate_cycles', 'cycle_ratio', 'candidate_local_bytes', 'status'])+' |')
    lines += ['', 'Acceptance requires identical frozen control binaries/cycles, inputs, hardware,',
              'precision and tile options; fixed tensor/DMA work; shared<=16384; full CPU',
              'outputs, the observer/parallel-copy suite and checked archives. Failed and',
              'unfinished attempts remain in raw records; no cycles are inferred.', '']
    (output/'report.md').write_text('\n'.join(lines))
    print(json.dumps({k: v for k, v in result.items() if k != 'comparisons'}))


if __name__ == '__main__':
    main()
