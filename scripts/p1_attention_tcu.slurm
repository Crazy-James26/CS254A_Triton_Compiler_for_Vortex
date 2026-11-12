#!/bin/bash
#SBATCH --job-name=triton-vortex-p1-attn-tcu
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=00:45:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P1/tcu-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p1-tcu-${SLURM_JOB_ID}
build=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/build32_tensor_dxa
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}" CCACHE_DISABLE=1
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
export LD_LIBRARY_PATH="$build/sw/runtime:$LD_LIBRARY_PATH" VORTEX_DRIVER=simx
logs="$project/experiments/runs/P1/tcu-${SLURM_JOB_ID}"
mkdir -p "$work/tmp" "$logs" "$build/tests/regression/project_attention_tcu"
export TMPDIR="$work/tmp"
cp "$project/baselines/vortex_native/attention_tcu/Makefile" "$build/tests/regression/project_attention_tcu/Makefile"
cd "$build"
make -C tests/regression/project_attention_tcu > "$logs/build.log" 2>&1
make -C tests/regression/project_attention_tcu runtime-simx > "$logs/runtime.log" 2>&1
cp tests/regression/project_attention_tcu/kernel.dump "$logs/kernel.dump"
cp tests/regression/project_attention_tcu/kernel.vxbin "$logs/kernel.vxbin"
cd "$project"
"$python" benchmarks/run.py --build "$build" --scratch "$work/cases" \
    --case attention_s64_d64 --implementation native_unfused_tcu --timeout 300
