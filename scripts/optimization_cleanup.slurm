#!/bin/bash
#SBATCH --job-name=triton-vortex-opt-clean
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/opt-cleanup-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
cd /scratch/jameszhang23/Triton_2_Vortex_Compiler
"$python" "$project/scripts/archive_compilations.py" --phase "${1:?round required}" --clean
