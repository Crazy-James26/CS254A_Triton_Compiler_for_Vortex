#!/usr/bin/env python3
"""Check the R7 matched comparisons and publish its measured acceptance gates."""
import hashlib
import json
import math
from pathlib import Path
import sys

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records


def archived(record, phase):
    task = record['host_resources']['array_task_id']
    directory = PROJECT/'experiments/runs'/phase/f"archive-{record['job_id']}-{task}"
    cleanup = directory/'cleanup.json'
    if not cleanup.exists():
        return False
    data = json.loads(cleanup.read_text())
    return (data['cleaned'] and data['runner_returncode'] == 0
            and hashlib.sha256(Path(data['archive']).read_bytes()).hexdigest() == data['archive_sha256'])


def main():
    controls = json.loads((PROJECT/'experiments/configs/R7_controls.json').read_text())['cases']
    submission = json.loads((PROJECT/'experiments/configs/R7_submission.json').read_text())
    records = load_records(PROJECT/'experiments/results.jsonl')
    rows = [r for r in records if r.get('phase') == 'R7']
    candidate_array = submission.get('candidate_array', submission['comparison_array'])
    selected = [r for r in rows if r['host_resources']['array_job_id'] ==
                (candidate_array if r['tuning']['direct_dot_a'] else submission['comparison_array'])]
    latest = {(r['case_id'], r['implementation'], r['tuning']['direct_dot_a']): r for r in selected}
    defaults = dict(gemm_bk=16, reuse_local_buffers=False, pack_dot_b=False,
                    direct_b_views=False, relax_readonly_sync=False, attention_layout='legacy',
                    attention_bn=8, attention_bo=0, wgmma_nrc=8, promote_launch_args=False, direct_dot_a=False)
    pairs, t1_ratios, other_ratios = [], [], []
    valid = True
    for frozen in controls:
        key = frozen['case_id'], frozen['implementation']
        before, after = latest.get((*key, False)), latest.get((*key, True))
        item = dict(case_id=key[0], implementation=key[1], complete=False)
        if before is None or after is None:
            pairs.append(item)
            valid = False
            continue
        item.update(control_run_id=before['run_id'], candidate_run_id=after['run_id'],
                    control_status=before['status'], candidate_status=after['status'])
        if before['status'] != 'PASS' or after['status'] != 'PASS':
            pairs.append(item)
            valid = False
            continue
        for promoted, row in [(False, before), (True, after)]:
            expected_tuning = dict(defaults, **frozen['tuning'])
            expected_tuning['direct_dot_a'] = promoted
            assert row['tuning'] == expected_tuning, (key, row['tuning'], expected_tuning)
            assert row['hw_config_hash'] == frozen['hw_config_hash']
            assert row['input_sha256'] == frozen['input_sha256']
            assert row['dtype'] == frozen['dtype']
            assert row['intermediate_precision'] == frozen['intermediate_precision']
            assert row['compiler_metrics']['direct_a_sites'] == int(promoted and key[1] == 'triton_t1')
            assert row['compiler_metrics'].get('direct_a_full_sites', 0) == int(promoted and key[1] == 'triton_t1')
            assert row['correctness']['passed'] and row['simulator'] == 'simx_timed'
            assert row['host_resources']['requested_cpus'] == '8'
        old, new = before['performance'], after['performance']
        control_sha = hashlib.sha256(Path(before['artifacts']['binary']).read_bytes()).hexdigest()
        same_control = (old['device_cycles'] == frozen['baseline_cycles']
                        and control_sha == frozen['baseline_binary_sha256'])
        same_work = all(old[name] == new[name] for name in
                        ['tcu_retired_uops', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes'])
        saved = archived(before, 'R7') and archived(after, 'R7')
        valid &= same_control and same_work and saved
        ratio = new['device_cycles']/old['device_cycles']
        (t1_ratios if key[1] == 'triton_t1' else other_ratios).append(ratio)
        item.update(complete=True, control_cycles=old['device_cycles'],
                    candidate_cycles=new['device_cycles'], cycle_ratio=ratio,
                    control_matches_frozen=same_control, tensor_dma_work_matches=same_work,
                    archives_checked=saved, control_performance=old, candidate_performance=new,
                    candidate_binary_sha256=hashlib.sha256(Path(after['artifacts']['binary']).read_bytes()).hexdigest())
        pairs.append(item)
    suite_dir = PROJECT/'experiments/runs/R7_CHECK'/f"suite-{submission['correctness_job']}"
    suite_path = suite_dir/'suite.json'
    suite = json.loads(suite_path.read_text()) if suite_path.exists() else {}
    expected_checks = submission.get('expected_correctness_checks', 20)
    checks = [r for r in records if r.get('phase') == 'R7_CHECK'
              and r.get('job_id') == submission['correctness_job']]
    correctness = (suite.get('complete', False) and suite.get('passed', False)
                   and len(checks) == len(suite['expected_checks']) == expected_checks
                   and all(r['status'] == 'PASS' and r['metadata']['promote_launch_args'] for r in checks))
    correctness &= (any(r['workload'] == 'gemm' and r['metadata']['direct_a_sites'] == 1 for r in checks)
                    and any(r['workload'] == 'write_between_load_and_dot' and r['metadata']['direct_a_sites'] == 0 for r in checks))
    cleanup_path = suite_dir/'cleanup.json'
    if cleanup_path.exists():
        cleanup = json.loads(cleanup_path.read_text())
        correctness &= (cleanup['cleaned'] and cleanup['runner_returncode'] == 0
                        and hashlib.sha256(Path(cleanup['archive']).read_bytes()).hexdigest() == cleanup['archive_sha256'])
    else:
        correctness = False
    geomean = math.prod(t1_ratios)**0.5 if len(t1_ratios) == 2 else None
    no_regression = len(other_ratios) == 6 and max(other_ratios) <= 1.05
    target = geomean is not None and geomean <= 0.80
    accepted = bool(valid and correctness and target and no_regression)
    result = dict(accepted=accepted, correctness_passed=bool(correctness),
                  matched_controls_and_work_valid=bool(valid),
                  completed_pairs=sum(p['complete'] for p in pairs), expected_pairs=8,
                  t1_cycle_geomean_ratio=geomean, t1_target_met=target,
                  t2_t3_no_more_than_5_percent_regression=no_regression, comparisons=pairs)
    output = PROJECT/'reports/optimization_next/R7'
    output.mkdir(parents=True, exist_ok=True)
    (output/'acceptance.json').write_text(json.dumps(result, indent=2)+'\n')
    (output/'results.json').write_text(json.dumps(rows, indent=2)+'\n')
    lines = ['# R7: direct masked A fragments', '',
             f"Acceptance: {'PASS' if accepted else 'pending or failed; inspect gates below'}.",
             f"Completed matched pairs: {result['completed_pairs']}/8. Correctness suite: {bool(correctness)}.",
             f'T1 cycle geometric-mean ratio: {geomean}; target <=0.80.',
             f'T2/T3 regression gate (each <=1.05): {no_regression}.', '',
             '| Case | Variant | Control cycles | Direct A cycles | Ratio |',
             '| --- | --- | ---: | ---: | ---: |']
    for p in pairs:
        lines.append('| '+' | '.join(str(p.get(name, 'pending')) for name in
                     ['case_id', 'implementation', 'control_cycles', 'candidate_cycles', 'cycle_ratio'])+' |')
    lines += ['', 'Hardware, inputs, precision and tile options are checked against the frozen controls.',
              'Acceptance requires identical control binaries/cycles, tensor/DMA work, archived',
              f'compiler evidence, and the{expected_checks}-check direct-A correctness suite. Earlier failed',
              'preflight attempts remain in raw records. No timeout is treated as a result.', '']
    (output/'report.md').write_text('\n'.join(lines))
    print(json.dumps({key: value for key, value in result.items() if key != 'comparisons'}))


if __name__ == '__main__':
    main()
