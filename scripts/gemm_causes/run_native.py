#!/usr/bin/env python3
"""Run one variant built by build_native.sh on timed SimX and append one record.

usage: run_native.py <name> <N>   (square N x N x N, seed 0, random inputs)
"""
import hashlib, json, os, subprocess, sys, time
from pathlib import Path
import numpy as np
PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT))
from baselines.cpu.reference import make_inputs, gemm_reference
from baselines.cpu.correctness import compare
from benchmarks.parse_perf import parse_measurement

name, n = sys.argv[1], int(sys.argv[2])
evidence = PROJECT/'experiments/local/gemm_causes'
work = PROJECT/'build/local/scratch/gemm_causes'/f'native_{name}_{n}'
work.mkdir(parents=True, exist_ok=True); (evidence/'logs').mkdir(parents=True, exist_ok=True)
binary = PROJECT/'build/local/build/tests/regression'/f'project_gemm_causes_{name}'
shape = dict(M=n, N=n, K=n)
inputs = make_inputs('gemm', shape, 0, 'random')
for key, values in inputs.items(): values.tofile(work/f'{key}.bin')
reference = gemm_reference(inputs['a'], inputs['b'])
log = evidence/'logs'/f'native_{name}_{n}.log'
started = time.monotonic()
with log.open('w') as stream:
    code = subprocess.run([str(binary/f'native_gemm_causes_{name}'), str(binary/'kernel.vxbin'), str(work), str(work/'output.bin'),
                           str(n), str(n), str(n)], cwd=work, stdout=stream, stderr=subprocess.STDOUT).returncode
record = dict(kind='native', variant=name, N=n, returncode=code, wall_s=round(time.monotonic()-started, 1), log=log.name)
if code == 0:
    actual = np.fromfile(work/'output.bin', dtype='<f4').reshape(reference.shape)
    metrics = compare(actual, reference)
    record.update(passed=bool(metrics['passed']), max_abs_error=float(metrics['max_abs_error']),
                  output_sha256=hashlib.sha256(actual.tobytes()).hexdigest(),
                  kernel_sha256=hashlib.sha256((binary/'kernel.vxbin').read_bytes()).hexdigest(),
                  **parse_measurement(log.read_text()))
with (evidence/'records.jsonl').open('a') as stream: stream.write(json.dumps(record)+'\n')
print(json.dumps(record), flush=True)
