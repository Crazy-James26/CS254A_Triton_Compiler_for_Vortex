# R6 source audit before baseline completion

This records the read-only audit conducted before BASELINE60 completed. The
implementation started only after report655311 verified all16 attempts and
archives, and the final65/75 coverage and raw records were frozen. Current
implementation and acceptance evidence are in reports/optimization_next/R6/.

The retained T1 GEMM128 C++ repeatedly expands arg->a0/a1/a2 and the M/N/K
fields inside load/store expressions. Its optimized LLVM still reloads M/N/K
in the outer K loop and ordinary-load loops. Barrier inline assembly has a
memory clobber, so ordinary memory CSE alone cannot retain the launch fields.
Program-ID wrappers read immutable CTA CSRs and are expanded repeatedly too.
Evidence is in experiments/runs/R5/gemm_128_20261112T070112644060Z_ee5ac424/.

A candidate will snapshot only launch ABI values and program/grid IDs at entry.
Input pointees remain mutable; the optimization must not introduce restrict or
readonly memory attributes for their contents. Preserve the pinned vx_spawn2.h
uniform-value convention. Keep an explicit off switch for matched controls and
check generated LLVM/assembly, not just generated C++ text. Do not assume that
fewer source expressions guarantee fewer executed instructions.

Prepared eight frozen comparisons in experiments/configs/R6_controls.json:
T1 GEMM128/256 for the15% geometric-mean target; T2/T3 GEMM256 and attention
S128D64/D128 for the no-more-than5% regression gate. Their existing flags and
binary provenance must be retained. Add masked GEMM, in-place pointwise,
three-dimensional grid and live observer/intervening-write checks as needed.

R7 remains a hypothesis: direct masked-global A fragments need the exact dense
fragment mapping in vx_tensor.h, single-consumer/readonly legality and a fallback
when a source is observed later or crosses a write. Changing only a deferred
load's expression is not a sufficient lifetime proof.

R8/R9 remain hypotheses: Q(4096bytes) plus full D128 output(8192bytes) already
consume12KiB. Larger K/V tiles or double buffers need lifetime changes; changing
an allocator limit would change the hardware contract. Register row state,
early A-fragment formation and K/V bank lifetimes need separate evidence before
any full-output or pipeline claim. T3's existing split output duplicates tensor
work, so a full-output comparison must show matching T2 tensor counts.

Prepared scripts/optimization_round.py and its Slurm wrapper without submitting
new experiments or modifying compiler code. The runner requires completed
BASELINE60 verification before execution, requests eight host CPUs, records the
manifest invocation, and checks its compiler archive before retiring its own
scratch. experiments/configs/R6.json contains sixteen paired invocations. Each
pair differs only by the proposed --promote-launch-args flag, which is not yet
implemented. Parsed the runner's Python syntax, checked shell syntax, and checked
all eight argument pairs. These checks are preparation, not device-test results.

Validated each frozen control against its original PASS record, input hashes,
hardware hash, actual binary SHA256 and counter values. An omitted historical
NRC option is explicitly normalized to its existing default8 in the prepared
manifest; original experiment records remain unchanged.

The runtime copies launch fields into a private argument blob and stages it in
an argument slot (external/vortex/sw/runtime/common/queue.cpp:303-306,416-425).
Our driver allocates ordinary array buffers separately and preserves identical
array arguments as aliases. Entry snapshots may retain argument values, but may
not infer that array pointees are readonly. Check a masked store through one
argument followed by a load through an aliased argument, keeping the original
loaded value observable too. Include scalar FP32 and 3-D program/grid IDs in the
entry-value checks; uniform integer/pointer annotations do not imply no-alias.

## Implementation after the baseline gate

Added the opt-in promote_launch_args option through the backend, lowering and
common runner. Generated entry locals retain launch argument values and used
program/grid IDs. Pointer pointees receive no const/restrict/readonly promise.
The option remains off for matched controls. Metadata records the choice.

Prepared18 isolated correctness checks, including masked accesses, exact alias
store/reload with runtime FP32 scalar arguments, all three program/grid axes,
live transpose observers and zero/negative/bounded/odd/even pipeline trips.
The first preflight exposed a test signature typo (f32 instead of Triton fp32).
After correction, the scalar grid probe exposed an existing unused-smem warning;
marked that generated declaration maybe_unused. Both failed suites and their
archives remain retained. The current suite is655689, with comparison array655696
depending on its success. Performance acceptance remains unproven until measured.
