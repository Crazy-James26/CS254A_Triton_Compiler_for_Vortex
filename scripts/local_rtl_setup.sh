#!/bin/bash
# Build the Verilator RTL runtime for scripts/local_rtl_check.py in
# build/local/build_rtl, with the same tensor/DXA configuration as timed SimX.
# Run scripts/local_setup.sh first: this reuses its Vortex build copy.
set -euo pipefail
project=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
tools=${TRITON_VORTEX_TOOLS:-$HOME/tools/vortex}
work=$project/build/local
test -d "$work/vortex" || { echo 'run scripts/local_setup.sh first'; exit 1; }
test -x "$tools/verilator/bin/verilator" || { echo "Verilator not found under $tools"; exit 1; }
export TMPDIR=$work/tmp MAKEFLAGS=-j${JOBS:-3} CMAKE_POLICY_VERSION_MINIMUM=3.5

# The pinned RTL has width, latch and loop warnings that Verilator treats as
# fatal by default. They stay visible in the log; the wrapper only keeps them
# from stopping the build (the cluster attempt used the same policy).
mkdir -p "$work/verilator/bin" "$work/build_rtl"
cat > "$work/verilator/bin/verilator" <<WRAPPER
#!/bin/bash
exec "$tools/verilator/bin/verilator" -Wno-fatal "\$@" -MAKEFLAGS OBJCACHE=
WRAPPER
chmod +x "$work/verilator/bin/verilator"
# Host-only, as in local_setup.sh: newer GCC warnings must not fail the simulator build.
for file in sim/rtlsim/Makefile sw/runtime/rtlsim/Makefile; do
  sed -i 's/ -Wfatal-errors -Werror//' "$work/vortex/$file"
done

cd "$work/build_rtl"
"$work/vortex/configure" --xlen=32 --tooldir="$tools"
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'
make -C sw/kernel "CONFIGS=$configs"
make -C sw/runtime/stub
# The pinned Makefile omits the unconditional TLB package from its package list.
rtl=$work/vortex/hw/rtl
packages="$rtl/VX_gpu_pkg.sv $rtl/fpu/VX_fpu_pkg.sv $rtl/vm/VX_tlb_pkg.sv $rtl/tcu/VX_tcu_pkg.sv $rtl/dxa/VX_dxa_pkg.sv $rtl/VX_trace_pkg.sv"
make -C sw/runtime/rtlsim "CONFIGS=$configs" THREADS=3 PERF=1 "RTL_PKGS=$packages" "VERILATOR_PATH=$work/verilator"
test -f sw/runtime/libvortex-rtlsim.so
echo 'RTL runtime ready: $python scripts/local_rtl_check.py'
