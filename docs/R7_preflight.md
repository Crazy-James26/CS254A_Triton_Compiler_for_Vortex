# R7 preflight

R6 is accepted; R7's active goal is doc/R7_goal.md. Preserve the frozen R6
source and selected controls before editing. This records the pre-implementation
audit; R7 is now accepted, with results in reports/optimization_next/R7/.

Use the actual wgmma_context::load_matrix_sync override in the pinned
external/vortex/sw/kernel/include/vx_tensor.h:855-920, not the earlier generic
wmma_context loader. Its public dense mapping uses a_reg_k_steps, tcM, tcK
and i_ratio. For register r, add (r/a_reg_k_steps)*tcM + lane/tcK to the
per-warp row, and (r%a_reg_k_steps)*tcK*i_ratio + (lane%tcK)*i_ratio to ki.
The per-warp row starts at mi+warp*4 under the existing validated geometry.
fragment_a::data stores float registers containing raw packed FP16 bits;
assigning an integer word through a numeric float conversion is incorrect.

Conservative eligibility: an ordinary rank-two FP16 tt.load inside a loop
with no global stores and no nested TTIR loops, with exactly one SSA consumer
(tt.dot operand0). Defer only those loads. Keep the materialized path for
observers, intervening writes, outer Q loads and all unproved cases. DXA loads
retain their existing path. Capture readonly-loop legality explicitly.

Form each fragment's two halves with the original per-element masks and fill.
A packed32-bit read needs proof of contiguous columns, both masks true and a
4-byte-aligned address. Otherwise use separately masked half loads and bit-pack
their FP16 values into a float register without numerical conversion. Do not
compute/dereference invalid element pointers outside their mask. Lane must be
declared whenever direct A needs it, even if the accumulator is constant zero.

Required new fallback check: inside a runtime-bounded GEMM loop, load A, store
replacement values through an exactly aliased pointer, then use the original A
in dot. Its load has only one dot consumer, so only the readonly-loop guard
prevents an invalid deferred reload. Check both the product from original A
and the updated source. Existing odd-K/masked packed-B, observer and pipeline
checks remain required. Positive GEMM probes should record one direct-A site;
the intervening-write probe must record zero.

Add an opt-in direct_dot_a flag, explicit site metadata, matched R7 candidate
manifest and CPU-checked measurements. Freeze the R6 accepted candidate as the
new baseline (experiments/configs/R7_controls.json). The target remains20%
fewer T1 GEMM128/256 geometric-mean cycles with no more than5% regression on
each of six matched T2/T3 cases; preserve tensor/DMA work. Also record local
bytes, instructions, LSU and static spill/reload evidence. Rejected candidates
remain recorded. Run eight host CPUs on prepared c02/c03/c04 scratch; c00 was
DRAINING at the last resource check, so recheck before using it.
