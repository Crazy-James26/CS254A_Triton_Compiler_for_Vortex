#!/bin/bash
#SBATCH --job-name=triton-vortex-p4-sweep
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:45:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P4/sweep-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p4-sweep-${SLURM_JOB_ID}
source "$project/scripts/compute_env.sh"
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$project"
for implementation in triton_t1 triton_t2; do
    "$python" benchmarks/run.py --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
        --implementation "$implementation" --phase P4 --timeout 600 \
        --case gemm_64 --case gemm_128 --case gemm_rect_aligned --case gemm_rect_masked
done
"$python" benchmarks/run.py --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --implementation triton_t2 --phase P4 --timeout 600 --case gemm_256
"$python" benchmarks/compare.py --phase P4
"$python" benchmarks/summarize_dxa.py
