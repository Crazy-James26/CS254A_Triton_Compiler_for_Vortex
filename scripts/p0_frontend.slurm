#!/bin/bash
#SBATCH --job-name=triton-vortex-env
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:30:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P0/frontend-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-${SLURM_JOB_ID}
mkdir -p "$work/tmp"
export TMPDIR="$work/tmp"
export PIP_CACHE_DIR="$work/pip-cache"
export TRITON_CACHE_DIR="$work/triton-cache"
export PYTHONDONTWRITEBYTECODE=1
venv=${TRITON_VENV:-$work/venv}
if [ ! -x "$venv/bin/python" ]; then python3 -m venv "$venv"; fi
"$venv/bin/python" -m pip install 'triton==3.3.1' 'numpy==2.2.6'
logdir="$project/experiments/runs/P0/frontend-${SLURM_JOB_ID}"
mkdir -p "$logdir"
"$venv/bin/python" -m pip freeze > "$logdir/requirements.lock"
"$venv/bin/python" "$project/scripts/p0_frontend.py" "$logdir"
du -sh "$work/pip-cache" > "$logdir/cleanup.log" 2>&1 || true
rm -rf -- "$work/pip-cache" "$work/tmp"
printf '%s\n' "$venv/bin/python" > "$logdir/python-path.txt"
