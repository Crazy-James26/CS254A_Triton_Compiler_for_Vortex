#!/bin/bash
# Build one variant of scripts/gemm_causes/kernel.cpp against the local timed SimX build.
# usage: build_native.sh <name> <TILE_KD> <A_REG> <NO_MCAST>
# The baseline driver is copied and patched (never edited in place) so that
# NO_MCAST builds skip the multicast descriptor and launch single-CTA clusters.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); project=$(cd "$here/../.." && pwd)
name=$1; kd=$2; areg=$3; nomc=$4
stage=$project/build/local/gemm_causes/native/baselines/vortex_native
evidence=$project/experiments/local/gemm_causes
mkdir -p "$stage/gemm_diag" "$evidence/logs"
cp "$project/baselines/vortex_native/session.h" "$stage/"
cp "$here/kernel.cpp" "$stage/gemm_diag/kernel.cpp"
python3 - "$project/baselines/vortex_native/driver.cpp" "$stage/driver.cpp" <<'PATCH'
import sys
text = open(sys.argv[1]).read()
multicast = "    check(vortex::dxa::set_multicast(session.device, 1, launch.lmem_size));\n"
cluster = "    launch.cluster_dim[0] = 1; launch.cluster_dim[1] = arg.mc_group_size;\n"
assert text.count(multicast) == 1 and text.count(cluster) == 1
text = text.replace(multicast, "#ifndef NO_MCAST\n"+multicast+"#endif\n")
text = text.replace(cluster, "#ifdef NO_MCAST\n    launch.cluster_dim[0] = 1; launch.cluster_dim[1] = 1;\n#else\n"+cluster+"#endif\n")
open(sys.argv[2], 'w').write(text)
PATCH
flags="-DTILE_KD=$kd -DA_REG=$areg"; [ "$nomc" = 1 ] && flags="$flags -DNO_MCAST=1"
directory=$project/build/local/build/tests/regression/project_gemm_causes_$name
mkdir -p "$directory"
cat > "$directory/Makefile" <<MK
ROOT_DIR := \$(realpath ../../..)
include \$(ROOT_DIR)/config.mk
PROJECT_HOME := $project/build/local/gemm_causes/native
PROJECT := native_gemm_causes_$name
CONFIGS += -DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4
SRCS := \$(PROJECT_HOME)/baselines/vortex_native/driver.cpp
VX_SRCS := \$(PROJECT_HOME)/baselines/vortex_native/gemm_diag/kernel.cpp
CXXFLAGS += -DWORKLOAD_GEMM $flags -I\$(VORTEX_HOME)/tests/regression/sgemm_tcu_wg_dxa_mcast
VX_CFLAGS += $flags -I\$(VORTEX_HOME)/tests/regression/sgemm_tcu_wg_dxa_mcast
KERNEL_LIB := vortex2
HDRS := \$(PROJECT_HOME)/baselines/vortex_native/session.h
include ../common.mk
MK
source "$project/scripts/local_env.sh"
make -B -C "$directory" > "$evidence/logs/build_$name.log" 2>&1 || { echo "build failed: $name"; tail -20 "$evidence/logs/build_$name.log"; exit 1; }
echo "built $name ($flags)"
