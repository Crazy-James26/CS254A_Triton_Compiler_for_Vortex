"""Archive retired compiler runs before removing their scratch intermediates."""

import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import socket
import subprocess


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--phase', required=True, choices=['P2', 'P3', 'P4', 'P5', 'P6', 'R1', 'R2', 'R3', 'R4', 'R5'])
    parser.add_argument('--clean', action='store_true')
    args = parser.parse_args()
    if socket.gethostname().split('.')[0] not in {f'c0{i}' for i in range(6)}:
        parser.error('archive compute scratch from its own node')
    project = Path(__file__).resolve().parents[1]
    scratch = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')
    active = set(subprocess.check_output(['squeue', '-r', '-h', '-u', str(os.getuid()), '-o', '%A'], text=True).split())
    records = []
    prefixes = [args.phase.lower()]+(['exp'] if args.phase == 'P5' else [])
    allowed_jobs = None
    if args.phase.startswith('R'):
        prefixes = ['opt']
        allowed_jobs = {str(row.get('job_id'))
                        for row in map(json.loads, (project/'experiments/results.jsonl').read_text().splitlines())
                        if row.get('phase') == args.phase and row.get('node', '').split('.')[0] == socket.gethostname().split('.')[0]}
    directories = [directory for prefix in prefixes for directory in scratch.glob(prefix+'-*')]
    for directory in sorted(directories):
        match = re.fullmatch('(?:'+'|'.join(prefixes)+r')-(?:sweep-)?(\d+)', directory.name)
        if not match or match[1] in active or directory.is_symlink(): continue
        if allowed_jobs is not None and match[1] not in allowed_jobs: continue
        destination = project/'experiments/runs'/args.phase/('archive-'+directory.name)
        for name in ['compile', 'triton-cache', 'cache']:
            source = directory/name
            if not source.exists(): continue
            target = destination/name
            target.mkdir(parents=True, exist_ok=True)
            shutil.copytree(source, target, dirs_exist_ok=True, ignore=shutil.ignore_patterns('*.o'))
            for path in source.rglob('*'):
                if not path.is_file() or path.suffix == '.o': continue
                copied = target/path.relative_to(source)
                if hashlib.sha256(path.read_bytes()).digest() != hashlib.sha256(copied.read_bytes()).digest():
                    raise RuntimeError(f'archive checksum mismatch: {path}')
        bytes_used = sum(p.stat().st_size for p in directory.rglob('*') if p.is_file())
        record = dict(source=str(directory), archive=str(destination), bytes=bytes_used,
                      node=socket.gethostname(), cleaned=args.clean)
        if args.clean: shutil.rmtree(directory)
        records.append(record)
    output = project/'experiments/cleanup.jsonl'
    with output.open('a') as stream:
        fcntl.flock(stream, fcntl.LOCK_EX)
        for record in records: stream.write(json.dumps(record)+'\n')
    print(f'Archived {len(records)} retired {args.phase} runs; cleaned={args.clean}', flush=True)


if __name__ == '__main__':
    main()
