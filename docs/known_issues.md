# Known issues and resolved failures

## Open

- P0–P6 gates passed, with recorded limits. T2
  verifies GEMM through 512 and causal attention through S=256 at D=64/128;
  larger timed probes remain numerically unverified.
- Vortex LLVM 20 and Triton LLVM 21 cannot share compiler C++ objects. P2's
  TTIR → generated C++ → LLVM 20 file boundary is now execution-tested.
- Pinned DXA documentation omits BlockMajor/Flat support present in source;
  verify layouts against host/device/simulator code and actual native runs.
- Direct SSH requires a valid Slurm allocation. Use independent jobs for this
  project and preserve the user's unrelated workloads.

## Found and resolved in local verification (2026-12-06)

- Global stores had no barrier. A store followed by a load, dot or store with a
  different element-to-thread mapping could observe or lose another warp's
  write. Fixed in backend/vortex/lowering.py; tests/compiler/test_store_sync.py
  fails on the delivered compiler (8 of 9 cases) and passes now. The final
  benchmark kernels were not affected: their generated C++ is unchanged.
- The numerical tolerance 0.003 was 8–16% of a typical attention output. It is
  now 0.001, with measured worst errors of 8.2e-5 (compiler) and 4.1e-4 (native).
- RTL cross-check: the "RTL never reached kernel execution" entries below
  describe the cluster attempts. A local Verilator 5.050 build runs four
  generated binaries; all match the CPU reference (experiments/local/rtl/).
- TCU/DXA utilization was null. It is now derived from MPM counters; the
  definitions are in reports/local_verification/README.md section 7.
- Speedup claims against native baselines compared unequal configurations. See
  reports/course_report.md for equal-depth GEMM and matched-math attention.

## Still open after local verification

- Attention tiles are bounded by the 16,384-byte local store: at D=128 only
  BN=8 fits for T2, and T3 needs its first-load-only pipelining flag to fit.
- T3 (two-stage pipeline) is slower than T2 on GEMM at equal tile (about 29%).
- The compiler does not use DXA multicast; the hand-written GEMM does.
- No FPGA run, no torch.compile path, one core only.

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

P2 began with a version-pinned straight-line subset; P3/P5 added loops, tensor
dots, reductions and exp. Unsupported operators fail explicitly. Runtime accepts contiguous NumPy arrays and exact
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

## Evaluation limits (P6)

Performance is simulated; no FPGA board run has been performed. T3 double
buffering is unimplemented. The explicit compilation API accepts contiguous
NumPy buffers, with one device lifetime per process. Unsupported TTIR fails
explicitly. Full-output attention uses 9024/16192 local bytes at D=64/128.
Fast exp is an explicit option; the sampled 1-ULP result is not a global proof.
Timed-out shapes are unverified. TCU/DXA utilization and occupancy are not
measured counters.

645755/645756/645757 were preempted and retained as PREEMPTED records. Normal
queue retries could not start under the user's existing memory quota; only our
pending jobs were cancelled and low-QOS work moved to available nodes. No other
project's allocation was changed.

RTL attempts exposed an omitted unconditional TLB package and existing width,
latch, multiple-driver and combinational-loop warnings. Build input is overridden;
warnings remain visible under -Wno-fatal for exploratory numerical validation.
This is not lint closure. Installed Verilator also defaults to unavailable
ccache; nested make receives OBJCACHE= and system GCC 11. A checked zero-extension
repair removes the generated LSU mux padding read (4100 independent selections),
but generated FPU DPI C++ has further array-bounds errors. RTL never reached
kernel execution. Bounds checks remain enabled; there is no RTL numerical pass.
