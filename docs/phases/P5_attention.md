# P5 — Streaming causal attention

Status: COMPLETE under the explicit-status gate. Ten numerical passes remain
an unmet target: six larger T2 cases timed out and are not called verified.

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

Frozen implementation commit: 9bf4f0f. Fixed ten-case T2 array 645551 and T0
array 645552 completed; native tensor array 645558 supplies matched-input
comparisons. S=64/D=64 and S=64/D=128 T2 have passed at 9150347 and 14848064
cycles, max absolute errors 6.107e-5 and 5.964e-5, respectively. Longer cases
received explicit TIMEOUT records. Ten reference/runner tests passed in 645557, including rejection
of functional speedup comparisons. Native build 645553 succeeded, but its
unit-test invocation lacked PYTHONPATH from scratch; 645557 fixes the invocation.

Native unfused tensor attention uses FP16
normalized probabilities; streaming uses FP16 unnormalized block probabilities
with FP32 online rescaling. Both are checked against the independent CPU result;
report this rounding-location difference in any comparison. Functional runtime
645470 passes native tensor/DXA, but its counters are not timed device cycles.
The runner checks the selected runtime mode, records functional steps separately,
and refuses speedups from functional results.

The full D=128 tile leaves only 192 local bytes free. Its 16192-byte footprint
limits the 16 KB core to at most one such CTA, or four resident warps out of 16;
this is a resource bound, not a measured occupancy counter. D=64 uses 9024 bytes
and also exceeds the two-CTA capacity threshold. Together with serial DXA and
software K/B packing, these are concrete remaining bottlenecks. Collected counts
do not measure tensor utilization or DMA/compute overlap.

Zero-input and constant-probability full D=128 cases passed in 645579. During
that run, retired scratch was checksum-archived while numeric array job IDs
protected all six active benchmark tasks. No active data or reusable environment
was removed.

Summary job 645570 verified all ten statuses for each implementation. T0 has one
PASS and nine TIMEOUT; T2 and native tensor each have four PASS and six TIMEOUT.
The four matched speedups (native/Triton) are 1.899× / 1.261× at S=64, D=64/128,
and 2.007× / 1.352× at S=128. CSVs retain all ten rows and null missing cycles.
P6 will extend selected cases; P5 does not claim the timed-out shapes are correct.

P6 subsequently verified S=256 at both dimensions with longer deadlines. Final
attention coverage is six numerical passes and four timeouts; see P6_evaluation.md.
