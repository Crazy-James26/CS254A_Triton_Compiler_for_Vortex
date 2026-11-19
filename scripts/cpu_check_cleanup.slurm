#!/bin/bash
#SBATCH --job-name=triton-vortex-cpu-archive
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/cpu-archive-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
python3 - "$project" <<'PY'
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
root = Path(sys.argv[1])
active = set(subprocess.check_output(['squeue', '-h', '-u', 'jameszhang23', '-o', '%A'], text=True).split())
for job in ['655140', '655144']:
    assert job not in active
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'cpu-check-{job}'
    if not work.exists():
        continue
    assert not work.is_symlink()
    logs = root/'experiments/runs'/f'cpu-scaling-{job}'
    archive = logs/'scratch-evidence.tar.gz'
    subprocess.run(['tar', '-czf', str(archive), '--exclude=*.o', '--exclude=vortex/third_party',
                    '-C', str(work), '.'], check=True)
    subprocess.run(['tar', '-tzf', str(archive)], check=True, stdout=subprocess.DEVNULL)
    record = dict(source=str(work), archive=str(archive), cleaned=True,
                  sha256=hashlib.sha256(archive.read_bytes()).hexdigest())
    (logs/'cleanup.json').write_text(json.dumps(record, indent=2)+'\n')
    shutil.rmtree(work)
    print(json.dumps(record), flush=True)
PY
