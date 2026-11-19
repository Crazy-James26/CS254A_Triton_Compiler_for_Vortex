#!/bin/bash
#SBATCH --job-name=triton-vortex-gemm-tune
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=1G
#SBATCH --time=01:05:00
#SBATCH --array=0-7%4
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/gemm-tune-%A-%a.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
depths=(16 32 64 128)
implementation=triton_t2
if [ "$SLURM_ARRAY_TASK_ID" -ge 4 ]; then implementation=triton_t3; fi
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --phase R4 --timeout 1200 --implementation "$implementation" --reuse-local-buffers \
    --relax-readonly-sync --gemm-bk "${depths[$((SLURM_ARRAY_TASK_ID%4))]}" \
    --case gemm_64 --case gemm_256 --case gemm_rect_masked
