#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-plots
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:05:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/plots-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/report-env/venv/bin/python
mkdir -p "$work"
export PYTHONDONTWRITEBYTECODE=1 MPLCONFIGDIR="$work/matplotlib" OPENBLAS_NUM_THREADS=1
cd "$work"
"$python" "$project/reports/analyze.py" ${REPORT_DRAFT:-}
"$python" "$project/reports/plot_results.py"
