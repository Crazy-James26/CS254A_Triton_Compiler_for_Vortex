#!/bin/bash
#SBATCH --job-name=triton-vortex-final-report
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=normal
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/final-report-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/final-report-${SLURM_JOB_ID}
plot_python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/report-env/venv/bin/python
mkdir "$work"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 MPLCONFIGDIR="$work/matplotlib"
cd "$work"
"$plot_python" "$project/scripts/report_r10.py"
"$plot_python" "$project/scripts/report_final_optimization.py" "$@"
"$plot_python" "$project/scripts/plot_final_optimization.py"
"$plot_python" "$project/scripts/verify_final_delivery.py" "$@"
rm -r "$work"
