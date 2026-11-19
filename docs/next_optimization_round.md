# Next optimization round — R6

Status: proposed continuation after all five R1–R5 gates passed. No R6
implementation or timing is claimed. The baseline is the frozen forty-result
evaluation in reports/optimization; R1–R5 acceptance remains in
doc/optimization_goals.md.

## First close the missing baseline coverage

The frozen R1–R5 snapshot completed47/75 cells. The subsequent BASELINE20
round attempted every remaining cell with eight host CPUs and1200seconds each:
12 additional cells passed full CPU checking, leaving59 PASS and16 TIMEOUT.
There are no unattempted cells. Attention T1 is now measured throughS512 forD64
andS256 forD128; GEMM T0 is measured through256. Native S256D128 and naive
attention S64D128/S128D64 also finished. See reports/baseline20/coverage.md.

At the user's request, all16 remaining timeouts are submitted again with3600
seconds per case, in phase BASELINE60. See reports/baseline60/coverage.md for
completed retries; pending rows retain the prior20-minute status and provenance.
A longer deadline does not reduce device cycles. Keep uncompleted counters null
and require full outputs before claiming complete baseline coverage. Host CPU
control trials measured a modest1.09–1.13x gain from eight requested CPUs; enabling
SIMX_MT=8 only exposes two execution domains in this fixed hardware configuration.

## T1: remove intermediate A storage in readonly loops

At matched BK64 on 256³, the R2 T1 control retires 26478656 instructions
and 3043328 LSU traces, versus T2's 3303488 instructions and 686080 LSU traces.
Both execute 1048576 tensor micro-ops. T1's instruction and LSU counts are
8.02× and 4.44× higher; these counts motivate inspection of addressing/staging
overhead, without identifying a measured stall breakdown.

First audit repeated ABI-field and program-ID loads in generated LLVM/assembly.
Those values are immutable within one program invocation, but the current C++
bridge leaves many as memory expressions across local stores and barriers.
Promoting scalar arguments, pointer values and program IDs to entry registers
may restore useful uniformity/alias information. Keep input pointees mutable;
this does not establish a no-alias contract between user buffers. Validate 3-D
grids, in-place pointwise cases and masked matrices before performance claims.

T1 still loads A into local storage, then reloads the same values into WGMMA
register fragments. A candidate lowering can form those fragments directly from
ordinary masked global loads. It remains a non-DMA path, preserving the T1/T2
ablation. For BK64, the A tile currently occupies 2048 local bytes; removing it
would also reduce LSU work. This saving is a design estimate, not a measurement.

Legality requires more than a single SSA consumer: deferring a load past a global
write can change its value. Start with proven readonly loop bodies and dot-only
FP16 A operands. Preserve masked M/K tails and reject/fall back when the source
is observed elsewhere. The pinned fragment mapping packs two FP16 values per
register; derive it from vx_tensor.h rather than assuming row/column lane order.

Evaluate BK16/32/64 on masked and aligned cases, then freeze settings before
GEMM1024. Target at least 20% fewer cycles versus R5's 1839374799 T1 cycles, with
unchanged tensor work and ordinary-load semantics. Include an observer and an
intervening-write regression before performance claims.

## T2: reduce serial overhead without giving up the stronger baseline

Retain R2's conservative BK64 GEMM as the control: its 232457396 cycles at
1024 are better than the later barrier-elision variant. Inspect instruction
and LSU changes after argument promotion before retuning BK; fewer barriers
alone are not a selection criterion. Use 128/256 and masked shapes for tuning,
freeze a small size-dependent policy, then test 512/1024 without reselection.

For attention, retain full-output T2 and test reuse of dead QK/softmax storage
to allow larger K-major tiles at D128. The selected BN8 layout fits in 16064
bytes; simply increasing BN exceeds the current local-memory budget. Any
storage reuse needs an observer check before a timing sweep. Keep K-major
microtile synchronization until an independent pinned-model/ABI repair proves
safe refill behavior. Do not disable the checks that exposed the earlier
buffer misses.

Target at least 10% fewer cycles on GEMM1024 and S1024D128 relative to
232457396 and 1040594288 respectively, with unchanged tensor work, precision
and 16 KiB hardware configuration. Record instruction/LSU/transfer deltas to
distinguish compiler overhead reduction from changed work or padding.

## T3: schedule K/V lifetimes and keep probabilities in fragments

The present pipeline reserves separate double buffers for K and V. A finer
schedule can prefetch next K while computing current QK, then overwrite the
dead current K bank with current V while softmax executes. It needs two banks
sized to max(K tile, V tile), rather than two independent buffer pairs.

For D128/full output, Q plus output state already occupy 12 KiB; two 2 KiB banks
fill the 16 KiB store. Softmax scratch must therefore share dead storage or move
into registers. A promising fusion forms FP16 P directly in the PV A fragments
and carries row maximum/sum in registers. Register pressure and the fixed WGMMA
ABI must be measured; spilling could erase the benefit.

The desired result is BO128 with two-stage execution within 16384 local bytes,
without repeating QK/softmax across output tiles. Require TCU work to match the
full-output T2 algorithm, then compare cycles at S128/512/1024. Preserve the
existing FP16 P / FP32 state rounding and all causal/tail checks. Do not infer
overlap percentage from source ordering or event counts.

At S1024D128/BN8, eliminating the output split should reduce tensor micro-ops
from 102236160 to 68157440 and DMA transfers from 134144 to 67072. Check those
counts before claiming a pipeline gain. Target at least 25% fewer cycles than
R5's 1829749183; separately compare against T2's 1040594288 at equal work and
tiles. These are proposed acceptance targets, not measured R6 outcomes.

## RTL calibration

Resolve the generated-C++ bounds failures with a pinned tool/source repair and
retained checks. Run at least GEMM64 and a small causal multihead attention case
through RTL, checking outputs and counter definitions. Document SimX/RTL cycle
differences before making board-latency claims. An installed simulator or a
successful build alone does not satisfy numerical RTL validation.

Priority is T1 instruction/staging cost, T3's duplicated attention work, then
T2 overhead and layout refinement while retaining its stronger control.
Use the existing masked, alias/observer, zero/odd/even-loop and precision checks
before larger timing runs. Freeze tuning on small cases before testing 1024.
RTL calibration remains a separate evidence milestone; it does not replace
the matched SimX comparisons above.
