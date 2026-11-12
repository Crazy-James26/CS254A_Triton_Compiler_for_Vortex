#!/bin/bash
#SBATCH --job-name=triton-vortex-layout-check
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:15:00
#SBATCH --array=0-9%4
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/layout-%A-%a.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}" TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000
export OPT_STAGES=$((1+SLURM_ARRAY_TASK_ID/5))
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
tests=(d64 d128 causal_average zeros second_seed)
"$python" "$project/tests/attention/test_layout.py" "Layout.test_${tests[$((SLURM_ARRAY_TASK_ID%5))]}" -v
