# P2 — Minimal compiler backend

Status: COMPLETE. Seven end-to-end tests passed in job 644085 (6.339s total).
P0 and P1 gates passed before this work.

The final provenance/archival rerun 644140 also passed all seven (6.491s).

## What was implemented?

An external Triton target (`vortex`, RV32, warp size 4), compiler-stage registration,
and a CPU-NumPy runtime adapter using the native Vortex v2 API through ctypes.
The compilation path is Triton Python → canonical TTIR → automatically emitted
cooperative SIMT C++ → Vortex LLVM 20 IR → RISC-V assembly → ELF/vxbin. There is
no CUDA/PTX execution or handwritten-kernel substitution in this path.

The initial lowerer handles a version-pinned, straight-line TTIR subset: range,
broadcast/expand/splat, scalar arithmetic, pointer arithmetic, masked load/store,
casts/select, and scalar/SIMT dot. Pure index expressions remain expressions;
loaded tensors and dot results use per-CTA local memory and uniform barriers.
It parses the pinned TTIR printer rather than linking incompatible MLIR C++
libraries. Unsupported operations fail explicitly. SCF loops/reductions and
WGMMA/DXA lowering are not implemented yet. No TTGIR is produced by this path.

Argument blobs use an explicit struct layout, uint64 pointer slots on RV32, and
compile-time offsetof/sizeof checks. One Triton program maps to one CTA; tensor
elements are striped across its 4×num_warps threads. The runtime handles module
loading, allocation/upload, argument packing, event waits, counter deltas and
readback. Exact aliasing is retained; partial-overlap views are unsupported.

## What was verified?

Job 644061 discovered the backend and emitted generated C++ from all six genuine
Triton test sources. Compilation stopped on signed/unsigned index comparisons;
subsequent jobs corrected typed expression handling and unused helper emission.
Job 644072 passed the six original device tests. The added integer-wrap test
exposed casts being applied to lvalue storage; typed storage now stays an lvalue.
Job 644085 then passed all seven tests.

## What are the results?

Initial attempts and failures are retained in experiments/runs/P2/, including
archived generated source, TTIR cache and tool logs. Successful tests preserve
TTIR, generated C++, LLVM IR, RISC-V assembly, ELF/vxbin and disassembly.

Passing device cases: 37-element copy with untouched tail, 73-element vector add,
in-place affine operation, all-false load/store mask, 3×2×2 CTA launch, 19×13 by
13×11 FP16/FP32 GEMM with masked M/N/K edges, and i32 wrap at INT_MIN/INT_MAX.
The existing Vortex kernel annotation/startup/link/symbol mechanism survived both
LLVM/assembly file boundaries, as confirmed by loading and executing named entries.

| Final case | Device cycles | Max absolute error |
| --- | ---: | ---: |
| copy and untouched tail | 1614 | 0 |
| vector add | 2795 | 0 |
| in-place affine | 1702 | 0 |
| all-false mask | 1441 | 0 |
| 3D grid copy | 7238 | 0 |
| masked small SIMT GEMM | 191444 | 8.20e-8 |
| integer wrap | 2099 | 0 (also checked exact array equality) |

Each final record includes source/compilation identity, Vortex/Triton commits,
hardware hash, input hashes, grid/constants, node/job and compilation time.

## What did we learn?

TTIR i32 comparison semantics must be represented explicitly. C++ loop counters
and Vortex block indices are unsigned, and letting that signedness leak through
deferred expressions changes comparison semantics, not just compiler warnings.
Fix operand representation and wrap arithmetic; do not suppress the diagnostic.

## What remains?

P2 gate is satisfied. This is an explicit compilation-and-launch API using CPU
NumPy buffers, not PyTorch/CUDA integration. The normal Triton JIT launcher syntax
and noncontiguous/partially overlapping buffers are not yet implemented. The
lowerer supports the tested straight-line subset and rejects unsupported ops.
SCF loops, WGMMA and DXA lowering are P3/P4 work; the current dot is ordinary
SIMT floating-point code. No full-sized GEMM claim is made here.
