#!/bin/bash
#SBATCH --job-name=triton-vortex-opt
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=1G
#SBATCH --time=01:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/optimization-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}"
export TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"

run_case() {
    "$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" \
        --scratch "$work/cases" --phase "$round" --timeout 1200 "$@"
}

round=${1:?round required}
case "$round" in
R1)
    "$python" "$project/tests/compiler/test_local_reuse.py" -v
    for profile in baseline reuse packed; do
        flags=()
        if [ "$profile" != baseline ]; then flags+=(--reuse-local-buffers); fi
        if [ "$profile" = packed ]; then flags+=(--pack-dot-b); fi
        run_case --implementation triton_t1 "${flags[@]}" \
            --case gemm_64 --case gemm_128 --case gemm_256 --case gemm_rect_masked
    done
    ;;
R2)
    for depth in 16 32 64 128 256; do
        run_case --implementation triton_t2 --reuse-local-buffers --gemm-bk "$depth" \
            --case gemm_64 --case gemm_256 --case gemm_rect_masked
    done
    depth=$("$python" "$project/scripts/select_gemm_tile.py" R2)
    run_case --implementation triton_t1 --reuse-local-buffers --pack-dot-b --gemm-bk "$depth" \
        --case gemm_64 --case gemm_256
    "$python" "$project/benchmarks/run.py" --build "$TRITON_VORTEX_BUILD" \
        --scratch "$work/cases" --phase R2 --timeout 1200 --implementation triton_t2 \
        --reuse-local-buffers --gemm-bk "$depth" --case gemm_1024
    ;;
*) echo "Unknown round: $round"; exit 1 ;;
esac
