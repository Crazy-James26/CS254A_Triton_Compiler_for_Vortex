#!/usr/bin/env python3
"""Run one variant built by build_native.sh on timed SimX and append one record.

usage: run_native.py <name> <M> <N> <K>   (seed 0, random inputs)
A variant whose name ends in _prof also returns one profile row per CTA.
"""
import hashlib, json, subprocess, sys, time
from pathlib import Path
import numpy as np
PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT))
from baselines.cpu.reference import make_inputs, gemm_reference
from baselines.cpu.correctness import compare
from benchmarks.parse_perf import parse_measurement

name, m, n, k = sys.argv[1], *map(int, sys.argv[2:5])
evidence = PROJECT/'experiments/local/scaling_causes'
tag = f'native_{name}_{m}x{n}x{k}'
work = PROJECT/'build/local/scratch/scaling_causes'/tag
work.mkdir(parents=True, exist_ok=True); (evidence/'logs').mkdir(parents=True, exist_ok=True)
binary = PROJECT/'build/local/build/tests/regression'/f'project_scaling_causes_{name}'
inputs = make_inputs('gemm', dict(M=m, N=n, K=k), 0, 'random')
for key, values in inputs.items(): values.tofile(work/f'{key}.bin')
reference = gemm_reference(inputs['a'], inputs['b'])
log = evidence/'logs'/f'{tag}.log'
started = time.monotonic()
with log.open('w') as stream:
    code = subprocess.run([str(binary/f'native_scaling_causes_{name}'), str(binary/'kernel.vxbin'), str(work),
                           str(work/'output.bin'), str(m), str(n), str(k)], cwd=work, stdout=stream,
                          stderr=subprocess.STDOUT).returncode
record = dict(kind='native', workload='gemm', variant=name, M=m, N=n, K=k, returncode=code,
              wall_s=round(time.monotonic()-started, 1), log=log.name)
if code == 0:
    raw = np.fromfile(work/'output.bin', dtype='<f4')
    actual = raw[:m*n].reshape(reference.shape)
    metrics = compare(actual, reference)
    record.update(passed=bool(metrics['passed']), max_abs_error=float(metrics['max_abs_error']),
                  output_sha256=hashlib.sha256(actual.tobytes()).hexdigest(),
                  kernel_sha256=hashlib.sha256((binary/'kernel.vxbin').read_bytes()).hexdigest(),
                  **parse_measurement(log.read_text()))
    if raw.size > m*n:
        record['profile'] = raw[m*n:].view('<u4').reshape(-1, 8).tolist()
with (evidence/'records.jsonl').open('a') as stream: stream.write(json.dumps(record)+'\n')
record.pop('profile', None)
print(json.dumps(record), flush=True)
