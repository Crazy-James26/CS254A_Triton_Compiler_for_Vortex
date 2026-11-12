#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-attn
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:35:00
#SBATCH --array=0-3%4
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/attention-%A-%a.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
dimension=64
if [ $((SLURM_ARRAY_TASK_ID % 2)) -eq 1 ]; then dimension=128; fi
implementation=triton_t2
deadline=1500
if [ "$SLURM_ARRAY_TASK_ID" -ge 2 ]; then implementation=native_unfused_tcu; deadline=1800; fi
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
"$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
    --phase P6 --implementation "$implementation" --timeout "$deadline" \
    --case "attention_s256_d${dimension}"
