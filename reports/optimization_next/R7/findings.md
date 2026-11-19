# R7 findings

R7 passed: T1 GEMM128/256 geometric-mean cycles fell44.23% versus accepted R6.
All six T2/T3 controls retained the same cycles. All21 correctness checks and
eight matched comparisons passed with unchanged tensor/DMA work. Original R6
control binaries/cycles were reproduced and all selected archives checked.

The compiler defers only single-consumer FP16 A loads in readonly, non-nested
loops. It follows the pinned wgmma_context register geometry and preserves raw
packed FP16 bits. Full-tile checks use widened, nonnegative linear origins,
signed32 index limits, even row strides and aligned bases. Tail/unproved cases
retain per-element masks; intervening writes retain ordinary materialization.

## Attempts

- V1: direct A saved2KiB local memory but repeated mask/alignment work; T1 cycles regressed2.80%. Rejected and frozen under R7_v1.
- V2: one uniform full-tile guard outside the K fragment loop, plus the masked fallback. Accepted; source and selected records frozen under R7_v2.

## Machine evidence

| Case | Role | Cycles | Instructions | LSU | Local bytes | Code bytes | Static spills/reloads |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| gemm_128 | control | 2487937 | 2250816 | 437248 | 3584 | 6896 | 74/82 |
| gemm_128 | candidate | 1395460 | 1380416 | 260096 | 1536 | 7536 | 63/88 |
| gemm_256 | control | 18856509 | 17203264 | 3289088 | 3584 | 6896 | 74/82 |
| gemm_256 | candidate | 10454988 | 10276928 | 1880064 | 1536 | 7536 | 63/88 |

Static spill/reload sites are assembly observations, not a count of dynamic
spill traffic. The counters are actual timed SimX measurements, not RTL or
predictions for larger sizes.

R8 now targets T2 attention D128 row-state work: cache shared pointwise values
in dead intermediates and avoid redundant loop-yield copies. Target at least10%
fewer cycles for S128D128 versus R7, with at most5% regression on the other seven
controls and unchanged tensor/DMA work. Keep the16KiB hardware limit and preserve
FP16 probabilities/FP32 state. Larger tiling remains conditional on proven lifetimes.
R9/R10 and final1024 validation remain outstanding; T1 S1024D128 is unresolved.
