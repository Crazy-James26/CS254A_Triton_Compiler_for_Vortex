#!/usr/bin/env python3
"""Run one manifest comparison in an isolated allocation and archive its scratch."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import socket
import subprocess
import sys

PROJECT = Path(__file__).resolve().parents[1]


def require_baseline():
    baseline = json.loads((PROJECT/'reports/baseline60/verification.json').read_text())
    if not (baseline['verified'] and baseline['attempts_complete']):
        raise RuntimeError('BASELINE60 must finish and pass verification first')
    if os.environ.get('SLURM_CPUS_PER_TASK') != '8':
        raise RuntimeError('optimization simulations require eight requested host CPUs')


def retire(work, archive_dir, code):
    # Preserve compiler evidence before retiring only this allocation's workspace.
    archive = archive_dir/'compilation.tar.gz'
    subprocess.run(['tar', '-czf', str(archive), '--exclude=*.o', '-C', str(work),
                    'compile', 'triton-cache'], check=True)
    subprocess.run(['tar', '-tzf', str(archive)], check=True, stdout=subprocess.DEVNULL)
    digest = hashlib.sha256(archive.read_bytes()).hexdigest()
    shutil.rmtree(work)
    cleanup = dict(job_id=os.environ['SLURM_JOB_ID'],
                   array_index=os.environ.get('SLURM_ARRAY_TASK_ID'),
                   node=socket.gethostname(), source=str(work),
                   archive=str(archive), archive_sha256=digest, cleaned=True,
                   runner_returncode=code)
    (archive_dir/'cleanup.json').write_text(json.dumps(cleanup, indent=2)+'\n')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--manifest', type=Path, required=True)
    parser.add_argument('--index', type=int)
    parser.add_argument('--timeout', type=int)
    args = parser.parse_args()
    require_baseline()
    manifest = json.loads(args.manifest.read_text())
    phase = manifest['phase']
    index = args.index if args.index is not None else int(os.environ['SLURM_ARRAY_TASK_ID'])
    row = manifest['cases'][index]
    timeout = args.timeout or manifest['timeout_seconds']
    if phase not in {f'R{i}' for i in range(6, 11)} or timeout not in {1200, 3600}:
        raise ValueError('unexpected round or process deadline')
    if int(phase[1:]) > 6:
        previous = int(phase[1:])-1
        gate = json.loads((PROJECT/f'reports/optimization_next/R{previous}/acceptance.json').read_text())
        if not gate['accepted']:
            raise RuntimeError('the preceding round must pass acceptance first')
    job = os.environ['SLURM_JOB_ID']
    task = os.environ.get('SLURM_ARRAY_TASK_ID', str(index))
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'{phase.lower()}-{job}-{task}'
    work.mkdir()
    for name in ['tmp', 'compile', 'triton-cache']:
        (work/name).mkdir()
    os.environ.update(TMPDIR=str(work/'tmp'), TRITON_VORTEX_WORK=str(work/'compile'),
                      TRITON_CACHE_DIR=str(work/'triton-cache'), OPENBLAS_NUM_THREADS='1',
                      OMP_NUM_THREADS='1')
    command = [sys.executable, str(PROJECT/'benchmarks/run.py'),
               '--build', os.environ['TRITON_VORTEX_BUILD'], '--scratch', str(work/'cases'),
               '--timeout', str(timeout), '--phase', phase, '--case', row['case_id'],
               '--implementation', row['implementation'], *row['arguments']]
    archive_dir = PROJECT/'experiments/runs'/phase/f'archive-{job}-{task}'
    archive_dir.mkdir(parents=True)
    invocation = dict(manifest=str(args.manifest.resolve()), index=index, case=row,
                      command=command, scratch=str(work), node=socket.gethostname())
    (archive_dir/'invocation.json').write_text(json.dumps(invocation, indent=2)+'\n')
    print(json.dumps(invocation), flush=True)
    code = subprocess.call(command, cwd=work)
    retire(work, archive_dir, code)
    raise SystemExit(code)


if __name__ == '__main__':
    main()
