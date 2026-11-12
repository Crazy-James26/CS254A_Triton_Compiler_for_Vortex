#!/bin/bash
#SBATCH --job-name=triton-vortex-p1-sweep
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:45:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P1/sweep-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
native_work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899
build="$native_work/build32_tensor_dxa"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p1-sweep-${SLURM_JOB_ID}
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}" CCACHE_DISABLE=1
export OPENBLAS_NUM_THREADS=4 OMP_NUM_THREADS=4 PYTHONDONTWRITEBYTECODE=1
export LD_LIBRARY_PATH="$build/sw/runtime:$LD_LIBRARY_PATH" VORTEX_DRIVER=simx
mkdir -p "$work/tmp" "$project/experiments/runs/P1/sweep-${SLURM_JOB_ID}"
export TMPDIR="$work/tmp"
cd "$project"
"$python" benchmarks/run.py --build "$build" --scratch "$work/cases" --timeout 45 --resume
"$python" benchmarks/compare.py --phase P1
cd "$build"
for n in 64 128 256; do
    timeout --kill-after=10 180 ./ci/blackbox.sh --driver=simx \
        --app=sgemm_tcu_wg_dxa_mcast --args="-m$n -n$n -k$n" \
        > "$project/experiments/runs/P1/sweep-${SLURM_JOB_ID}/upstream_gemm_${n}.log" 2>&1
done
