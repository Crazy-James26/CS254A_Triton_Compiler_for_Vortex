#!/bin/bash
#SBATCH --job-name=triton-vortex-p4
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P4/slurm-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p4-${SLURM_JOB_ID}
source "$project/scripts/compute_env.sh"
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache"
export TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$project"
"$python" scripts/archive_compilations.py --phase P3 --clean
"$python" scripts/archive_compilations.py --phase P4 --clean
timeout --kill-after=10 900 "$python" scripts/compiler_regressions.py P4
