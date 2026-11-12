"""Preserve incomplete runs after scheduler preemption, without invented results."""
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT/'scripts'))
from record_p0 import append

for job in ['645755', '645756', '645757']:
    task = {'645755': 0, '645756': 1, '645757': 2}[job]
    scheduler_log = ROOT/f'experiments/runs/P6/attention-645746-{task}.log'
    evidence = scheduler_log.read_text()
    if f'JOB {job} ON c03 CANCELLED' not in evidence or 'DUE TO PREEMPTION' not in evidence:
        raise RuntimeError(f'no scheduler preemption evidence for {job}')
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'p6-{job}'/'cases'
    cases = json.loads((ROOT/'benchmarks/cases/attention.json').read_text())['cases']
    for directory in work.iterdir():
        run_id = directory.name
        case = next(case for case in cases if run_id.startswith(case['id']+'_'))
        logs = ROOT/'experiments/runs/P6'/run_id
        if (logs/'result.json').exists(): continue
        metrics_file = logs/'worker_metrics.json'
        metrics = json.loads(metrics_file.read_text()) if metrics_file.exists() else {}
        record = dict(run_id=run_id, phase='P6', case_id=case['id'], workload=case['workload'],
                      shape=case['shape'], status='PREEMPTED', job_id=job, node='c03',
                      implementation='native_unfused_tcu' if job == '645757' else 'triton_t2', simulator='simx_timed',
                      reason='Slurm preempted the low-QOS allocation before a numerical result',
                      performance=dict(device_cycles=None, compile_time_ms=metrics.get('compile_time_ms')),
                      compiler_metrics=metrics,
                      artifacts=dict(log=str(logs/'run.log'), scheduler_log=str(scheduler_log)))
        (logs/'result.json').write_text(json.dumps(record, indent=2)+'\n')
        append([record])
        print(run_id, 'PREEMPTED')
