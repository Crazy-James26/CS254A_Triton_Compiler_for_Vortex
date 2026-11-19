# Current compiler scope

This is a Vortex backend prototype for a supported TTIR subset, validated under
one pinned hardware configuration. It is not an arbitrary-GPU backend or a
complete implementation of the Triton language.

Program lowering is structural: Lowerer consumes TTIR operations, types, shapes,
loads, masks and structured loops. It does not select hand-written kernels by
GEMM/attention function names. Copy, pointwise, grids, masked GEMM and attention
provide several uses of this machinery. Unsupported TTIR and pipeline forms
raise errors. Canonical TTIR is parsed from the pinned printer's text, lowered
to cooperative C++, then compiled by Vortex LLVM; this is not a full native
MLIR lowering pipeline.

Hardware constraints are concrete. VortexBackend.supports_target accepts rv32
and warp_size4. Lowerer computes block_threads as4*num_warps, enforces16384 local
bytes and currently requires four-warps for WGMMA with M%16=N%8=K%8=0 tile
shapes. WGMMA contexts use the pinned FP16/FP32 mapping and NRC8/16; DXA relies
on this source revision's descriptor/barrier ABI. The experimental build uses
one simulated core,16 resident warps, issue width4 and16KiB local memory. Those
hardware settings differ from the four-warps per compiled WGMMA CTA.

Some settings are supplied by build configuration, so a different core count
need not fundamentally require different kernel arithmetic. Portability is
nevertheless unverified: the driver currently reads core0 counters and the
experiment checks expect this single-core execution. Different warp widths,
local-memory capacities, ISA revisions or TCU/DXA interfaces require explicit
compiler/runtime work and cross-configuration functional/counter tests.

Describe current results as a compiler prototype for the fixed Vortex model,
with reusable lowering for the implemented program subset. The R6–R10 study
keeps that hardware model fixed to attribute cycle changes to compiler work.
It must not present those measurements as evidence of arbitrary-Vortex or
cross-vendor GPU portability.

## Configuration provenance

The project selected and locked the upstream WGMMA+DXA regression configuration
in P0. It is not the unmodified global default. At pinned revision942e381,
configure defaults to RV32; VX_config.toml defaults to four threads per warp,
four resident warps per core, issue width1 and disabled TCU/DXA/WGMMA extensions.
Its local-memory formula resolves to16KiB at four threads. The project retains
RV32, four threads and16KiB, but enables TCU/DXA/WGMMA and uses16 resident warps
with issue width4. Those overrides match the official
 tests/regression/sgemm_tcu_wg_dxa_mcast/Makefile. That Makefile explains the16
warps as capacity for four co-resident CTAs with four warps each. The implementation
plan also identifies this native-test configuration. The current variant
comparisons share this experimental hardware; their cycles are not measurements
of the global-default ordinary core.

## Baseline provenance

The coverage table's naive/T0 column is compiler-generated SIMT code from the
Triton kernels, with WGMMA and DXA lowering disabled. It is a compiler ablation,
not an independently hand-written or tuned SIMT baseline.

Native GEMM compiles the pinned upstream
tests/regression/sgemm_tcu_wg_dxa_mcast/kernel.cpp directly. The project supplies
the host driver, common inputs, output checks and launch-counter collection.
See baselines/vortex_native/gemm/Makefile and driver.cpp. The device kernel is
not a project rewrite of the official GEMM implementation.

Native attention in the current coverage table is native_unfused_tcu. Its
project-written host and device stages transpose K, execute QK GEMM, apply causal
softmax and execute PV GEMM. Both GEMMs include that same pinned upstream device
kernel through attention_tcu/gemm_stage.cpp. Softmax computes FP32 row statistics
and rounds normalized probabilities to FP16 for the PV tensor operation. The
implementation materializes scores/probabilities in global memory. It is not an
upstream fused-attention implementation or evidence of the best hand-tuned
attention performance. The older scalar native_unfused implementation is a
separate functional reference.

All these columns use the same experimental hardware configuration described
above, and their reported cycles come from actual timed SimX runs rather than
paper results. The native Makefiles explicitly select the same enhanced
TCU/WGMMA/DXA configuration. T0 executes on that hardware without generating
WGMMA or DXA operations. Attention speedups include fusion, scheduling and
floating-point evaluation-order differences; they do not isolate code-generation
quality against an equivalent fused hand-written implementation. Retained native
artifact hashes are in experiments/configs/native_artifacts.json, with per-run
provenance and full-output numerical checks in the experiment records.
