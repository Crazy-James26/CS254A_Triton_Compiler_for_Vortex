#!/usr/bin/env python3
"""Check that retired R6–R10 workspaces are gone; keep reusable environments."""
import datetime
import json
import os
from pathlib import Path
import re
import socket
import subprocess

PROJECT = Path(__file__).resolve().parents[1]
SCRATCH = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')


def main():
    node = socket.gethostname().split('.')[0]
    assert node in {'c02', 'c03', 'c04'} and SCRATCH.stat().st_uid == os.getuid()
    pattern = re.compile(r'r(?:6|7|8|9|10)(?:[-_]check)?-\d+(?:-\d+)?')
    leftover = [str(path) for path in sorted(SCRATCH.iterdir()) if path.is_dir() and pattern.fullmatch(path.name)]
    reusable = {}
    for name in ['node-env', 'report-env']:
        path = SCRATCH/name
        if path.exists():
            reusable[name] = dict(path=str(path), bytes=int(subprocess.check_output(['du', '-sb', str(path)], text=True).split()[0]))
    result = dict(node=node, job_id=os.environ['SLURM_JOB_ID'],
                  time_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                  retired_round_workspace_leftovers=leftover, reusable_environments_preserved=reusable,
                  passed=not leftover)
    (PROJECT/f'reports/optimization_next/storage_{node}.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))
    assert not leftover, 'inspect leftovers against terminal job records before removing anything'


if __name__ == '__main__':
    main()
