#!/usr/bin/env python3
"""Record a terminal scheduler interruption without inventing kernel results."""

import argparse
import json
import os
from pathlib import Path
import pwd
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'scripts'))
from record_p0 import append

parser = argparse.ArgumentParser()
parser.add_argument('--job', type=int, required=True)
parser.add_argument('--status', choices=['PREEMPTED', 'CANCELLED'], required=True)
parser.add_argument('--reason', required=True)
parser.add_argument('--seed', type=int, required=True)
parser.add_argument('--pattern', choices=['random', 'zeros', 'constant', 'structured'], required=True)
args = parser.parse_args()
response = subprocess.check_output(['sacct', '-n', '-P', '-j', str(args.job),
    '--format=JobID,State,JobName%128,NodeList%128,User%64'], text=True)
scheduler = next(line.split('|') for line in response.splitlines()
                 if line.split('|')[0] == str(args.job))
assert scheduler[1].startswith(args.status), scheduler
assert scheduler[2].startswith('triton-vortex'), scheduler
assert scheduler[4] == pwd.getpwuid(os.getuid()).pw_name, scheduler
cases = {}
for workload in ['gemm', 'attention']:
    cases.update({c['id']: c for c in json.loads((ROOT/f'benchmarks/cases/{workload}.json').read_text())['cases']})
count = 0
for phase in [f'R{i}' for i in range(1, 6)]:
    for metrics_path in (ROOT/'experiments/runs'/phase).glob('*/worker_metrics.json'):
        directory = metrics_path.parent
        if (directory/'result.json').exists(): continue
        metrics = json.loads(metrics_path.read_text())
        if f'opt-{args.job}/' not in metrics.get('cache_directory', ''): continue
        case = next(c for name, c in cases.items() if directory.name.startswith(name+'_'))
        options = metrics['compiler_options']
        implementation = ('triton_t3' if options.get('num_stages', 1) == 2 else
                          'triton_t2' if options['enable_dxa'] else
                          'triton_t1' if options['enable_wgmma'] else 'triton_t0')
        row = dict(run_id=directory.name, phase=phase, case_id=case['id'],
                   workload=case['workload'], shape=case['shape'], implementation=implementation,
                   status=args.status, reason=args.reason, simulator='simx_timed',
                   node=scheduler[3], job_id=str(args.job), seed=args.seed, pattern=args.pattern,
                   compiler_metrics=metrics,
                   performance=dict(device_cycles=None, compile_time_ms=metrics['compile_time_ms'],
                                    simulator_wall_time_ms=None),
                   correctness=dict(max_abs_error=None, max_rel_error=None, nrmse=None),
                   artifacts=dict(log=str(directory/'run.log'),
                                  scheduler_log=str(ROOT/f'experiments/runs/opt-case-{args.job}.log'),
                                  binary=str(directory/f'{case["workload"]}.vxbin')))
        (directory/'result.json').write_text(json.dumps(row, indent=2)+'\n')
        append([row])
        count += 1
print(f'{count} interrupted runs recorded for own job {args.job}')
