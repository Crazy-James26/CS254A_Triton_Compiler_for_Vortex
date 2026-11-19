#!/bin/bash
#SBATCH --job-name=triton-vortex-opt-regress
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=1G
#SBATCH --time=00:15:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/opt-regress-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}" TRITON_OPT_PHASE=R5
export TRITON_VORTEX_EVENT_TIMEOUT_NS=300000000000
mkdir -p "$TMPDIR" "$TRITON_VORTEX_WORK"
cd "$work"
if [ "${1:-all}" = delivery ]; then
    "$python" "$project/scripts/verify_delivery.py"
    exit
fi
if [ "${1:-all}" = view ]; then
    # Keep the two launches isolated because device reopening is unsupported.
    "$python" "$project/tests/compiler/test_view_lifetime.py" ViewLifetime.test_source_observed_after_dot -v
    "$python" "$project/tests/compiler/test_view_lifetime.py" ViewLifetime.test_pack_option_on_copy -v
    exit
fi
"$python" -m unittest discover -s "$project/tests/baselines" -v
"$python" "$project/scripts/compiler_regressions.py" P4
"$python" "$project/tests/compiler/test_local_reuse.py" -v
"$python" "$project/tests/compiler/test_wide.py" -v
"$python" "$project/tests/compiler/test_view_lifetime.py" ViewLifetime.test_source_observed_after_dot -v
"$python" "$project/tests/compiler/test_view_lifetime.py" ViewLifetime.test_pack_option_on_copy -v
