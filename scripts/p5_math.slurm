#!/bin/bash
#SBATCH --job-name=triton-vortex-p5-math
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=00:15:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P5/math-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000
mkdir -p "$TRITON_VORTEX_WORK" "$TMPDIR"
cd "$work"
timeout --kill-after=5 600 "$python" "$project/tests/attention/test_fast_exp.py" FastExp.test_range_and_special_values -v
for test in test_09_fast_math_d64 test_10_fast_math_d128; do
    timeout --kill-after=5 600 "$python" "$project/tests/attention/test_streaming.py" "Streaming.$test" -v -f
done
