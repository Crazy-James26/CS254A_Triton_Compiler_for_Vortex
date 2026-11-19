#!/bin/bash
#SBATCH --job-name=triton-vortex-baseline60-report
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/baseline60-report-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
cd /scratch/jameszhang23/Triton_2_Vortex_Compiler
"$python" "$project/scripts/report_baseline20.py" --phase BASELINE60
"$python" "$project/scripts/verify_baseline20.py" --phase BASELINE60
