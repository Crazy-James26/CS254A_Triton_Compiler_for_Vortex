#!/bin/bash
#SBATCH --job-name=triton-vortex-opt-case
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=04:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/opt-case-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" \
    --scratch "$work/cases" --timeout 13800 "$@"
