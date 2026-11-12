#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-rtl
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=12G
#SBATCH --time=00:40:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/rtl-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
base=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
mkdir -p "$work/tmp" "$base/build_rtl"
export TMPDIR="$work/tmp" MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}"
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache"
export TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000
/home/jameszhang23/CS254/vortex-tools/verilator/bin/verilator --version
cd "$base/build_rtl"
"$base/vortex/configure" --xlen=32 --tooldir=/home/jameszhang23/CS254/vortex-tools
make -C sw/runtime/stub
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'
rtl="$base/vortex/hw/rtl"
packages="$rtl/VX_gpu_pkg.sv $rtl/fpu/VX_fpu_pkg.sv $rtl/vm/VX_tlb_pkg.sv $rtl/tcu/VX_tcu_pkg.sv $rtl/dxa/VX_dxa_pkg.sv $rtl/VX_trace_pkg.sv"
mkdir -p "$work/verilator/bin"
ln -s "$project/scripts/verilator_with_warnings" "$work/verilator/bin/verilator"
make -C sw/runtime/rtlsim "CONFIGS=$configs" "THREADS=$SLURM_CPUS_PER_TASK" PERF=1 \
    "RTL_PKGS=$packages" "VERILATOR_PATH=$work/verilator"
export LD_LIBRARY_PATH="$base/build_rtl/sw/runtime:$LD_LIBRARY_PATH"
cd "$work"
"$python" "$project/scripts/rtl_crosscheck.py"
