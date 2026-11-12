#!/bin/bash
#SBATCH --job-name=triton-vortex-p5-native
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=00:35:00
#SBATCH --array=64,128%2
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P5/native-sweep-%A-%a.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-${SLURM_JOB_ID}
mkdir -p "$work/tmp"
export TMPDIR="$work/tmp"
cd "$work"
for length in 64 128 256 512 1024; do
    deadline=60
    if [ "$length" -le 128 ]; then deadline=600; fi
    "$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" \
        --implementation native_unfused_tcu --phase P5 --timeout "$deadline" \
        --case "attention_s${length}_d${SLURM_ARRAY_TASK_ID}"
done
