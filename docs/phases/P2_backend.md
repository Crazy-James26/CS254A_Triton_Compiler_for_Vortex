# P2 — Minimal compiler backend

Status: IN_PROGRESS. P0 and P1 gates passed before this work.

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
there has been no successful compiler-generated device execution yet.

## What are the results?

Initial compile attempts: FAIL (-Werror=sign-compare). Raw per-case errors are in
experiments/runs/P2/, generated sources/tool logs in the job's scratch directory
until archived by the recovery job. No P2 gate or performance claim is made.

## What did we learn?

TTIR i32 comparison semantics must be represented explicitly. C++ loop counters
and Vortex block indices are unsigned, and letting that signedness leak through
deferred expressions changes comparison semantics, not just compiler warnings.
Fix operand representation and wrap arithmetic; do not suppress the diagnostic.

## What remains?

Correct typed integer lowering, verify kernel annotations survive the LLVM/asm
file boundary, run copy/vector-add/elementwise/mask/grid and small GEMM, preserve
all IR/assembly/binary stages, and document numerical/unsupported boundaries.
