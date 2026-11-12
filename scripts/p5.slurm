#!/bin/bash
#SBATCH --job-name=triton-vortex-p5
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P5/slurm-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
"$python" "$project/scripts/archive_compilations.py" --phase P4 --clean
"$python" "$project/scripts/archive_compilations.py" --phase P5 --clean
for test in ${P5_TESTS:-test_01_simt_causal_tail test_02_tensor_causal_tail test_03_multihead_d64 test_04_multihead_d128 test_05_structured test_06_full_output_d128 test_07_full_output_d64 test_08_full_output_simt}; do
    timeout --kill-after=5 660 "$python" "$project/tests/attention/test_streaming.py" "Streaming.$test" -v -f
done
