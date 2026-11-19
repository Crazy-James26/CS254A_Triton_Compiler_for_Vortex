#!/bin/bash
#SBATCH --job-name=triton-vortex-retire-interrupted
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=normal
#SBATCH --nodelist=c04
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/retire-interrupted-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
export PYTHONPATH="$project:$project/scripts${PYTHONPATH:+:$PYTHONPATH}"
"$python" "$project/scripts/retire_interrupted.py" "$1"
