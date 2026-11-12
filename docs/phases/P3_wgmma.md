# P3 — WGMMA lowering and GEMM

Status: COMPLETE. P2 gate passed before implementation began.

## What was implemented?

Lower scf.for with loop-carried tensors/scalars and parallel yield semantics.
GEMM now tiles arbitrary K through a real Triton loop; masks cover tail M/N/K.
Ordinary SIMT dot remains T0, while enable_wgmma maps FP16/FP32 dot to the native
tensor intrinsic with no scalar fallback. Unsupported tile/type/warp combinations
are explicit errors.

Mapping for the pinned NT=4 / issue-width=4 machine:

- Four warps per CTA; a hardware step covers 16×8×8 (each warp contributes 4 rows).
- FP16 A is read from row-major local memory into f24–f27 fragments.
- FP16 B is packed into the pinned block-major shared layout using
  wgmma_context::b_blockmajor_idx, then passed as a shared-memory descriptor.
- FP32 C/D use eight accumulator registers per thread. Register r maps to
  row=warp*4+lane/2+(r%2)*2, col=lane%2+(r/2)*2, matching native n-major stores.
- Dot shape 16×8×16 emits two K=8 tensor steps. Barriers protect shared B staging
  and make result tiles visible before use/reuse.

The initial loop implementation materializes carried/output/yield tiles in local
memory. This is correct but likely adds traffic; retain measurements before
optimizing accumulator residency. Shared allocation is explicit and bounded.

## What was verified?

Job 644480 passed basic regressions but stopped compiling its first tensor dot
because lane was unused for zero-initialized C. Emit lane only when needed.
Job 644540 passed single-tile tensor correctness, integer/mask/grid regressions,
SIMT loop correctness and numerical correctness for a 19×31 by 31×11 WGMMA GEMM.
Its final check failed because the initial model treated the TCU counter as macro
instructions rather than retired micro-ops.

## What are the results?

For that masked loop, geometric count is 4 CTAs × 4 K=8 steps × 4 warps = 64
warp-level WGMMA instructions. The CSR reports 1024 TCU retired micro-ops.
This is consistent with m_steps(2) × n_steps(4) × k_steps(2) = 16 uops per warp
instruction in the pinned FP16/NRC8 layout. core.cpp increments tcu_instrs per
retired trace eop, and the tensor sequencer expands the macro into these uops.
The model/test now names and checks that distinction explicitly. Encoded FP16
input / FP32 output WGMMA instructions are also decoded from executable ELF
sections; a successful numerical result alone is not treated as tensor evidence.

Corrected job 644625 passed all ten tests in 15.379s. The masked two-K-tile
WGMMA case reports 1024 retired TCU uops as predicted, max error within tolerance;
64³ reports 640643 device cycles, 599104 retired traces and 16384 TCU uops. Its
shared allocation is 2432 bytes/CTA. The matched small SIMT-loop case took
381653 cycles versus 47202 for WGMMA (both 19×31×11), with identical input seed.
These are development measurements; final repeats/comparisons belong to P6.

Sweep 644674 completed and passed the phase gate:

| Shape | Status | Cycles | Max abs error |
| --- | --- | ---: | ---: |
| 64³ | PASS | 640643 | 3.50e-7 |
| 128³ | PASS | 4923463 | 8.12e-7 |
| 256³ | PASS | 38548415 | 1.85e-6 |
| 512³ / 1024³ / 2048³ | TIMEOUT (60s process budget each) | unavailable | unavailable |
| 64×32 by 32×96 | PASS | 521305 | 1.86e-7 |
| 37×29 by 29×53 | PASS | 224234 | 1.76e-7 |

See experiments/summaries/gemm_t1.csv and raw per-case logs. Small cases had a
600s budget (256³ used about 200s); large timeout budgets are explicit scheduling
choices, not evidence of incorrect code or an unsupported shape.

## What did we learn?

Pipeline reset and macro/uop accounting are separate measurement issues. Keep
raw counters and their definitions; do not present micro-op counts as WGMMA
instruction counts or utilization. Core CSR class 1 is directly readable in the
pinned SimX implementation; a separate PERF_ENABLE build is not required for
this instruction-mix counter.

## What remains?

P3 gate passed. P4 may add eligible DXA staging and compare T1/T2 using this same
input/configuration protocol. Large completion and final repeats remain P6 work.
The initial T1 has considerable staging/loop-copy overhead; retain it as an
ablation point rather than overwriting its evidence during optimization.
