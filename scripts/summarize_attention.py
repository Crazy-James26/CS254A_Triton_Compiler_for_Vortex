"""Write all ten statuses and only fully matched passing attention speedups."""
import argparse
import csv
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from benchmarks.records import load_records
from benchmarks.compare import matched_speedup

parser = argparse.ArgumentParser()
parser.add_argument('--phase', default='P5')
args = parser.parse_args()
records = [r for r in load_records(ROOT/'experiments/results.jsonl')
           if r.get('phase') == args.phase and r.get('workload') == 'attention'
           and r.get('case_id') and not r.get('warmup')]
cases = json.loads((ROOT/'benchmarks/cases/attention.json').read_text())['cases']
destination = ROOT/'experiments/summaries'
destination.mkdir(exist_ok=True)
selected = {}
for implementation, filename in [('triton_t0', 'attention_t0.csv'),
                                  ('triton_t2', 'attention_t2.csv'),
                                  ('native_unfused_tcu', 'attention_native_tcu.csv')]:
    output = []
    for case in cases:
        found = [r for r in records if r['case_id'] == case['id'] and r['implementation'] == implementation]
        if not found: raise RuntimeError(f'missing explicit status: {case["id"]}/{implementation}')
        record = max(found, key=lambda r: r['run_id'])
        selected[case['id'], implementation] = record
        perf, error = record['performance'], record['correctness']
        output.append(dict(case_id=case['id'], S=case['shape']['S'], D=case['shape']['D'],
            implementation=implementation, status=record['status'], simulator=record['simulator'],
            device_cycles=perf.get('device_cycles'), retired_instructions=perf.get('retired_instructions'),
            compile_time_ms=perf.get('compile_time_ms'), simulator_wall_time_ms=perf.get('simulator_wall_time_ms'),
            max_abs_error=error.get('max_abs_error'), max_rel_error=error.get('max_rel_error'),
            nrmse=error.get('nrmse'), run_id=record['run_id'], reason=record.get('reason', '')))
    with (destination/filename).open('w') as stream:
        writer = csv.DictWriter(stream, fieldnames=output[0].keys())
        writer.writeheader(); writer.writerows(output)
pairs = []
for case in cases:
    native = selected[case['id'], 'native_unfused_tcu']
    compiled = selected[case['id'], 'triton_t2']
    if native['status'] == compiled['status'] == 'PASS':
        pairs.append(dict(case_id=case['id'], native_cycles=native['performance']['device_cycles'],
                          triton_cycles=compiled['performance']['device_cycles'],
                          speedup=matched_speedup(native, compiled), native_run_id=native['run_id'],
                          triton_run_id=compiled['run_id']))
if pairs:
    with (destination/'attention_matched.csv').open('w') as stream:
        writer = csv.DictWriter(stream, fieldnames=pairs[0].keys())
        writer.writeheader(); writer.writerows(pairs)
print(f'All {len(cases)} attention shapes have explicit T0/T2/native statuses; {len(pairs)} matched pairs')
