#!/usr/bin/env python3
"""Check the new experiment's coverage, counters, deadlines and archived evidence."""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import tarfile

parser = argparse.ArgumentParser()
parser.add_argument('--phase', choices=['BASELINE20', 'BASELINE60'], default='BASELINE20')
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
phase = args.phase
out = root/'reports'/phase.lower()
manifest = json.loads((root/'experiments/configs'/f'{phase.lower()}.json').read_text())
timeout = manifest['timeout_seconds']
expected_count = len(manifest['cases'])
submissions = json.loads((root/'experiments/configs'/f'{phase.lower()}_submission.json').read_text())
assert sorted(i for job in submissions for i in job['indices']) == list(range(expected_count))
assert all(job['cpus'] == 8 for job in submissions)
expected = {(r['case_id'], r['implementation']) for r in manifest['cases']}
assert len(expected) == expected_count and not any('2048' in case for case, impl in expected)
records = json.loads((out/'results.json').read_text())
latest = {(r['case_id'], r['implementation']): r for r in records}
assert set(latest) == expected, f'missing attempts: {expected-set(latest)}'
for row in latest.values():
    assert row['requested_timeout_seconds'] == timeout
    assert row['host_resources']['requested_cpus'] == '8'
    assert row['simulator'] == 'simx_timed'
    assert row['status'] in {'PASS', 'TIMEOUT'}, row
    assert row['node'] in {'c00', 'c02', 'c03', 'c04'}
    assert Path(row['artifacts']['log']).exists()
    if row['status'] == 'PASS':
        assert row['correctness']['passed'] and row['performance']['device_cycles'] > 0
        assert row['process_wall_time_ms'] < timeout*1000+1000
        if row['implementation'].startswith('triton'):
            metrics = row['compiler_metrics']
            assert metrics['dxa_transfers'] == 0
            if row['implementation'] == 'triton_t1':
                assert metrics['tcu_retired_uops'] == metrics['expected_tcu_retired_uops'] > 0
            else:
                assert metrics['tcu_retired_uops'] == 0
    else:
        assert row['performance']['device_cycles'] is None
        assert timeout*1000-1000 < row['process_wall_time_ms'] < timeout*1000+2000
    task = row['host_resources']['array_task_id']
    directory = root/'experiments/runs'/phase/f"archive-{row['job_id']}-{task}"
    cleanup = json.loads((directory/'cleanup.json').read_text())
    archive = Path(cleanup['archive'])
    assert cleanup['cleaned'] and hashlib.sha256(archive.read_bytes()).hexdigest() == cleanup['archive_sha256']
    with tarfile.open(archive) as file:
        assert not any(name.endswith('.o') for name in file.getnames())
with (out/'coverage.csv').open() as file:
    rows = list(csv.DictReader(file))
assert len(rows) == 75 and not any(r['status'] == 'NOT_RUN' for r in rows)
for name, digest in [('P0_P6_results.jsonl', 'f93a8afc50f07dc1f6ca605679eb7dc856c24c58c9b4de2ffca6ad07e0523d33'),
                     ('R1_R5_results.jsonl', 'fc4c74ae973adbb4e755d166a2eb3dcad33a40d519d39769c7ff60bc794481cf')]:
    path = root/'experiments/snapshots'/name
    if not path.exists():
        candidates = list(root.rglob(name))
        assert len(candidates) == 1
        path = candidates[0]
    assert hashlib.sha256(path.read_bytes()).hexdigest() == digest
result = dict(verified=True, attempts_complete=True,
              full_timed_coverage_complete=all(r['status'] == 'PASS' for r in rows),
              new_passed=sum(r['status'] == 'PASS' for r in latest.values()),
              new_timeouts=sum(r['status'] == 'TIMEOUT' for r in latest.values()),
              attempted_cells=len(latest), passed=sum(r['status'] == 'PASS' for r in rows),
              timeouts=sum(r['status'] == 'TIMEOUT' for r in rows), total=75,
              requested_cpus_per_job=8, timeout_seconds=timeout, scratch_archives_checked=len(latest))
(out/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
print(json.dumps(result))
