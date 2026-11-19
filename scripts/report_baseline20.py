#!/usr/bin/env python3
"""Overlay completed 20-minute attempts on the frozen full-coverage table."""
from collections import Counter
import argparse
import csv
import json
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('--phase', choices=['BASELINE20', 'BASELINE60'], default='BASELINE20')
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
phase = args.phase
manifest = json.loads((root/'experiments/configs'/f'{phase.lower()}.json').read_text())
timeout = manifest['timeout_seconds']
expected = len(manifest['cases'])
out = root/'reports'/phase.lower()
out.mkdir(exist_ok=True)
seed = root/('reports/optimization/coverage.csv' if phase == 'BASELINE20' else 'reports/baseline20/coverage.csv')
with seed.open() as file:
    rows = list(csv.DictReader(file))
records = [json.loads(line) for line in (root/'experiments/results.jsonl').read_text().splitlines() if line.strip()]
new = [row for row in records if row.get('phase') == phase]
latest = {(r['case_id'], r['implementation']): r for r in new}
for row in rows:
    item = latest.get((row['case_id'], row['implementation']))
    if item:
        assert item['requested_timeout_seconds'] == timeout
        row.update(status=item['status'], device_cycles=item['performance']['device_cycles'] or '',
                   source=f'{phase}; {timeout}-second deadline', run_ids=item['run_id'])
        if item['status'] == 'PASS':
            assert item['correctness']['passed'] and item['performance']['device_cycles'] > 0
        else:
            assert item['performance']['device_cycles'] is None
counts = Counter(r['status'] for r in rows)
new_counts = Counter(r['status'] for r in latest.values())
lines = [f'# Baseline completion with a {timeout//60}-minute deadline', '',
         f'Finished {len(latest)}/{expected} attempts for previously incomplete cells. Full matrix: '+', '.join(f'{k}={v}' for k, v in sorted(counts.items()))+'.',
         'New attempts: '+(', '.join(f'{k}={v}' for k, v in sorted(new_counts.items())) or 'none finished yet')+'.',
         f'Original valid measurements remain unchanged. New attempts use a {timeout}-second process deadline, including compilation where applicable.',
         "Rows without a completed new attempt retain the preceding report's status and provenance.",
         f'Existing valid rows can come from earlier runs with longer budgets; this is not a claim that all 75 cells finish within {timeout//60} minutes.',
         'All PASS results have full CPU reference checks. TIMEOUT has no inferred cycles.',
         'Cycles are timed SimX millions; attention is B=1, H=8 and causal.', '',
         'New T1 attention uses the selected T2 K-major kernel/tile (BN32 for D64, BN8 for D128, NRC16), with DXA disabled.',
         'T0 retains the original SIMT kernel/configuration. Native attention remains the unfused TCU implementation.',
         'A Slurm COMPLETED state also includes cleanly recorded benchmark TIMEOUTs; use the measurement status below.',
         'Per-attempt host times and resources are in attempts.csv. Archived scratch evidence is checked by verification.json.', '']
for workload in ['gemm', 'attention']:
    lines += ['## '+workload, '', '| Size | Native | naive / T0 | T1 | T2 | T3 |', '| --- | ---: | ---: | ---: | ---: | ---: |']
    cases = list(dict.fromkeys(r['case_id'] for r in rows if r['workload'] == workload))
    for case in cases:
        cells = [r for r in rows if r['case_id'] == case]
        values = [f"{int(r['device_cycles'])/1e6:.6f}" if r['status'] == 'PASS' else r['status'] for r in cells]
        lines.append('| '+cells[0]['shape']+' | '+' | '.join(values)+' |')
    lines.append('')
with (out/'coverage.csv').open('w') as file:
    writer = csv.DictWriter(file, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
(out/'coverage.md').write_text('\n'.join(lines))
(out/'results.json').write_text(json.dumps(new, indent=2)+'\n')
with (out/'attempts.csv').open('w') as file:
    fields = ['case_id', 'implementation', 'status', 'device_cycles', 'process_seconds', 'compile_seconds', 'simulator_seconds', 'node', 'requested_cpus', 'run_id']
    writer = csv.DictWriter(file, fieldnames=fields)
    writer.writeheader()
    for row in new:
        perf = row['performance']
        writer.writerow(dict(case_id=row['case_id'], implementation=row['implementation'], status=row['status'],
            device_cycles=perf['device_cycles'], process_seconds=row.get('process_wall_time_ms', 0)/1000,
            compile_seconds=perf['compile_time_ms']/1000 if perf['compile_time_ms'] is not None else None,
            simulator_seconds=perf['simulator_wall_time_ms']/1000 if perf['simulator_wall_time_ms'] is not None else None,
            node=row['node'], requested_cpus=row['host_resources']['requested_cpus'], run_id=row['run_id']))
print('\n'.join(lines))
