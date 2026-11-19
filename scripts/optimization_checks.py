#!/usr/bin/env python3
"""Run a round's correctness methods in separate device processes."""
import argparse
import importlib
import json
import os
from pathlib import Path
import socket
import subprocess
import sys
import time

from optimization_round import PROJECT, require_baseline, retire


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('phase', choices=[f'R{i}_CHECK' for i in range(7, 11)])
    parser.add_argument('module')
    parser.add_argument('classes', nargs='+')
    args = parser.parse_args()
    require_baseline()
    previous = int(args.phase.split('_')[0][1:])-1
    acceptance = json.loads((PROJECT/f'reports/optimization_next/R{previous}/acceptance.json').read_text())
    if not acceptance['accepted']:
        raise RuntimeError('the preceding round must pass acceptance first')
    job = os.environ['SLURM_JOB_ID']
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'{args.phase.lower()}-{job}'
    work.mkdir()
    for name in ['tmp', 'compile', 'triton-cache']:
        (work/name).mkdir()
    os.environ.update(TMPDIR=str(work/'tmp'), TRITON_VORTEX_WORK=str(work/'compile'),
                      TRITON_CACHE_DIR=str(work/'triton-cache'), TRITON_OPT_PHASE=args.phase,
                      TRITON_OPT_RELAX='1', OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1',
                      TRITON_VORTEX_EVENT_TIMEOUT_NS='120000000000')
    sys.path.insert(0, str(PROJECT/'tests/compiler'))
    module = importlib.import_module(args.module)
    checks = [f'{name}.{method}' for name in args.classes
              for method in sorted(dir(getattr(module, name))) if method.startswith('test_')]
    output = PROJECT/'experiments/runs'/args.phase/f'suite-{job}'
    output.mkdir(parents=True)
    suite = dict(job_id=job, node=socket.gethostname(), requested_cpus=8,
                 expected_checks=checks, executed=[], complete=False, passed=False)
    code = 0
    for name in checks:
        directory = work/name
        directory.mkdir()
        command = [sys.executable, str(PROJECT/'tests/compiler'/f'{args.module}.py'), name, '-v']
        started = time.monotonic()
        with (output/f'{name}.log').open('w') as log:
            try:
                result = subprocess.run(command, cwd=directory, stdout=log,
                                        stderr=subprocess.STDOUT, timeout=120)
                code, status = result.returncode, 'PASS' if result.returncode == 0 else 'FAIL'
            except subprocess.TimeoutExpired:
                code, status = 1, 'TIMEOUT'
        suite['executed'].append(dict(name=name, status=status, command=command,
                                      seconds=time.monotonic()-started))
        (output/'suite.json').write_text(json.dumps(suite, indent=2)+'\n')
        print(f'{name}: {status}', flush=True)
        if code:
            break
    suite.update(complete=len(suite['executed']) == len(checks), passed=code == 0)
    (output/'suite.json').write_text(json.dumps(suite, indent=2)+'\n')
    retire(work, output, code)
    raise SystemExit(code)


if __name__ == '__main__':
    main()
