# Design decisions

## D001 — Isolated, pinned upstream sources

Vortex: 942e381aadd9660128470dc5c0d18ad27d7e0a4b (VERSION 3.0).
Triton: d654e0f2d91f07496454e0fcbec2a9b97df37d47 (tag v3.3.1).

The old CS254 Vortex tree has local sgemm edits. The project uses clean commits
and dependencies copied from Git objects, not a copy of its modified worktree.
Canonical sources live in home; the P0 job stages sources into its scratch tree
because some upstream dependency recipes write build products beside source.

## D002 — Keep the two LLVM implementations in separate processes

Triton 3.3.1 pins LLVM a66376b0dc3b2ea8a84fda26faca287980986f78;
that revision's `cmake/Modules/LLVMVersion.cmake` identifies LLVM 21.0.0git.
The installed Vortex Clang reports 20.1.8, Vortex LLVM commit
a81a5957f4060a2474ac372ff9eb98a64491aa0f. The Vortex setup document's
87f0227c is therefore not the actual installed compiler commit.

Do not link C++ objects built against these two LLVM versions into one compiler.
Use Triton's own frontend/MLIR environment for TTIR and pass an explicit file
representation to the Vortex LLVM 20 toolchain after custom lowering. The exact
lowering implementation belongs to P2; P0 must validate the tool boundary and
kernel ABI without claiming an implemented backend. Python wheel 3.3.1 provides
the frontend initially; source rebuild support remains a separate reproducibility
task if C++ passes are needed. Do not reinterpret the CUDA compiler path as a
Vortex compiler.

Evidence: Triton `cmake/llvm-hash.txt`; pinned upstream
[LLVMVersion.cmake](https://github.com/llvm/llvm-project/blob/a66376b0dc3b2ea8a84fda26faca287980986f78/cmake/Modules/LLVMVersion.cmake);
P0 versions.log. File-boundary compatibility still requires execution tests.

## D003 — Source definitions override stale architecture prose

The pinned DXA design document discusses RowMajor and KMajor and says some
fields are unwired. `sw/runtime/include/dxa.h`, `sw/common/dxa_meta.h`, the
native multicast test and simulator also support dense BlockMajor (3) and
sparse Flat (2). The dense native WGMMA test explicitly selects BlockMajor and
sets tile geometry; treating B as merely column-major would be wrong.

Use the pinned host/kernel/simulator implementation together when defining
lowering semantics. Verify actual data layout with native tests before writing
tensor lowering. Record this inconsistency rather than modifying upstream RTL.
