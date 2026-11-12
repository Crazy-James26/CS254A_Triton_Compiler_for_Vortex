#!/bin/bash
#SBATCH --job-name=triton-vortex-p0
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P0/slurm-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
case "$(hostname -s)" in c0[0-5]) ;; *) echo 'Compute node required'; exit 1;; esac
work=${P0_WORK:-/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-${SLURM_JOB_ID}}
mkdir -p "$work"
export TMPDIR="$work/tmp"
export CCACHE_DIR="$work/ccache"
export CCACHE_DISABLE=1
export MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}"
source "$project/scripts/host_env.sh"
mkdir -p "$TMPDIR"
python3 "$project/scripts/p0_run.py" --work "$work"
