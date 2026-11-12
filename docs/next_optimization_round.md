# R6 working draft

Status: proposed continuation; finalize after R5's last 1024 measurements.
R1–R5 acceptance remains in doc/optimization_goals.md.

## T1: remove intermediate A storage in readonly loops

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
GEMM1024. Target at least 20% fewer cycles versus the R5 T1 configuration, with
unchanged tensor work and ordinary-load semantics. Include an observer and an
intervening-write regression before performance claims.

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

## RTL calibration

Resolve the generated-C++ bounds failures with a pinned tool/source repair and
retained checks. Run at least GEMM64 and a small causal multihead attention case
through RTL, checking outputs and counter definitions. Document SimX/RTL cycle
differences before making board-latency claims. An installed simulator or a
successful build alone does not satisfy numerical RTL validation.

R6's final priorities and quantitative targets will cite R5's complete results.
