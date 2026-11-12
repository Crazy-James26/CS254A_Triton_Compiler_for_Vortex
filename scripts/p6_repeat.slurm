#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-repeat
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH --array=0-2%3
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/repeat-%A-%a.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
if [ "$SLURM_ARRAY_TASK_ID" -eq 0 ]; then
    for implementation in native_wgmma_dxa triton_t0 triton_t1 triton_t2; do
        "$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
            --phase P6 --implementation "$implementation" --timeout 600 --case gemm_64 --warmup 1 --repeats 3
    done
else
    implementation=native_unfused_tcu
    if [ "$SLURM_ARRAY_TASK_ID" -eq 2 ]; then implementation=triton_t2; fi
    "$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
        --phase P6 --implementation "$implementation" --timeout 600 --case attention_s64_d64 --warmup 1 --repeats 3
fi
