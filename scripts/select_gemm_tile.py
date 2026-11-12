#!/usr/bin/env python3
"""Select a depth using completed 256³ runs, without looking at 1024 results."""
import json
from pathlib import Path
import sys

project = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(project))
from benchmarks.records import load_records

rows = [r for r in load_records(project/'experiments/results.jsonl')
        if r.get('phase') == sys.argv[1] and r.get('case_id') == 'gemm_256'
        and r['implementation'] == 'triton_t2' and r['status'] == 'PASS']
if not rows:
    raise SystemExit('no passing tile candidates')
best = min(rows, key=lambda r: r['performance']['device_cycles'])
selection = dict(selected_run=best['run_id'], tuning=best['tuning'],
                 criterion='minimum simulated cycles on 256³; one sample per depth')
(project/f'reports/optimization/{sys.argv[1]}_selection.json').write_text(json.dumps(selection, indent=2)+'\n')
print(best['tuning']['gemm_bk'])
