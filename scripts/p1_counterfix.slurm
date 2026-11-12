#!/bin/bash
#SBATCH --job-name=triton-vortex-counter-check
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:45:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P1/counterfix-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p1-counter-${SLURM_JOB_ID}
build=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/build32_tensor_dxa
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}" CCACHE_DISABLE=1
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
export LD_LIBRARY_PATH="$build/sw/runtime:$LD_LIBRARY_PATH" VORTEX_DRIVER=simx
logs="$project/experiments/runs/P1/counterfix-${SLURM_JOB_ID}"
mkdir -p "$work/tmp" "$logs"
export TMPDIR="$work/tmp"
cd "$project"
"$python" scripts/build_native.py --build "$build" --logs "$logs/build" --suffix v2
"$python" scripts/check_counter_contract.py "$work/counter" "$logs"
"$python" -m unittest discover -s tests/baselines -v > "$logs/runner_tests.log" 2>&1
"$python" benchmarks/run.py --build "$build" --scratch "$work/cases" \
    --case gemm_64 --timeout 300
"$python" benchmarks/run.py --build "$build" --scratch "$work/cases" \
    --case attention_s64_d64 --implementation native_unfused_tcu --timeout 300
"$python" scripts/correct_p1_counters.py
