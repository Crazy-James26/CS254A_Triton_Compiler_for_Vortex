#!/bin/bash
#SBATCH --job-name=triton-vortex-node-env
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P4/node-env-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env
mkdir -p "$work/tmp" "$work/vortex" "$work/build"
export TMPDIR="$work/tmp" CCACHE_DISABLE=1 MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}"
source "$project/scripts/host_env.sh"
python3 -m venv "$work/venv"
"$work/venv/bin/python" -m pip install --no-cache-dir 'triton==3.3.1' 'numpy==2.2.6' setuptools
site=$("$work/venv/bin/python" -c 'import site; print(site.getsitepackages()[0])')
ln -sfn "$project/backend/vortex/backend" "$site/triton/backends/vortex"
rsync -a --exclude=.git "$project/external/vortex/" "$work/vortex/"
make -C "$work/vortex/third_party"
cd "$work/build"
"$work/vortex/configure" --xlen=32 --tooldir=/home/jameszhang23/CS254/vortex-tools
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'
make -C sw/kernel "CONFIGS=$configs"
make -C sw/runtime/stub
env "CONFIGS=$configs" ./ci/blackbox.sh --driver=simx --app=sgemm_tcu_wg_dxa_mcast '--args=-m64 -n64 -k64'
sha256sum sw/VX_config.h sw/VX_types.h
echo 'Node environment and native tensor/DXA smoke passed'
