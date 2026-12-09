#!/bin/bash
# Build one variant of scripts/scaling_causes/kernel.cpp against the local timed SimX build.
# usage: build_native.sh <name> <TILE_KD> <A_REG> <mode: mcast|sync|nomc> <PROFILE: 0|1>
# The baseline driver and session.h are copied and patched, never edited in place:
#   nomc    : no multicast descriptor, clusters of one CTA
#   PROFILE : the C buffer gets 8 extra words per CTA, which are downloaded with C
#   always  : the measurement line reports more Vortex counters
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); project=$(cd "$here/../.." && pwd)
name=$1; kd=$2; areg=$3; mode=$4; profile=$5
stage=$project/build/local/scaling_causes/native/baselines/vortex_native
evidence=$project/experiments/local/scaling_causes
mkdir -p "$stage/gemm_diag" "$evidence/logs"
cp "$here/kernel.cpp" "$stage/gemm_diag/kernel.cpp"
python3 - "$project/baselines/vortex_native" "$stage" <<'PATCH'
import sys
source, stage = sys.argv[1:]
text = open(source+'/driver.cpp').read()
multicast = "    check(vortex::dxa::set_multicast(session.device, 1, launch.lmem_size));\n"
cluster = "    launch.cluster_dim[0] = 1; launch.cluster_dim[1] = arg.mc_group_size;\n"
size = "    output_count = size_t(arg.M) * arg.N;\n"
assert text.count(multicast) == 1 and text.count(cluster) == 1 and text.count(size) == 1
text = text.replace(multicast, "#ifndef NO_MCAST\n"+multicast+"#endif\n")
text = text.replace(cluster, "#ifdef NO_MCAST\n    launch.cluster_dim[0] = 1; launch.cluster_dim[1] = 1;\n#else\n"+cluster+"#endif\n")
text = text.replace(size, size+"#ifdef PROFILE\n    output_count += size_t(arg.M / cta_m) * (arg.N / cfg::xtileN) * 8;\n#endif\n")
open(stage+'/driver.cpp', 'w').write(text)
text = open(source+'/session.h').read()
last = '{"tcu_tbuf_stall_cycles", 11, 0xB03, 0}};'
more = ''.join(f'\n    {{"{name}", 1, 0x{address:X}, 0}},' for name, address in [
    ('issued_thread_cycles', 0xB07), ('stall_fetch', 0xB08), ('stall_ibuf', 0xB09), ('stall_scrb', 0xB0A),
    ('stall_opds', 0xB0B), ('stall_alu', 0xB0C), ('stall_fpu', 0xB0D), ('stall_lsu', 0xB0E), ('stall_sfu', 0xB0F),
    ('branches', 0xB11), ('instr_alu', 0xB13), ('instr_fpu', 0xB14), ('instr_sfu', 0xB16),
    ('loads', 0xB1C), ('load_latency', 0xB1D), ('stores', 0xB1E)])
assert text.count(last) == 1
open(stage+'/session.h', 'w').write(text.replace(last, '{"tcu_tbuf_stall_cycles", 11, 0xB03, 0},'+more[:-1]+'};'))
PATCH
flags="-DTILE_KD=$kd -DA_REG=$areg"
[ "$mode" = nomc ] && flags="$flags -DNO_MCAST=1"
[ "$mode" = sync ] && flags="$flags -DSYNC_ONLY=1"
[ "$profile" = 1 ] && flags="$flags -DPROFILE=1"
directory=$project/build/local/build/tests/regression/project_scaling_causes_$name
mkdir -p "$directory"
cat > "$directory/Makefile" <<MK
ROOT_DIR := \$(realpath ../../..)
include \$(ROOT_DIR)/config.mk
PROJECT_HOME := $project/build/local/scaling_causes/native
PROJECT := native_scaling_causes_$name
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
