# P5 — Streaming causal attention

Status: IN_PROGRESS. Ten-case sweeps are next; small device checks pass.

## Implemented

The actual Triton source fuses QK, the causal mask, online softmax and PV in one
kernel. Each 16-row CTA maintains an FP32 running maximum, sum and accumulator.
It rescales the previous sum/output by exp(old_max-new_max), then accumulates the
current unnormalized probabilities. Probabilities are converted to FP16 before
PV; the final FP32 output divides by the FP32 sum. Inputs use BHSD, flattening
B/H into the program's y axis. No full S×S score/probability buffer is allocated.

The compiler now supports the observed FP32 sum/maxnum TTIR reduction regions,
exp, signed minimum, and multi-result loop carries. Exp results are stored once
and shared across consumers. Opt-in local reuse recycles dot-only inputs at the
same loop depth, protects outer Q tiles across iterations, and overwrites a
loop-carried accumulator only through a single-use, pointwise chain. Equal-size
buffer recycling and in-place dot/yield allow a complete 16×128 output tile in
16192 of 16384 local bytes. This removes output-column recomputation.

T2 stages Q and V through proven RowMajor DXA descriptors over flattened head
rows. The transposed K gather retains LSU plus software WGMMA packing. There
is no claim that every operand uses DXA or that staging overlaps computation.

An explicit enable_fast_math option selects FP32 range reduction and a degree-8
Taylor exp polynomial. The default compiler option remains libm expf. The split32,
full-output/libm and full-output/approximate configurations remain runnable.

## Verified

- Frontend 645367 preserves real canonical TTIR for D=64/128.
- 645450: five device checks pass, including SIMT/tensor causal tails, two heads,
  D=64/128 and structured inputs. The strict 1e-4 absolute/relative test tolerance
  was unchanged; random max absolute errors were at most 5.99e-5.
- 645527: full-output D=64/128 and SIMT tail pass, with exact TCU/DXA counts.
- 645545: 20009 actual-device exp samples spanning underflow through overflow,
  random/regular values, signed zero, NaN and infinities have a measured maximum
  of 1 ULP against NumPy's float64 exp rounded to FP32; special values match.
  This sampled result is not a proof of a global ULP bound. Fast-math D=64/128
  attention passes the same numerical tolerance and exact counter checks.

## Development measurements

All rows below use S=17, H=2, seed 0, identical inputs and timed simulation.

| D | BO=32, stored exp/libm | Full output, reuse/libm | Full output, reuse/FP32 exp |
| --- | ---: | ---: | ---: |
| 64 | 5881454 | 2987331 | 663372 |
| 128 | 12660590 | 3438539 | 1103375 |

These show measured optimization effects on a small case, not scaling claims.
The original lazy-exp implementation also passed S=9 SIMT/tensor, but its
S=17/H=2/D=64 case hit the 60s runtime timeout in 645399. Saving expensive exp
values reduced S=9 SIMT from 7241626 to 1209501 cycles. No tolerance was widened.
An exp-test invocation (645537) accidentally collected imported P2 tests in one
process and hit the explicit device-lifetime guard; module imports and explicit
test selection were repaired in 645545. Failed raw records remain available.

## Evaluation and limits

Fixed ten-case T0/T2 sweeps pending. Native unfused tensor attention uses FP16
normalized probabilities; streaming uses FP16 unnormalized block probabilities
with FP32 online rescaling. Both are checked against the independent CPU result;
report this rounding-location difference in any comparison. Functional runtime
645470 passes native tensor/DXA, but its counters are not timed device cycles.
The runner checks the selected runtime mode, records functional steps separately,
and refuses speedups from functional results.
