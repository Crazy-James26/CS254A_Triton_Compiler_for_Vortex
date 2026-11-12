# Known issues and resolved failures

## Open

- P0–P3 gates passed; P4 is in progress. SCF loops and WGMMA are execution-tested;
  DXA lowering is implemented with device verification pending.
- Vortex LLVM 20 and Triton LLVM 21 cannot share compiler C++ objects. P2's
  TTIR → generated C++ → LLVM 20 file boundary is now execution-tested.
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

## Corrected P1 measurement bug

The first attention driver summed cumulative MPM snapshots. Core::reset preserves
those counters; per-launch delta sampling is required. Historical records are
retained and superseded by explicit correction records. Use
benchmarks.records.load_records when analyzing results. The corrected driver and
two-launch contract passed in 644015. See IR-006 for recovered values/limits.

## P2 limitations and resolved failures

The compiler parses a version-pinned straight-line TTIR subset; unsupported
operators fail explicitly. Runtime accepts contiguous NumPy arrays and exact
aliases, but not partial-overlap views or standard Triton JIT launch syntax.
Signedness, unused literal helpers and integer lvalue casts were caught and
fixed without disabling warnings. All seven final device tests passed in 644140.

## SimX device reopening (P4)

Job 644970 passed seven device cases, then topology validation on the next
device open emitted a corrupted endpoint name with enormous padding. Cancelled;
raw log is losslessly archived with a size/hash manifest. Stale endpoint state
during repeated teardown/reopen is suspected, not proven. Regression cases now
use one device lifetime per worker process; the common runner already does so.
The Python driver explicitly refuses a second device lifetime in one process.
The pinned upstream simulator is unchanged. See P4_dxa.md for evidence.
