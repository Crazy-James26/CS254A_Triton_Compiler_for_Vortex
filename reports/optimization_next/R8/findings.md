# R8 findings

Accepted: T2 S128D128 changed20016857->14982325cycles, a25.15% reduction.
All40 correctness methods and8 matched comparisons passed. Frozen R7 control
binaries/cycles, input hashes, hardware, precision and tensor/DMA work matched;
all selected compilation archives were checked. Local memory fell16064->16000.

Dead-input row-max reuse and stable non-carried loop yields saved only1.23%.
Three in-place B-layout attempts passed numerical checks but regressed target
cycles21.89%,10.87% and9.77%; they are disabled in the accepted configuration.
Partial FP16 conversion inlining reached5.89%; one candidate was preempted and
its missing cycles remain null. Complete bit conversion reached6.15%. The final
guarded exp path uses the same degree-eight polynomial and arithmetic order for
[-87,0], with original fallback elsewhere. Combined gain is25.15%; this is a
measured combination, not attribution of every cycle to one expression.

Precision evidence:245760 normal half-boundary values and8192 subnormal
boundaries match bit for bit;2094 special inputs, including both signs and all
upper NaN payloads, match the original device conversion. Guarded exp matches
original-device FP32 bits on34845 dense/boundary/random/special inputs. The
algebraic normal-exponent bounds justify the guarded branch; the finite test
set alone is not an exhaustive proof over all FP32 inputs. Attention tolerance,
FP16 probabilities and FP32 state remain fixed. Static spills/reloads and code
sizes are recorded in machine_evidence.json; static sites do not count dynamic
spill traffic. All cycles are timed SimX, not RTL measurements.

Other results: T1 GEMM128/256 and T2/T3 GEMM256 remain identical. T2 S128D64
improved30.11%; T3 S128D64 improved34.04%; T3 S128D128 improved30.42%.
Retained source/results/gates: experiments/snapshots/R8_v1 through R8_v7.

Remaining cost: T3 D128's BO64 split repeats QK/softmax and uses1.5x the TCU
work of full output. R9 now targets BO128 within16KiB via proven readonly outer
A fragments and a real first-load K pipeline with distinct K/V barrier slots.
Target>=25% fewer cycles versus22592029, at most5% regressions elsewhere, full
CPU output and independent tensor/DMA formulas. R10 and final1024 remain due;
T1 S1024D128 is still an unresolved one-hour timeout.
