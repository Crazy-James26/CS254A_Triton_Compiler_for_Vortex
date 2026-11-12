#!/bin/bash
#SBATCH --job-name=triton-vortex-report-env
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/report-env-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/report-env
mkdir -p "$work/tmp"
export TMPDIR="$work/tmp"
python3 -m venv "$work/venv"
"$work/venv/bin/python" -m pip install --no-cache-dir 'numpy==2.2.6' 'matplotlib==3.10.3'
"$work/venv/bin/python" -m pip freeze > "$project/experiments/runs/P6/report-requirements.lock"
echo 'Isolated plotting environment ready'
