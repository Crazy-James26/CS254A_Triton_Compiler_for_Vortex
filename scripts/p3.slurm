#!/bin/bash
#SBATCH --job-name=triton-vortex-p3
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P3/slurm-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-${SLURM_JOB_ID}
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export TRITON_VORTEX=1 PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
export TRITON_VORTEX_BUILD=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/build32_tensor_dxa
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache"
export LD_LIBRARY_PATH="$TRITON_VORTEX_BUILD/sw/runtime:$LD_LIBRARY_PATH" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$project"
"$python" scripts/archive_compilations.py --phase P2 --clean
"$python" scripts/archive_compilations.py --phase P3 --clean
timeout --kill-after=10 600 "$python" tests/compiler/test_wgmma.py -v -f
