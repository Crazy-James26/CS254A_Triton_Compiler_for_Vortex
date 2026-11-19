# R8 preflight

R7 accepted. This file preserves the initial R8 audit; measured attempts and
subsequent mechanisms are recorded in docs/implementation_log.md. R8 remains
active under doc/R8_goal.md until its unchanged performance gate passes.

The retained T2 S128D128 C++ uses Q4096bytes, output8192bytes, a reused K/V2048
bank and other intermediates up to16064bytes. Row maximum occupies64bytes,
alpha64, scores/exponentials512 each, probability FP16 staging256, and row
sum/yield temporaries64 each. Larger BN16 needs4096bytes for K and exceeds
capacity unless more lifetimes change; do not raise the16KiB cap.

Candidate1: opt-in reuse_pointwise_state. Materialize a rank-one FP32
arith.maxnumf only when its result has multiple uses. Reuse a same-shape typed
non-carry local input only if its SSA name has one use, its buffer belongs to
the current depth and has no observer/view alias. Otherwise allocate a separate
small buffer if it fits, or keep the original deferred expression. In attention,
row_max is dead after max(old_m,row_max), while old_m is still needed by alpha;
reuse row_max, never overwrite the carry. Compute per row and synchronize before
consumers. Count cached/reused sites explicitly. FP32 max caching adds no new
floating-point contraction.

Candidate2: loop-yield elision. Keep the existing own-carry fast path. For other
typed stable local values, use the value itself as a yield temporary only if its
buffer is non-carry, at the current loop depth, and has the right type. Exclude
ALL loop-carried buffers, not just the current destination: direct carry swaps
need parallel-copy snapshots. Materialize other yields before copying any
carried destination. Count elided copies. The typed max result can then avoid a
new64-byte yield1 allocation and barrier; old_m/l_i stay intact until all next
values have been computed.

New tests: a shared max with a dead operand (reuse), the same graph with a live
original-input observer (no overwrite), loop-carried swaps for odd/even/zero
trips, and a typed exp temporary yielded while another result still reads the
old carry. Existing exact aliases, direct-A masked/tail/write fallback and
pipeline boundaries remain. Preserve supported single-device-lifetime isolation.

Target: S128D128 T2 at least10% fewer cycles than20016857; other seven matched
controls at most5% regression. Keep tensor/DMA counters fixed and shared<=16384.
If caching alone is insufficient, investigate row-owned exp+sum fusion with
strict use checks and unchanged FP32 addition order; this remains a hypothesis.
