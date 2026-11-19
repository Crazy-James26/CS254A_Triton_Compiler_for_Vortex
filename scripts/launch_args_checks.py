#!/usr/bin/env python3
"""Exercise promoted entry values with one device lifetime per child process."""
import json
import os
from pathlib import Path
import socket
import subprocess
import sys
import time

from optimization_round import PROJECT, require_baseline, retire


def main():
    require_baseline()
    job = os.environ['SLURM_JOB_ID']
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'r6-check-{job}'
    work.mkdir()
    for name in ['tmp', 'compile', 'triton-cache']:
        (work/name).mkdir()
    os.environ.update(TMPDIR=str(work/'tmp'), TRITON_VORTEX_WORK=str(work/'compile'),
                      TRITON_CACHE_DIR=str(work/'triton-cache'), TRITON_OPT_PHASE='R6_CHECK',
                      TRITON_OPT_RELAX='1', OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1',
                      TRITON_VORTEX_EVENT_TIMEOUT_NS='120000000000')
    sys.path.insert(0, str(PROJECT/'tests/compiler'))
    import test_launch_args as tests
    checks = [f'{cls.__name__}.{name}'
              for cls in [tests.LaunchArgs, tests.LaunchArgsPipeline]
              for name in sorted(dir(cls)) if name.startswith('test_')]
    output = PROJECT/'experiments/runs/R6_CHECK'/f'suite-{job}'
    output.mkdir(parents=True)
    suite = dict(job_id=job, node=socket.gethostname(), requested_cpus=8,
                 expected_checks=checks, executed=[], complete=False, passed=False)
    code = 0
    for name in checks:
        directory = work/name
        directory.mkdir()
        command = [sys.executable, str(PROJECT/'tests/compiler/test_launch_args.py'), name, '-v']
        started = time.monotonic()
        with (output/f'{name}.log').open('w') as log:
            try:
                result = subprocess.run(command, cwd=directory, stdout=log,
                                        stderr=subprocess.STDOUT, timeout=120)
                code = result.returncode
                status = 'PASS' if code == 0 else 'FAIL'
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
