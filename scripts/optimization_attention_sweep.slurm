#!/bin/bash
#SBATCH --job-name=triton-vortex-attention-tune
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=1G
#SBATCH --time=00:45:00
#SBATCH --array=0-5%3
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/attention-tune-%A-%a.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
implementation=triton_t2
dimension=64
depth=8
output=0
case "$SLURM_ARRAY_TASK_ID" in
1) depth=16 ;;
2) depth=32 ;;
3) dimension=128 ;;
4) implementation=triton_t3 ;;
5) implementation=triton_t3; dimension=128; output=64 ;;
esac
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --phase R4 --timeout 1200 --implementation "$implementation" --reuse-local-buffers \
    --direct-b-views --relax-readonly-sync --attention-layout k_major --attention-bn "$depth" \
    --attention-bo "$output" --case "attention_s64_d${dimension}" --case "attention_s128_d${dimension}"
