#!/usr/bin/env python3
"""Check full-output T3 against frozen R8 and independent work formulas."""
import hashlib
import json
from pathlib import Path
import sys

from report_r7 import archived

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records


def main():
    controls = json.loads((PROJECT/'experiments/configs/R9_controls.json').read_text())['cases']
    submission = json.loads((PROJECT/'experiments/configs/R9_submission.json').read_text())
    records = load_records(PROJECT/'experiments/results.jsonl')
    selected = [r for r in records if r.get('phase') == 'R9'
                and r['host_resources']['array_job_id'] in
                {submission['comparison_array'], submission.get('candidate_array', submission['comparison_array'])}]
    latest = {(r['case_id'], r['implementation'], int(r['host_resources']['array_task_id']) % 2): r
              for r in selected}
    pairs, others, target_ratio = [], [], None
    valid = True
    for baseline in controls:
        key = baseline['case_id'], baseline['implementation']
        target = key == ('attention_s128_d128', 'triton_t3')
        before, after = latest.get((*key, 0)), latest.get((*key, 1))
        item = dict(case_id=key[0], implementation=key[1], complete=False,
                    control_status=before['status'] if before else 'NOT_RUN',
                    candidate_status=after['status'] if after else 'NOT_RUN')
        if before is None or after is None or before['status'] != 'PASS' or after['status'] != 'PASS':
            valid = False
            pairs.append(item)
            continue
        for enabled, row in [(False, before), (True, after)]:
            expected = dict(baseline['tuning'], stream_outer_a=target and enabled,
                            pipeline_first_load_only=target and enabled)
            if target and enabled:
                expected['attention_bo'] = 128
            assert row['tuning'] == expected
            assert row['hw_config_hash'] == baseline['hw_config_hash']
            assert row['input_sha256'] == baseline['input_sha256']
            assert row['dtype'] == baseline['dtype']
            assert row['intermediate_precision'] == baseline['intermediate_precision']
            assert row['correctness']['passed'] and row['simulator'] == 'simx_timed'
            assert row['host_resources']['requested_cpus'] == '8'
            assert row['compiler_metrics']['shared_bytes'] <= 16384
        old, new = before['performance'], after['performance']
        digest = hashlib.sha256(Path(before['artifacts']['binary']).read_bytes()).hexdigest()
        frozen = digest == baseline['baseline_binary_sha256'] and old['device_cycles'] == baseline['baseline_cycles']
        saved = archived(before, 'R9') and archived(after, 'R9')
        if target:
            # S128,H8,BM16,BN8,BO128: sum of causal key tiles is2+4+...+16=72.
            expected_tcu = 64*(16+16)*8*sum(range(2, 17, 2))
            expected_dxa = 2*8*sum(range(2, 17, 2))
            metrics = after['compiler_metrics']
            loops = metrics['pipelined_loops']
            work = (new['tcu_retired_uops'] == expected_tcu == 1179648
                    and new['dxa_transfers'] == expected_dxa == 1152
                    and metrics['expected_tcu_retired_uops'] == expected_tcu
                    and metrics['expected_dxa_transfers'] == expected_dxa
                    and metrics['streamed_outer_a_sites'] == 1 and metrics['outer_a_region_safe']
                    and len(loops) == 1 and loops[0]['stages'] == 2 and loops[0]['slots'] == [0]
                    and (loops[0]['prefetch_barrier'], loops[0]['serial_barrier']) == (1, 2))
            directory = Path(after['artifacts']['binary']).parent
            metadata = json.loads((directory/'compiled_metadata.json').read_text())
            source = (directory/'attention.vxcpp').read_text()
            work &= len(metadata['dxa_descriptors']) == 2
            work &= 'vortex::barrier ready(2);' in source
            work &= f"vortex::barrier ready_{loops[0]['loop']}(1);" in source
        else:
            work = all(old[name] == new[name] for name in
                       ['tcu_retired_uops', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes'])
        valid &= frozen and saved and work
        ratio = new['device_cycles']/old['device_cycles']
        if target:
            target_ratio = ratio
        else:
            others.append(ratio)
        item.update(complete=True, control_run_id=before['run_id'], candidate_run_id=after['run_id'],
                    control_cycles=old['device_cycles'], candidate_cycles=new['device_cycles'],
                    cycle_ratio=ratio, control_matches_frozen=frozen, work_contract_valid=bool(work),
                    archives_checked=saved, control_performance=old, candidate_performance=new,
                    candidate_local_bytes=after['compiler_metrics']['shared_bytes'])
        pairs.append(item)
    suite_dir = PROJECT/'experiments/runs/R9_CHECK'/f"suite-{submission['correctness_job']}"
    suite_path = suite_dir/'suite.json'
    suite = json.loads(suite_path.read_text()) if suite_path.exists() else {}
    checks = [r for r in records if r.get('phase') == 'R9_CHECK' and r.get('job_id') == submission['correctness_job']]
    correctness = (suite.get('complete', False) and suite.get('passed', False)
                   and len(checks) == len(suite['expected_checks']) == submission['expected_correctness_checks']
                   and all(r['status'] == 'PASS' for r in checks)
                   and {r['metadata']['streamed_outer_a_sites'] for r in checks
                        if r['workload'] == 'outer_a_loop'} == {0, 1}
                   and any(r['workload'] == 'attention_transposed' and r['metadata']['shared'] <= 16384
                           and r['metadata']['streamed_outer_a_sites'] == 1 for r in checks))
    cleanup_path = suite_dir/'cleanup.json'
    if cleanup_path.exists():
        cleanup = json.loads(cleanup_path.read_text())
        correctness &= (cleanup['cleaned'] and cleanup['runner_returncode'] == 0
                        and hashlib.sha256(Path(cleanup['archive']).read_bytes()).hexdigest() == cleanup['archive_sha256'])
    else:
        correctness = False
    performance = target_ratio is not None and target_ratio <= 0.75
    no_regression = len(others) == 7 and max(others) <= 1.05
    result = dict(accepted=bool(valid and correctness and performance and no_regression),
                  correctness_passed=bool(correctness), matched_controls_and_work_valid=bool(valid),
                  completed_pairs=sum(p['complete'] for p in pairs), expected_pairs=8,
                  target_cycle_ratio=target_ratio, performance_target_met=performance,
                  other_controls_no_more_than_5_percent_regression=no_regression, comparisons=pairs)
    output = PROJECT/'reports/optimization_next/R9'
    output.mkdir(parents=True, exist_ok=True)
    (output/'acceptance.json').write_text(json.dumps(result, indent=2)+'\n')
    (output/'results.json').write_text(json.dumps(selected, indent=2)+'\n')
    lines = ['# R9: full-output T3 and first-load K pipeline', '',
             f"Acceptance: {result['accepted']}; matched pairs: {result['completed_pairs']}/8.",
             f'Correctness: {bool(correctness)}. Target cycle ratio: {target_ratio}, required<=0.75.', '',
             '| Case | Variant | Control cycles | Candidate cycles | Ratio | Local bytes | Status |',
             '| --- | --- | ---: | ---: | ---: | ---: | --- |']
    for pair in pairs:
        lines.append('| '+' | '.join(str(pair.get(name, 'pending')) for name in
                     ['case_id', 'implementation', 'control_cycles', 'candidate_cycles', 'cycle_ratio',
                      'candidate_local_bytes', 'candidate_status'])+' |')
    lines += ['', 'Controls must reproduce frozen R8 binaries/cycles, inputs and hardware.',
              'Target work is1179648 TCU uops and1152 DXA transfers with distinct K/V barriers,',
              'full BO128 output and shared<=16384. Other work counts must remain identical.',
              'No missing cycles or large-shape performance are inferred.', '']
    (output/'report.md').write_text('\n'.join(lines))
    print(json.dumps({k: v for k, v in result.items() if k != 'comparisons'}))


if __name__ == '__main__':
    main()
