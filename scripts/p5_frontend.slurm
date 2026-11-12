#!/bin/bash
#SBATCH --job-name=triton-vortex-p5-ttir
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:05:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P5/frontend-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-${SLURM_JOB_ID}
mkdir -p "$work"
cd "$work"
"$python" "$project/scripts/p5_frontend.py" "$project/experiments/runs/P5/frontend-${SLURM_JOB_ID}"
