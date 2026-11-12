#!/bin/bash
#SBATCH --job-name=triton-vortex-cleanup
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/cleanup-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
mkdir -p "$work"
cd "$work"
for phase in P2 P3 P4 P5 P6; do
    "$python" "$project/scripts/archive_compilations.py" --phase "$phase" --clean
done
# Reusable runtimes remain. The failed RTL object tree is reproducible from
# pinned RTL and the archived diagnostic/padding proof; it is not a runtime.
if [ "$(hostname -s)" = c04 ]; then
    "$python" - <<'PY'
import json
from pathlib import Path
import shutil
import socket
path = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/sw/runtime/librtlsim.so.obj_dir')
if path.exists():
    assert Path('/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/rtl-failure-evidence/padding_proof.json').exists()
    size = sum(p.stat().st_size for p in path.rglob('*') if p.is_file())
    shutil.rmtree(path)
    record = dict(source=str(path), bytes=size, node=socket.gethostname(), cleaned=True,
                  reason='failed RTL generated objects; diagnostic source and exact generation commands retained')
    with Path('/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/cleanup.jsonl').open('a') as stream:
        stream.write(json.dumps(record)+'\n')
    print(json.dumps(record))
PY
fi
