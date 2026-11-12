#!/bin/bash
#SBATCH --job-name=triton-vortex-opt-report
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/opt-report-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/report-env/venv/bin/python
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
mkdir -p "$work"
export PYTHONDONTWRITEBYTECODE=1 MPLCONFIGDIR="$work/matplotlib" OPENBLAS_NUM_THREADS=1
cd "$work"
if [ "${1:-final}" = ablations ]; then
    "$python" "$project/reports/optimization/analyze.py" --partial
    "$python" "$project/reports/optimization/plot.py" --ablations-only
    exit
fi
"$python" "$project/reports/optimization/analyze.py" --freeze
"$python" "$project/reports/optimization/coverage.py"
"$python" "$project/reports/optimization/plot.py"
"$python" "$project/scripts/verify_optimization.py"
"$python" "$project/scripts/verify_delivery.py"
