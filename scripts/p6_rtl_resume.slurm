#!/bin/bash
#SBATCH --job-name=triton-vortex-p6-rtl-pad
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=12G
#SBATCH --time=00:25:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P6/rtl-pad-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
base=/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache" TMPDIR="$work/tmp"
export TRITON_VORTEX_EVENT_TIMEOUT_NS=600000000000
mkdir -p "$TRITON_VORTEX_WORK" "$TMPDIR"
cd "$work"
"$python" "$project/scripts/pad_verilator_temporary.py"
generated="$base/build_rtl/sw/runtime/librtlsim.so.obj_dir"
make -C "$generated" -f Vrtlsim_shim.mk -j "$SLURM_CPUS_PER_TASK" \
    OPT_FAST=-O2 OPT_GLOBAL=-O2 CXX=/usr/bin/g++ OBJCACHE=
# Link the public runtime plugin against the completed, already-generated model.
source_dir="$base/vortex"
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'
"$CXX" -std=c++17 -Wall -Wextra -Wpedantic -Werror -fPIC -O2 -DNDEBUG -DVX_CFG_XLEN=32 \
    $configs -I"$source_dir/sw/runtime/include" -I"$base/build_rtl/sw/runtime/common" \
    -I"$base/build_rtl/sw" -I"$base/build_rtl/hw" -I"$source_dir/sim/rtlsim" \
    -I"$source_dir/sim/common" -I"$source_dir/sw/common" -I"$source_dir/sw/runtime/common" \
    "$source_dir/sw/runtime/rtlsim/vortex.cpp" "$source_dir/sw/runtime/common/utils.cpp" \
    "$source_dir/sim/common/cmd_processor.cpp" -shared -pthread \
    -Wl,-rpath,'$ORIGIN' -L"$base/build_rtl/sw/runtime" -lrtlsim \
    -o "$base/build_rtl/sw/runtime/libvortex-rtlsim.so"
export LD_LIBRARY_PATH="$base/build_rtl/sw/runtime:$LD_LIBRARY_PATH"
"$python" "$project/scripts/rtl_crosscheck.py"
