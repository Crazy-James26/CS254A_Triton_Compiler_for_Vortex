# Verilated -*- Makefile -*-
# DESCRIPTION: Verilator output: Makefile for building Verilated archive or executable
#
# Execute this makefile from the object directory:
#    make -f Vrtlsim_shim.mk

default: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/sw/runtime/rtlsim/../librtlsim.so

### Constants...
# Perl executable (from $PERL, defaults to 'perl' if not set)
PERL = perl
# Python3 executable (from $PYTHON3, defaults to 'python3' if not set)
PYTHON3 = python3
# Path to Verilator kit (from $VERILATOR_ROOT)
VERILATOR_ROOT = /home/jameszhang23/CS254/vortex-tools/verilator/share/verilator
# SystemC include directory with systemc.h (from $SYSTEMC_INCLUDE)
SYSTEMC_INCLUDE ?= 
# SystemC library directory with libsystemc.a (from $SYSTEMC_LIBDIR)
SYSTEMC_LIBDIR ?= 

### Switches...
# C++ code coverage  0/1 (from --prof-c)
VM_PROFC = 0
# SystemC output mode?  0/1 (from --sc)
VM_SC = 0
# Legacy or SystemC output mode?  0/1 (from --sc)
VM_SP_OR_SC = $(VM_SC)
# Deprecated
VM_PCLI = 1
# Deprecated: SystemC architecture to find link library path (from $SYSTEMC_ARCH)
VM_SC_TARGET_ARCH = linux

### Vars...
# Design prefix (from --prefix)
VM_PREFIX = Vrtlsim_shim
# Module prefix (from --prefix)
VM_MODPREFIX = Vrtlsim_shim
# User CFLAGS (from -CFLAGS on Verilator command line)
VM_USER_CFLAGS = \
	-std=c++17 -Wall -Wextra -Wfatal-errors -Werror -fPIC -fno-tree-loop-distribute-patterns -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/sw -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/hw -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/common -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/softfloat/source/include -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator/ext/spdlog/include -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator/ext/yaml-cpp/include -I/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator/src -DVX_CFG_XLEN=32 -DVX_CFG_XLEN_32 -DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4 -DSIMULATION -DSV_DPI -DNDEBUG -DPERF_ENABLE \

# User LDLIBS (from -LDFLAGS on Verilator command line)
VM_USER_LDLIBS = \
	-shared /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/softfloat/build/Linux-x86_64-GCC/softfloat.a -Wl,-rpath,/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator  -L/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator -lramulator -Wl,-rpath,/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator_ext -L/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party/ramulator_ext -Wl,--push-state,--no-as-needed -lramulator-vortex -Wl,--pop-state \

# User .cpp files (from .cpp's on Verilator command line)
VM_USER_CLASSES = \
	dpi_float \
	dpi_util \
	cout_drainer \
	dram_sim \
	elf_loader \
	host_monitor \
	mem \
	processor \
	rvfloats \
	softfloat_ext \
	util \

# User .cpp directories (from .cpp's on Verilator command line)
VM_USER_DIR = \
	/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/dpi \
	/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common \
	/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/rtlsim \
	/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/common \


### Default rules...
# Include list of all generated classes
include Vrtlsim_shim_classes.mk
# Include global rules
include $(VERILATOR_ROOT)/include/verilated.mk

### Executable rules... (from --exe)
VPATH += $(VM_USER_DIR)

dpi_float.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/dpi/dpi_float.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
dpi_util.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/dpi/dpi_util.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
cout_drainer.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common/cout_drainer.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
dram_sim.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common/dram_sim.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
elf_loader.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common/elf_loader.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
host_monitor.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common/host_monitor.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
mem.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/common/mem.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
processor.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sim/rtlsim/processor.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
rvfloats.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/common/rvfloats.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
softfloat_ext.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/common/softfloat_ext.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<
util.o: /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/common/util.cpp 
	$(OBJCACHE) $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(OPT_FAST)  -c -o $@ $<

### Link rules... (from --exe)
/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/sw/runtime/rtlsim/../librtlsim.so: $(VK_USER_OBJS) $(VK_GLOBAL_OBJS) $(VM_PREFIX)__ALL.a $(VM_HIER_LIBS)
	$(LINK) $(LDFLAGS) $^ $(LOADLIBES) $(LDLIBS) $(LIBS) $(SC_LIBS) -o $@


# Verilated -*- Makefile -*-
