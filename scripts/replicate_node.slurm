#!/bin/bash
#SBATCH --job-name=triton-vortex-node-copy
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:20:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/node-copy-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env
source "$project/scripts/host_env.sh"
mkdir -p "$work"
# c03 is covered by this project's active P6 allocations. Copy only its
# immutable reusable environment, never live per-experiment scratch.
rsync -a --exclude=build_functional --exclude='tmp*' --exclude=__pycache__ \
    c03:/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/ "$work/"
export LD_LIBRARY_PATH="$work/build/sw/runtime:$LD_LIBRARY_PATH" VORTEX_DRIVER=simx
cd "$work/build/tests/regression/sgemm_tcu_wg_dxa_mcast"
./sgemm_tcu_wg_dxa_mcast -m64 -n64 -k64
sha256sum "$work/build/sw/runtime/libsimx.so" "$work/build/sw/VX_config.h" "$work/build/sw/VX_types.h"
command -v verilator || true
command -v vcs || true
command -v iverilog || true
echo 'Replicated node native tensor/DXA smoke passed'
