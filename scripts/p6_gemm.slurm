#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-gemm
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:35:00
#SBATCH --array=0-2%3
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/gemm-%A-%a.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
implementations=(native_wgmma_dxa triton_t1 triton_t2)
implementation=${implementations[$SLURM_ARRAY_TASK_ID]}
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --phase P6 --implementation "$implementation" --timeout 600 \
    --case gemm_64 --case gemm_128 --case gemm_256
deadline=600
if [ "$implementation" = triton_t1 ]; then deadline=90; fi
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --phase P6 --implementation "$implementation" --timeout "$deadline" --case gemm_512
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --phase P6 --implementation "$implementation" --timeout 90 --case gemm_1024 --case gemm_2048
