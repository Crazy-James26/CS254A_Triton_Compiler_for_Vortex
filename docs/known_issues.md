# Known issues and resolved failures

## Open

- P0 native and frontend verification passed; P1 is in progress. The compiler
  backend remains unimplemented.
- Vortex LLVM 20 and Triton LLVM 21 cannot share compiler C++ objects. P2 must
  implement and test the planned file boundary.
- Pinned DXA documentation omits BlockMajor/Flat support present in source;
  verify layouts against host/device/simulator code and actual native runs.
- Direct SSH requires a valid Slurm allocation. Use independent jobs for this
  project and preserve the user's unrelated workloads.

## Build and probe failures retained

| Job | Failure | Diagnosis / action | State |
| --- | --- | --- | --- |
| 643899 | cocogfx missing boost/serialization/vector.hpp | Compute nodes lack login-node headers; use shared Boost 1.82.0/libpng 1.6.39 through explicit paths. Retry 643923 passed dependency stage. | RESOLVED |
| 643911 | ASTSource IndexError at function construction | Signature needs a constexpr slot as well as the constants mapping. Corrected BLOCK signature; 643917 produced real TTIR. | RESOLVED |
| 643923 | GCC 12 -Werror=address in SimObject::has_own_tick | Inherited-member pointer comparison triggers host compiler diagnostic. System GCC 11.4 compiled the unmodified simulator; native tests and repetitions passed in 643930/643934. | RESOLVED |

All job output and native command manifests are retained under experiments/runs/P0.
P0 phase results are not performance baselines for the later matched-precision
GEMM comparisons (ordinary sgemm uses FP32, tensor smoke uses FP16/FP32).
