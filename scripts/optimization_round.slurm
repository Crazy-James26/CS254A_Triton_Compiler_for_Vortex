#!/bin/bash
#SBATCH --job-name=triton-vortex-next-round
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=normal
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=1G
#SBATCH --time=00:25:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/next-round-%A-%a.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
export PYTHONPATH="$project${PYTHONPATH:+:$PYTHONPATH}"
cd /scratch/jameszhang23/Triton_2_Vortex_Compiler
if [ "${1:-}" = checks ]; then
    shift
    if [ "$#" = 0 ]; then
        "$python" "$project/scripts/launch_args_checks.py"
    else
        "$python" "$project/scripts/optimization_checks.py" "$@"
    fi
    exit
fi
"$python" "$project/scripts/optimization_round.py" "$@"
