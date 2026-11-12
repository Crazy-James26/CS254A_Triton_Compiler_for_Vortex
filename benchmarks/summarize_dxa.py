"""Matched staging ablation; counters are counts, not utilization estimates."""
import csv
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from benchmarks.compare import matched_speedup
from benchmarks.records import load_records

records = [r for r in load_records(ROOT/'experiments/results.jsonl')
           if r.get('phase') == 'P4' and r.get('case_id') and r['status'] == 'PASS']
rows = []
for case in sorted({r['case_id'] for r in records}):
    versions = {}
    for implementation in ['triton_t1', 'triton_t2']:
        found = [r for r in records if r['case_id'] == case and r['implementation'] == implementation]
        if found: versions[implementation] = max(found, key=lambda r: r['run_id'])
    if len(versions) != 2: continue
    t1, t2 = versions['triton_t1'], versions['triton_t2']
    speedup = matched_speedup(t1, t2)
    assert t1['source_sha256'] == t2['source_sha256']
    one, two = t1['performance'], t2['performance']
    rows.append(dict(case_id=case, t1_cycles=one['device_cycles'], t2_cycles=two['device_cycles'],
        speedup_t1_over_t2=speedup, t1_lsu_traces=one['lsu_retired_traces'],
        t2_lsu_traces=two['lsu_retired_traces'],
        lsu_trace_reduction=1-two['lsu_retired_traces']/one['lsu_retired_traces'],
        dxa_transfers=two['dxa_transfers'], dxa_gmem_reads=two['dxa_gmem_reads'],
        dxa_lmem_writes=two['dxa_lmem_writes'], t1_run_id=t1['run_id'], t2_run_id=t2['run_id']))
if not rows: raise SystemExit('no matched passing T1/T2 cases')
destination = ROOT/'experiments/summaries/gemm_t1_t2.csv'
with destination.open('w') as output:
    writer = csv.DictWriter(output, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(destination)
