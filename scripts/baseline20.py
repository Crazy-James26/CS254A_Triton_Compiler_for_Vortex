#!/usr/bin/env python3
"""Run one incomplete matrix cell with its manifest deadline, then retire scratch."""
import argparse
import csv
import hashlib
import json
import os
from pathlib import Path
import shutil
import socket
import subprocess
import sys
import time

PROJECT = Path(__file__).resolve().parents[1]
MANIFEST = PROJECT/'experiments/configs/baseline20.json'


def prepare():
    with (PROJECT/'reports/optimization/coverage.csv').open() as file:
        rows = [row for row in csv.DictReader(file) if row['status'] != 'PASS']
    assert len(rows) == 28 and all('2048' not in row['case_id'] for row in rows)
    MANIFEST.write_text(json.dumps(dict(phase='BASELINE20', timeout_seconds=1200, cases=rows), indent=2)+'\n')


def run(args):
    manifest = json.loads(args.manifest.read_text())
    phase = manifest['phase']
    row = manifest['cases'][args.index]
    job = os.environ['SLURM_JOB_ID']
    task = os.environ.get('SLURM_ARRAY_TASK_ID', str(args.index))
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'{phase.lower()}-{job}-{task}'
    work.mkdir()
    for name in ['tmp', 'compile', 'triton-cache']:
        (work/name).mkdir()
    os.environ.update(TMPDIR=str(work/'tmp'), TRITON_VORTEX_WORK=str(work/'compile'),
                      TRITON_CACHE_DIR=str(work/'triton-cache'), OPENBLAS_NUM_THREADS='1', OMP_NUM_THREADS='1')
    command = [sys.executable, str(PROJECT/'benchmarks/run.py'), '--build', os.environ['TRITON_VORTEX_BUILD'],
               '--scratch', str(work/'cases'), '--timeout', str(manifest['timeout_seconds']), '--phase', phase,
               '--case', row['case_id'], '--implementation', row['implementation']]
    if row['implementation'] == 'triton_t1':
        dimension = int(row['case_id'].split('_d')[1])
        command += ['--attention-layout', 'k_major', '--attention-bn', '32' if dimension == 64 else '8',
                    '--direct-b-views', '--reuse-local-buffers', '--relax-readonly-sync', '--wgmma-nrc', '16']
    print(json.dumps(dict(index=args.index, cell=row, command=command, scratch=str(work))), flush=True)
    code = subprocess.call(command, cwd=work)
    # The runner has preserved binaries, IR, metadata and failure logs in home.
    # Keep a compact copy of remaining build evidence before deleting our own work.
    destination = PROJECT/'experiments/runs'/phase/f'archive-{job}-{task}'
    destination.mkdir(parents=True)
    archive = destination/'compilation.tar.gz'
    subprocess.run(['tar', '-czf', str(archive), '--exclude=*.o', '-C', str(work), 'compile', 'triton-cache'], check=True)
    subprocess.run(['tar', '-tzf', str(archive)], check=True, stdout=subprocess.DEVNULL)
    entry = dict(job_id=job, array_index=task, node=socket.gethostname(), source=str(work),
                 archive=str(archive), archive_sha256=hashlib.sha256(archive.read_bytes()).hexdigest(),
                 cleaned=True, timestamp=time.time())
    (destination/'cleanup.json').write_text(json.dumps(entry, indent=2)+'\n')
    shutil.rmtree(work)
    if code:
        raise SystemExit(code)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--prepare', action='store_true')
    parser.add_argument('--index', type=int)
    parser.add_argument('--manifest', type=Path, default=MANIFEST)
    args = parser.parse_args()
    prepare() if args.prepare else run(args)


if __name__ == '__main__':
    main()
