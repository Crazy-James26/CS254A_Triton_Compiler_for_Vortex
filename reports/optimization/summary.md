# Triton for Vortex: optimization rounds R1–R5

**Status: R1–R4 complete; R5 large-case evaluation is in progress.**
The current [measurement table](results.md) is provisional until all forty
selected measurements complete. A timeout, cancellation or scheduler preemption
does not count as numerical verification. See [round goals](../../doc/optimization_goals.md).

## Scope and method

The study optimizes T1 ordinary-load WGMMA, T2 serial DXA+WGMMA, and T3 staged
DXA+WGMMA. The required GEMM sizes are 64, 128, 256, 512 and 1024. 2048 is retired
from new default sweeps, with historical results preserved. Attention uses B=1,
H=8, causal masking, S=64/128/256/512/1024 and D=64/128. All forty selected
GEMM/attention measurements must finish numerical checking and timed simulation.

The device remains one modeled core, 16 warps, four threads/warp and 16 KiB local
memory. Reported cycles are from timed SimX per-launch counter differences.
They are not RTL or board measurements. Host duration and compilation time are
recorded independently. Inputs are FP16 and accumulators FP32. Float64 CPU
references use already-quantized inputs; every output is checked at the original
mixed tolerance. No CPU implementation replaces device execution.

## Changes and measurements

| Round | Main change | Measured result |
| --- | --- | --- |
| [R1](R1.md) | Reuse carried local storage and pack ordinary B loads directly into WGMMA layout. | T1 cycles decrease 21.8–22.4% on 64/128/256³; masked and old-carry cases pass. |
| [R2](R2.md) | Jointly tune DXA depth and local reuse. | BK64 selected on 256³; T2 1024³ passes at 232457396 cycles. |
| [R3](R3.md) | Lower proven TTIR loops into double-buffered prologue, steady state and drain. | Seven synchronization checks and nine GEMMs pass; initial T3 is slower than matched T2. |
| [R4](R4.md) | Remove selected readonly block-major barriers; use K-major attention operand views. | T3 256³ improves 5.2%; T2 S128D128 improves from 50.45M to 21.78M cycles. |
| [R5](R5.md) | Test NRC16 and close large-case coverage with frozen configurations. | Width tests, related regressions and all attention cases pass; T1 GEMM1024 is still running. |

T3 is an actual compiler transformation. Each affine DMA operand has two reserved
banks; a transaction barrier protects current reads and a reader fence protects
later overwrite. The final iteration does not prefetch. Empty/negative bounds,
odd/even iterations, partial tiles and shortened loops are checked. Staged loops
with nested loops or global writes are rejected by the current implementation.

R5 chooses settings on S128 only, before looking at larger results. The frozen
[selection manifest](R5_selection.json) contains exact commands and selected run
IDs. NRC16 reduces T2 S128 cycles by about 2–3% at matched tile layouts and tensor
work. T3 D64 retains NRC8 because it is slightly faster. T3 D128 uses BO64 to fit
both DMA banks, repeating QK/softmax and increasing tensor work by 1.5× versus a
full output tile. This is a resource cost, not an equal-work pipeline comparison.

## Confirmed 1024 GEMM results

| Implementation | SimX cycles | Numerical result |
| --- | ---: | --- |
| Native WGMMA+DXA | 354166373 | PASS |
| T1, BK64/local reuse/packed B | pending | not yet verified |
| T2, BK64/local reuse | 232457396 | PASS |
| T3, BK64/local reuse/readonly barrier tuning | 253874273 | PASS |

T2 is 1.52× faster than the current native baseline at this size; T3 is 1.40×.
T3 still takes 9.2% more cycles than tuned T2. The T1 1024 control retains the
conservative synchronization setting, whereas smaller tuned T1 results include
readonly barrier elision. Per-row settings are retained in [CSV](results.csv).
These are verified research configurations, not a claim of one universal tile.

## Failures and repairs

K-major barrier elision initially caused two SimX TCU buffer misses. The pinned
refill behavior does not distinguish complete live descriptors in its K-major
cache key. Keeping the per-microtile warp synchronization fixes the tested cases;
all ten attention layout checks pass. The simulator itself was not patched.

A later observer regression found that reusing a transposed view could free its
source before another consumer read it. Ownership now transfers only through a
single-use source; otherwise the existing copy path remains. The counterexample
fails before the fix and passes after it. Single-use T2/T3 attention generates
byte-identical C++ and ELF before/after this guard; see
[equivalence evidence](view_guard_equivalence.json). Relevant compiler, ordinary
NRC16, old-carry and copy-option regressions also pass.

Large probes originally used ninety-second budgets. Complete T2/T3 GEMM1024
simulations require roughly eighteen minutes of host time. Attention S1024D64
T2 completes in about twenty-six minutes. Compiler API time is seconds or less;
host simulation dominates. Three attention jobs and two T1 attempts were later
preempted by Slurm; those records retain null cycles and compiled evidence.

The runtime's ten-second message, "nothing is executing", is not a reliable
hang diagnosis here. In the pinned `sw/runtime/common/device.cpp`,
`cp_poll_seqnum_` prints it whenever a command has not retired after ten seconds,
without requiring an idle CP status. The same message precedes successful long
measurements, including the 99.6-second T1 256³ control. With the CP timeout
unset it only warns; the benchmark parent separately enforces the run deadline.

The normal queue's per-user memory cap is 320 GiB, occupied by two
160 GiB allocations during the recovery attempts. Own blocked requests were cancelled; large retries use low
QOS on c00/c04; c02 was calibrated and retained as a fallback environment. The longest cases have independent copies on both nodes, with
redundant work stopped after a checked result. Each simulation requests one host
CPU; c04 allocates two logical threads for one physical core. Increasing CPU
allocation does not parallelize one SimX process. Independent tests run in parallel.

## Evidence and reproducibility

[Reproduction instructions](reproduction.md) describe launch flags, deadlines,
references, fresh-device trials and report regeneration. Generated C++, LLVM IR,
assembly, ELF/vxbin, metadata, input hashes, counters, error metrics and scheduler
logs remain in home. Checksum-verified archives precede scratch cleanup; active
jobs and reusable runtimes are skipped. The original proposal and plan remain
byte-identical, and the original P0–P6 raw snapshot matches its delivered SHA256.

The compiler still lowers a version-pinned TTIR subset through C++ and the Vortex
LLVM toolchain. Standard PyTorch/kernel[grid] integration and general TritonGPU
conversion remain outside this prototype. RTL construction has not reached
kernel execution, and no FPGA board result is claimed. Native attention is an
unfused reference with different fusion/rounding choices; its missing large
results are not inferred from these optimized Triton measurements.
