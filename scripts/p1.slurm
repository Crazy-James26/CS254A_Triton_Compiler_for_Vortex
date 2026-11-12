#!/bin/bash
#SBATCH --job-name=triton-vortex-p1
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P1/slurm-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
native_work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p1-${SLURM_JOB_ID}
build="$native_work/build32_tensor_dxa"
python=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/venv/bin/python
source "$project/scripts/host_env.sh"
export MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}" CCACHE_DISABLE=1
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
export TMPDIR="$work/tmp"
mkdir -p "$TMPDIR" "$project/experiments/runs/P1/build-${SLURM_JOB_ID}"
logs="$project/experiments/runs/P1/build-${SLURM_JOB_ID}"
cd "$project"
"$python" -m unittest discover -s tests/baselines -v > "$logs/cpu_reference.log" 2>&1
cd "$build"
"$native_work/vortex/configure" --xlen=32 --tooldir=/home/jameszhang23/CS254/vortex-tools \
    > "$logs/configure.log" 2>&1
for app in gemm attention; do
    mkdir -p "tests/regression/project_$app"
    cp "$project/baselines/vortex_native/$app/Makefile" "tests/regression/project_$app/Makefile"
    make -C "tests/regression/project_$app" > "$logs/${app}_build.log" 2>&1
    make -C "tests/regression/project_$app" runtime-simx > "$logs/${app}_runtime.log" 2>&1
    cp "tests/regression/project_$app/kernel.dump" "$logs/${app}.dump"
    cp "tests/regression/project_$app/kernel.vxbin" "$logs/${app}.vxbin"
done
export LD_LIBRARY_PATH="$build/sw/runtime:$LD_LIBRARY_PATH"
export VORTEX_DRIVER=simx
cd "$project"
run_small() {
    local pattern=$1 seed=$2
    "$python" benchmarks/run.py --build "$build" --scratch "$work/cases" \
        --case gemm_64 --case attention_s64_d64 --pattern "$pattern" --seed "$seed" --timeout 420
}
run_small random 0 > "$logs/random_seed0.log" 2>&1 &
random0=$!
run_small random 1 > "$logs/random_seed1.log" 2>&1 &
random1=$!
(
    for pattern in zeros structured constant; do run_small "$pattern" 0; done
) > "$logs/structured_inputs.log" 2>&1 &
structured=$!
wait "$random0"
wait "$random1"
wait "$structured"
"$python" benchmarks/run.py --build "$build" --scratch "$work/cases" \
    --case gemm_rect_aligned --case gemm_rect_masked --timeout 60
printf '%s\n' FINISHED > "$logs/build_and_run_finished.txt"
