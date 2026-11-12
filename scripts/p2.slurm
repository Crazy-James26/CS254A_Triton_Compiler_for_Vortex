#!/bin/bash
#SBATCH --job-name=triton-vortex-p2
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P2/slurm-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-${SLURM_JOB_ID}
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export TRITON_VORTEX=1 PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1
export TRITON_VORTEX_BUILD=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/build32_tensor_dxa
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache"
export LD_LIBRARY_PATH="$TRITON_VORTEX_BUILD/sw/runtime:$LD_LIBRARY_PATH"
export TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
for previous in /scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-*; do
    [ "$previous" = "$work" ] && continue
    [ -d "$previous/compile" ] || continue
    failed="$project/experiments/runs/P2/archive-$(basename "$previous")"
    [ -d "$failed" ] && continue
    mkdir -p "$failed/compiler" "$failed/ttir-cache"
    rsync -a --exclude='*.o' "$previous/compile/" "$failed/compiler/"
    rsync -a "$previous/triton-cache/" "$failed/ttir-cache/"
done
site=$($python -c 'import site; print(site.getsitepackages()[0])')
if [ ! -e "$site/triton/backends/vortex" ]; then
    ln -s "$project/backend/vortex/backend" "$site/triton/backends/vortex"
fi
cd "$project"
timeout --kill-after=10 600 "$python" tests/compiler/test_end_to_end.py -v -f
