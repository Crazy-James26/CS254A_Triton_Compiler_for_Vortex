# R6 findings

R6 passed the unchanged15% T1 target: the GEMM128/256 geometric-mean cycle
reduction is34.90%. The six matched T2/T3 cases each stayed within the5%
regression limit. All18 correctness checks, full benchmark outputs, tensor/DMA
work and16 selected control/candidate archives passed. Controls reproduced the
original binaries and cycle counts exactly.

The accepted implementation retains launch ABI values and used program/grid IDs
at entry, uses the metadata-guaranteed4*num_warps thread count, and unrolls
eligible ordinary global-load copies by4. Input pointees remain mutable. The
target hardware, precision, tile choices and tensor instruction work are fixed.

## Attempts

- V1: launch-field/ID snapshots alone reduced T1 geometric-mean cycles2.42%; target missed.
- V2: also used the compiled thread count; reduction11.04%; target missed.
- V3: additionally unrolled ordinary-load copies by4; reduction34.90%; accepted.

V1/V2 source, records and failed gates remain under experiments/snapshots/.
Two earlier preflights caught a new test signature typo and a pre-existing
unused-smem warning in scalar kernels; both failed attempts remain recorded.

## Remaining cost

| Case | Role | Cycles | Instructions | LSU | Code bytes | Static spill/reload sites |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| gemm_128 | control | 3801836 | 3399232 | 406528 | 5808 | 26/30 |
| gemm_128 | candidate | 2487937 | 2250816 | 437248 | 6896 | 74/82 |
| gemm_256 | control | 29116204 | 26470464 | 3108864 | 5808 | 26/30 |
| gemm_256 | candidate | 18856509 | 17203264 | 3289088 | 6896 | 74/82 |

LSU counts increased despite lower instruction counts. The assembly also has
more static spill/reload sites, consistent with increased register pressure.
These static counts do not quantify the dynamic spill contribution. T1 still
stages A through local memory before loading its tensor fragment.

R7 targets eligible readonly-loop A loads directly into masked dense WGMMA
fragments. Its goal is at least20% fewer T1 GEMM128/256 cycles versus R6, no
more than5% regression on the six matched T2/T3 cases, matching tensor/DMA work,
and explicit tail/alias/observer/intervening-write fallback checks.
R8–R10 remain queued and will be revised from the preceding measured bottleneck.
Large1024 validation remains required; T1 attention S1024D128 is still unresolved.
