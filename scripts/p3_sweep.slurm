#!/bin/bash
#SBATCH --job-name=triton-vortex-p3-sweep
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P3/sweep-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-sweep-${SLURM_JOB_ID}
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export TRITON_VORTEX=1 PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=4
export TRITON_VORTEX_BUILD=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/build32_tensor_dxa
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache"
export LD_LIBRARY_PATH="$TRITON_VORTEX_BUILD/sw/runtime:$LD_LIBRARY_PATH" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$project"
"$python" benchmarks/run.py --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --implementation triton_t1 --phase P3 --timeout 600 \
    --case gemm_64 --case gemm_128 --case gemm_256
"$python" benchmarks/run.py --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --implementation triton_t1 --phase P3 --timeout 60 \
    --case gemm_512 --case gemm_1024 --case gemm_2048
"$python" benchmarks/run.py --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --implementation triton_t1 --phase P3 --timeout 120 \
    --case gemm_rect_aligned --case gemm_rect_masked
"$python" benchmarks/compare.py --phase P3
