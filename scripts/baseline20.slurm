#!/bin/bash
#SBATCH --job-name=triton-vortex-baseline20
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --hint=nomultithread
#SBATCH --mem=1G
#SBATCH --time=00:25:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/baseline20-%A-%a.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}"
# A measured useful MT build may be selected when submitting the array.
if [[ -n "${BASELINE20_MT_BUILD:-}" ]]; then
    export TRITON_VORTEX_BUILD="$BASELINE20_MT_BUILD"
    export LD_LIBRARY_PATH="$TRITON_VORTEX_BUILD/sw/runtime:$LD_LIBRARY_PATH"
fi
"$python" "$project/scripts/baseline20.py" --index "${SLURM_ARRAY_TASK_ID:?array index required}"
