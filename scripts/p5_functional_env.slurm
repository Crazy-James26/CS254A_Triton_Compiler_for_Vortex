#!/bin/bash
#SBATCH --job-name=triton-vortex-functional
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P5/functional-env-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env
mkdir -p "$work/build_functional" "$work/tmp-functional"
export TMPDIR="$work/tmp-functional" CCACHE_DISABLE=1 MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}"
cd "$work/build_functional"
"$work/vortex/configure" --xlen=32 --tooldir=/home/jameszhang23/CS254/vortex-tools
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4 -DSIMX_FUNCTIONAL'
make -C sw/kernel "CONFIGS=$configs"
make -C sw/runtime/stub "CONFIGS=$configs"
env "CONFIGS=$configs" ./ci/blackbox.sh --driver=simx --app=sgemm_tcu_wg_dxa_mcast '--args=-m64 -n64 -k64'
echo 'Functional native tensor/DXA smoke passed; its steps are not timed cycles'
