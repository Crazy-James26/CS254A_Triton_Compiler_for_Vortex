#!/bin/bash
#SBATCH --job-name=triton-vortex-pipeline-check
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=1G
#SBATCH --time=00:10:00
#SBATCH --array=0-6%4
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/pipeline-%A-%a.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}" TRITON_VORTEX_EVENT_TIMEOUT_NS=300000000000
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
tests=(one_iteration even_iterations odd_iterations masked_tail empty_loop negative_bound bounded_loop)
"$python" "$project/tests/compiler/test_pipeline.py" "Pipeline.test_${tests[$SLURM_ARRAY_TASK_ID]}" -v
