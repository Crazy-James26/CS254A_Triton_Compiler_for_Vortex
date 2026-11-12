#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-check
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/check-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000 PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
"$python" -m unittest discover -s "$project/tests/baselines" -v
"$python" "$project/scripts/compiler_regressions.py" P4
"$python" "$project/tests/compiler/test_local_reuse.py" Reuse.test_carried_value_observed_after_dot -v
"$python" "$project/tests/attention/test_fast_exp.py" FastExp.test_range_and_special_values -v
for test in test_06_full_output_d128 test_07_full_output_d64 test_08_full_output_simt test_09_fast_math_d64 test_10_fast_math_d128 test_11_zero_scores_and_values test_12_uniform_causal_average; do
    "$python" "$project/tests/attention/test_streaming.py" "Streaming.$test" -v -f
done
