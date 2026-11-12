#!/usr/bin/env python3
"""Freeze choices on S128 before launching the large attention cases."""

import argparse
import json
from pathlib import Path
import subprocess
import sys

project = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(project))
from benchmarks.records import load_records

parser = argparse.ArgumentParser()
parser.add_argument('--submit', action='store_true')
args = parser.parse_args()
records = load_records(project/'experiments/results.jsonl')
selected = []
for implementation in ['triton_t2', 'triton_t3']:
    for dimension in [64, 128]:
        candidates = [r for r in records if r.get('phase') in {'R4', 'R5'}
                      and r.get('case_id') == f'attention_s128_d{dimension}'
                      and r['implementation'] == implementation and r['status'] == 'PASS'
                      and r.get('pattern') == 'random' and r.get('seed') == 0
                      and r.get('tuning', {}).get('attention_layout') == 'k_major']
        if not candidates:
            raise SystemExit(f'missing S128 candidates for {implementation}, D={dimension}')
        row = min(candidates, key=lambda r: r['performance']['device_cycles'])
        tuning = row['tuning']
        command = ['sbatch', '--nodelist=c04', str(project/'scripts/optimization_case.slurm'),
                   '--phase', 'R5', '--implementation', implementation, '--reuse-local-buffers',
                   '--direct-b-views', '--relax-readonly-sync', '--attention-layout', 'k_major',
                   '--attention-bn', str(tuning['attention_bn']), '--attention-bo', str(tuning['attention_bo']),
                   '--wgmma-nrc', str(tuning.get('wgmma_nrc', 8))]
        for sequence in [256, 512, 1024]:
            command.extend(['--case', f'attention_s{sequence}_d{dimension}'])
        selected.append(dict(implementation=implementation, dimension=dimension,
                             selection_run=row['run_id'], selection_cycles=row['performance']['device_cycles'],
                             tuning=tuning, command=command))
output = project/'reports/optimization/R5_selection.json'
if output.exists():
    raise SystemExit('selection already frozen; inspect it instead of resubmitting')
manifest = dict(criterion='minimum S128 cycles; no S256/512/1024 result inspected', selections=selected)
output.write_text(json.dumps(manifest, indent=2)+'\n')
for entry in selected:
    if args.submit:
        response = subprocess.check_output(entry['command'], text=True).strip()
        entry['submission'] = response
        output.write_text(json.dumps(manifest, indent=2)+'\n')
    print(entry['implementation'], entry['dimension'], entry['selection_cycles'],
          'NRC', entry['tuning'].get('wgmma_nrc', 8), entry.get('submission', 'not submitted'))
