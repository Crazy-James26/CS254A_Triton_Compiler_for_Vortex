#!/bin/bash
#SBATCH --job-name=triton-vortex-native-c03
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:15:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P5/native-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
export MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-${SLURM_JOB_ID}
mkdir -p "$work/tmp"
export TMPDIR="$work/tmp"
cd "$work"
"$python" "$project/scripts/build_native.py" --build "$TRITON_VORTEX_BUILD" \
    --logs "$project/experiments/runs/P5/native-${SLURM_JOB_ID}" --suffix v3
"$python" -m unittest discover -s "$project/tests/baselines" -v
