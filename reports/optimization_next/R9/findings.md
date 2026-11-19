# R9 findings

Accepted: T3 S128D12822592029->15563543cycles,31.11% lower than R8. Thirty
correctness methods and8 paired comparisons passed. All seven other cases
retained identical cycles. Control binaries/cycles match frozen R8, inputs,
hardware and precision match, and compilation archives were checked.

Full BO128 removes the duplicated QK/softmax computation of BO64. TCU uops
changed1769472->1179648, matching full-output T2. DXA transfers2432->1152
follow the independent tile formulas: one output tile,72 key tiles per head,
two K/V transfers per key tile, eight heads, and no staged Q transfer. Local
memory is16000bytes. K has two pinned banks with actual next-iteration prefetch
on barrier1; V is serial on barrier2. The existing K-major synchronization stays.

The outer-load proof permits only single-consumer FP16 dot-A values with all
writes in a terminal top-level store epilogue. Intervening writes, including a
write after dot inside a loop, keep snapshots. Exact output/input alias and
observer tests passed. No pointer no-alias assumption was introduced. S23D128
tail attention passed a full CPU output check with the expected20480 TCU uops
and20 transfers. Static spill sites and code sizes are in machine_evidence.json;
they do not quantify dynamic spill traffic. Results are timed SimX, not RTL.

Preflight656006 stopped on an unsupported partially overlapping test view;
final656015 uses an exact-address/exact-size alias and passes all30 methods.
Array656017 passed all16 runs. Source and selected evidence are frozen in
experiments/snapshots/R9_v1; raw failure logs remain available.

Remaining: T1 ordinary B packing still loads one halfword at a time, and its
D128 Q staging constrains key tiles to BN8. R10 will guard paired B reads for
GEMM, use proven outer-Q streaming to evaluate BN16 for T1 attention, and run
the complete final T1/T2/T3 size matrix through1024. It must solve T1 S1024D128
with actual full-output validation; no large-size cycles are inferred here.
