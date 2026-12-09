# Triton Compiler for Vortex: course report

Jiahao Zhang and Qiangsheng Yin · CS254A Project 21 · verified 2026-12-06

This report states what the project delivers against the course brief, what was
reproduced, adapted and new, and the measured results after a full local
verification pass. Every number is a timed-SimX device cycle count from
`experiments/local/results.jsonl`; the complete tables are generated into
[local_verification/README.md](local_verification/README.md).

## 1. Result in brief

- Triton GEMM and fused causal attention kernels compile through Triton's own
  frontend to Vortex binaries that use the tensor unit (WGMMA) and the DXA
  loader, and their outputs match a CPU reference at every size run: GEMM 64 to
  2048, attention 64 to 1024.
- **GEMM reaches 95–122% of hand-tuned speed** (N = 64 to 2048) when both use
  the same DXA tile depth (64). At the upstream kernel's own depth (8) the
  compiled kernel reaches 61–77% (N = 64 to 1024; depth 8 was not run at 2048).
  Both gaps have measured causes (section 5.1.1). The margin at depth 64 comes
  from two costs in the hand-written control, DXA multicast and an A operand
  passed through memory, not from better generated code: against a variant
  without them the compiled kernel is at 74% (N = 64) to 100% (N = 1024). The
  deficit at depth 8 comes mostly from the compiled kernel reloading its
  accumulator from local memory for every K tile.
- **Attention reaches 65–113% of hand-tuned speed** (S = 64 to 1024) against a
  hand-written pipeline that uses the same exp approximation and FP16 rounding.
  The ratio rises with sequence length and passes 100% at S = 1024 for D = 64
  and at S = 512 for D = 128.
- The earlier headline figures (GEMM 1.58× and attention 3.8–8.6× faster than
  native) compared unequal configurations and are withdrawn; section 5 shows
  where each came from.
- DXA staging is worth 2.6–3.6× on GEMM and 1.9–2.7× on attention. The
  two-stage pipeline costs 29% on GEMM and is neutral to 3% better on attention
  at equal tile size.
- The verification pass found and fixed one compiler defect (no barrier after
  global stores). It did not affect any benchmark kernel.

## 2. Deliverables

| Course brief | Status | Evidence |
| --- | --- | --- |
| Triton backend running on SimX | Done for a tested TTIR subset | `backend/vortex/`, 239 of 239 tests pass |
| GEMM and attention written in Triton | Done: GEMM 64 to 2048, attention 64 to 1024 | `kernels/gemm.py`, `kernels/attention.py` |
| Speed study against hand-written kernels | Done, with equal-configuration baselines | sections 5.1, 5.2 |
| % of hand-tuned speed, TCU and DXA use | Measured | sections 5.1, 5.2, 5.5 |
| Tile sizes autotuned per configuration | Done by offline measurement | section 5.4, `scripts/autotune.py` |
| Report of what was reproduced, adapted, new | This document | section 3 |
| GEMM 2048 | Done at tile depth 64, one run per kernel: 122% of hand-tuned speed | section 5.1 |
| `torch.compile` path (stretch goal) | Not done | section 4 |
| FPGA run | Not done | section 6 |

## 3. Reproduced, adapted and new

**Reproduced.** The pinned Vortex simulator (commit 942e381) and its
hand-written tensor GEMM, `sgemm_tcu_wg_dxa_mcast`, on the configuration that
regression uses: one RV32 core, 4 threads per warp, 16 warps, issue width 4,
16 KiB of local memory, TCU, WGMMA and DXA enabled. The upstream 64×64×64 run
takes 86,043 cycles on both the cluster and the workstation build. The
project's own archived final table was also rerun on a second machine: every
rerun cell returned the archived cycle count exactly (section 5.6).

**Adapted.**

- Triton 3.3.1 is used unchanged from Python source to TTIR. The backend takes
  over from the TTIR text.
- The generated code follows the structure of the upstream hand-written kernel:
  a CTA of four warps, tiles staged into local memory by DXA, a barrier that
  waits for the transfers, then one WGMMA per warp.
- The hand-written attention baseline is our composition of upstream pieces
  (transpose, GEMM for QK, a scalar softmax, GEMM for PV). Vortex ships a softmax
  test but no hand-written attention kernel.
- From PyTorch 2 (section 4): kernels are generated from a high-level
  description instead of being written per target.

**New.**

- The TTIR-to-cooperative-C++ lowering (`backend/vortex/lowering.py`). It maps
  each tensor operation to a loop over the 16 threads of a CTA and inserts
  barriers where threads exchange data. It recognizes `tl.dot` and tile loads
  structurally; it does not select a kernel by name.
- Four code-generation levels: T0 plain SIMT, T1 with WGMMA, T2 with DXA
  staging, T3 with a two-stage prefetch pipeline.
- A fused causal attention kernel in Triton (QK, masked softmax and PV in one
  kernel, skipping tiles above the diagonal), with a polynomial exp and inline
  FP32-to-FP16 rounding in the device runtime.
- The measurement harness: CPU reference, per-run evidence records, counters.
- Added by the verification pass: the store-barrier fix and its tests,
  equal-configuration hand-written baselines, the same-flag ablation, the tile
  autotuner, counter-based utilization, wider input coverage and the RTL
  cross-check.

## 4. Relation to the required paper (PyTorch 2)

PyTorch 2 compiles models in two stages. TorchDynamo captures Python bytecode
into graphs, and TorchInductor lowers those graphs to kernels: Triton for GPUs,
C++ for CPUs. Triton is therefore the portability layer of `torch.compile` on
GPUs: a target that can compile Triton kernels can, in principle, run what
TorchInductor emits.

This project builds that lower layer for Vortex. It shows that kernels written
once in Triton can reach the speed of kernels hand-written against the Vortex
tensor and DXA interfaces. It does not connect TorchInductor: the kernels here
are written by hand in Triton, the backend covers only the operations those
kernels and the tests use, and launches go through an explicit API instead of
Triton's `kernel[grid]` syntax. The `torch.compile` stretch goal was not
attempted.

## 5. Results

Correctness for every run is checked on the full output against a float64 CPU
reference with `|error| <= 0.001 + 0.001·|reference|`.

### 5.1 GEMM: percent of hand-tuned speed

The upstream kernel stages 8 columns of K per DXA transfer. The compiled T2
kernel was tuned to 64. Both were measured at both depths. "hand K=64" is the
upstream kernel with the tile depth changed; it also passes the A operand to
the tensor unit as a memory descriptor, where the upstream kernel loads A into
registers (section 5.1.1). Percent is hand-written cycles divided by Triton
cycles.

| N | hand K=8 | Triton BK=8 | % of hand | hand K=64 | Triton BK=64 | % of hand |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 86,043 | 141,668 | 61% | 84,342 | 88,808 | 95% |
| 128 | 639,597 | 970,337 | 66% | 578,238 | 559,680 | 103% |
| 256 | 4,967,929 | 7,296,988 | 68% | 4,318,645 | 3,924,178 | 110% |
| 512 | 39,007,926 | 56,213,751 | 69% | 34,157,723 | 29,069,526 | 118% |
| 1024 | 354,166,373 | 462,502,372 | 77% | 269,833,274 | 224,117,717 | 120% |
| 2048 | not run | not run | n/a | 2,142,772,504 | 1,750,427,944 | 122% |

The earlier 1.58× at N = 1024 divided hand K=8 by Triton BK=64. It is the
product of 1.31× from tile depth (which the hand-written kernel gains too) and
1.20× at equal depth. Section 5.1.1 measures where the difference at each depth
comes from.

N = 2048 was run once per kernel, at depth 64 only (3.5 and 4.2 hours of
simulation). Both outputs pass and are bit-identical to each other (maximum
absolute error 1.9e-5 against the reference).

### 5.1.1 Why the compiled kernel is ahead at depth 64 and behind at depth 8

The hand-written `kernel.cpp` and the generated C++ were compared line by line,
and each difference was then changed alone and rerun (`scripts/gemm_causes/`;
records in `experiments/local/gemm_causes/records.jsonl`). The hand-written
variants are built from one parameterized copy of the kernel. With the reported
settings that copy compiles to the same binary as `gemm_deep` and reproduces
its cycle counts exactly. The compiled variants are text edits of the generated
C++; the compiler does not make them. All variants pass and give bit-identical
output at each size.

Depth 64, device cycles:

| N | hand, as reported | + A from registers | + no multicast | Triton BK=64 | Triton % of fastest hand |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 84,342 | 81,165 | 65,859 | 88,808 | 74% |
| 128 | 578,238 | 563,435 | 464,808 | 559,680 | 83% |
| 256 | 4,318,645 | 4,134,887 | 3,631,955 | 3,924,178 | 93% |
| 512 | 34,157,723 | 31,806,981 | 28,315,958 | 29,069,526 | 97% |
| 1024 | 269,833,274 | 251,041,963 | 224,451,012 | 224,117,717 | 100% |

Depth 8, device cycles:

| N | hand, as shipped | hand, no multicast | Vortex kernel without multicast | Triton BK=8 | + accumulator in registers | + joint fetch, no step barrier |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 86,043 | 64,290 | 62,526 | 141,668 | 96,780 | 91,208 |
| 128 | 639,597 | 476,092 | 476,074 | 970,337 | 621,390 | 584,367 |
| 256 | 4,967,929 | 3,757,314 | 3,870,256 | 7,296,988 | 4,571,258 | 4,134,536 |
| 512 | 39,007,926 | 29,588,717 | 31,351,446 | 56,213,751 | 34,446,124 | 30,938,517 |
| 1024 | 354,166,373 | 255,238,135 | not run | 462,502,372 | not run | not run |

"hand, no multicast" is the shipped kernel with only the B fetch changed.
"Vortex kernel without multicast" is `tests/regression/sgemm_tcu_wg_dxa` from
the Vortex tree, run with its own inputs and its own output check
(`scripts/gemm_causes/run_upstream.sh`); it also uses one barrier where the
multicast kernel uses two.

- **DXA multicast slows the hand-written kernel in this configuration**, by
  10–19% at depth 64 and 24–28% at depth 8. The kernel without multicast that
  ships with Vortex agrees: it takes 20–27% fewer cycles than the multicast
  kernel. At N = 512 and depth 64 it halves
  the DXA reads from global memory (786,432 against 1,572,864), but the summed
  DXA latency hardly changes (10.4 against 11.0 million cycles), and almost all
  of the 3.5 million cycles it costs are cycles in which the scheduler has no
  warp to issue (22.9 against 19.5 million). The multicast helper makes the four
  co-resident CTAs meet at a group barrier before every B transfer; that this
  is the cause is an inference, not a measurement.
- **The A operand.** The depth-64 control passes A as a memory descriptor. With
  A loaded into registers, as in the upstream kernel and in the compiled
  kernel, it is 3–8% faster.
- **With both changed, the hand-written kernel is ahead up to N = 512 and
  equal at N = 1024.** The compiled kernel is at 74%, 83%, 93%, 97% and 100% of
  it; N = 2048 was not run. The 95–122% of section 5.1 therefore measures the compiled kernel against a control that carries two
  avoidable costs.
- **The accumulator.** The compiler keeps every loop-carried tensor in local
  memory, so the compiled kernel stores the accumulator and reloads it for
  every K tile. Keeping it in tensor registers removes 32–39% of the cycles at
  depth 8 (and 44% of the retired instructions at N = 256). Issuing the A and B
  transfers together and dropping the barrier after each WGMMA step change 2%
  and 4% alone (N = 256). With all three edits the depth-8 kernel is at 94–126%
  of the shipped hand-written kernel and at 70–96% of that kernel without
  multicast (N = 64 to 512).
- **At depth 64 the same three edits change the time by less than 2%**
  (−0.2%, −1.7%, −1.3%, +0.6% for N = 64 to 512): the reload happens once per
  eight WGMMA steps.
- **Sensitivity.** Swapping two independent statements in the hand-written
  kernel changed its cycle count by 0.85% at N = 64 (85,060 against 84,342), so
  differences of 1–2% are within what code layout alone can cause.

### 5.2 Attention: percent of hand-tuned speed

The hand-written pipeline is unfused: it materializes the S×S score matrix and
runs softmax as a scalar loop. As delivered it calls libm `expf`, which costs
79–88% of its cycles on this target. The matched column rebuilds it with the
compiled kernels' polynomial exp and inline FP16 rounding. Percent is matched
hand-written cycles divided by the best Triton variant's cycles (T2 in every
row). Batch 1, 8 heads, causal. The libm column at S = 512 is the archived
cluster value; at S = 1024 that run timed out on the cluster and was not
repeated.

| S | D | hand, libm exp | hand, matched math | Triton T2 | % of matched hand |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 64 | 17,377,722 | 2,166,298 | 3,333,343 | 65% |
| 128 | 64 | 62,941,018 | 7,559,387 | 9,696,308 | 78% |
| 256 | 64 | 243,929,836 | 27,923,451 | 31,513,074 | 89% |
| 512 | 64 | 956,886,369 | 107,995,787 | 111,512,896 | 97% |
| 1024 | 64 | not run | 446,154,175 | 416,964,137 | 107% |
| 64 | 128 | 18,727,407 | 3,837,779 | 4,935,650 | 78% |
| 128 | 128 | 68,218,267 | 13,301,301 | 14,982,325 | 89% |
| 256 | 128 | 262,177,265 | 48,814,215 | 50,407,269 | 97% |
| 512 | 128 | 1,034,683,199 | 188,326,258 | 182,591,786 | 103% |
| 1024 | 128 | not run | 782,964,836 | 692,296,489 | 113% |

The earlier 3.8–8.6× divided the libm column by the Triton column. With the
tile chosen by the autotuner (section 5.4) the two smallest D = 64 rows improve
to 71% and 81%.

### 5.3 What WGMMA staging and the pipeline contribute

The final table tuned each variant separately, so its T1/T2/T3 columns differ
in several flags and in tile size. Here all three run with one flag set and one
tile. Ratios are cycles relative to T2; above 1 means slower than T2.

| Case | T1 (no DXA) / T2 | T3 (pipeline) / T2 |
| --- | ---: | ---: |
| GEMM 64 | 2.64 | 1.29 |
| GEMM 128 | 3.11 | 1.29 |
| GEMM 256 | 3.40 | 1.29 |
| GEMM 512 | 3.55 | 1.29 |
| Attention S=64, D=64 | 1.87 | 0.97 |
| Attention S=128, D=64 | 1.96 | 0.97 |
| Attention S=256, D=64 | 2.03 | 0.97 |
| Attention S=64, D=128 | 2.30 | 1.00 |
| Attention S=128, D=128 | 2.53 | 1.00 |
| Attention S=256, D=128 | 2.71 | 1.01 |

DXA staging is the largest single gain. The two-stage pipeline does not pay on
GEMM. On attention it is slightly ahead at equal tile, but its double buffers
do not fit T2's tile in the 16,384-byte local store (T3 runs key tile 8 where
T2 runs 32 at D = 64), and T2 with its own larger tile is faster overall.

### 5.4 Tile autotuning

`scripts/autotune.py` plans a sweep of tile candidates, and after the runs it
keeps the fastest numerically passing tile per case in
`experiments/configs/autotuned_tiles.json`. Selection is by measurement on
SimX, offline; the compiler does not choose tiles itself.

- GEMM: K depth 64 is fastest at every size swept (8, 16, 32, 64, 128 at
  N = 64 to 256). At N = 128, depths 8 to 128 take 970,337, 774,371, 656,450,
  559,680 and 611,343 cycles.
- Attention, D = 64: key tile 16 with a 16-wide WGMMA is fastest at S = 64 and
  128 (9% and 4% fewer cycles than the tile in the final table); key tile 32 is
  fastest from S = 256 (by 0.4%, 3% and 5% at 256, 512 and 1024).
- Attention, D = 128: only key tile 8 fits in local memory; a 16-wide WGMMA is
  3% faster than 8-wide.

### 5.5 Tensor-unit and DXA use

TCU utilization is retired TCU micro-operations over cycles × 4 tensor blocks.
DXA utilization is the summed global-memory latency of DXA transfers over
cycles. The last column is the share of active warp-cycles spent waiting at a
barrier.

| Case | Kernel | Cycles | TCU utilization | DXA transfers | DXA utilization | Waiting at barriers |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| GEMM 64 | hand, K=64 | 84,342 | 4.9% | 40 | 25.3% | 68.8% |
| GEMM 64 | Triton T2, BK=8 | 141,668 | 2.9% | 512 | 29.9% | 85.5% |
| GEMM 64 | Triton T2, BK=64 | 88,808 | 4.6% | 64 | 24.3% | 86.9% |
| GEMM 512 | hand, K=64 | 34,157,723 | 6.1% | 20,480 | 30.3% | 65.4% |
| GEMM 512 | Triton T2, BK=8 | 56,213,751 | 3.7% | 262,144 | 42.8% | 84.2% |
| GEMM 512 | Triton T2, BK=64 | 29,069,526 | 7.2% | 32,768 | 37.9% | 82.2% |
| Attention S=256, D=64 | hand, matched math | 27,923,451 | 3.8% | 81,920 | 35.8% | 82.0% |
| Attention S=256, D=64 | Triton T2 | 31,513,074 | 1.9% | 1,280 | 4.4% | 90.6% |
| Attention S=256, D=128 | hand, matched math | 48,814,215 | 4.3% | 163,840 | 39.4% | 82.6% |
| Attention S=256, D=128 | Triton T2 | 50,407,269 | 2.2% | 4,480 | 5.3% | 89.6% |

The tensor unit is idle more than 92% of the time in every kernel, compiled or
hand-written; warps mostly wait at barriers. A deeper tile raises TCU
utilization (3.7% to 7.2% at N = 512) with one eighth of the DXA transfers. The
fused attention kernel issues far fewer DXA transfers than the hand-written
pipeline (1,280 against 81,920 at S = 256, D = 64) and, because it skips tiles
above the diagonal, 53–56% of its tensor operations.

At N = 2048 (not in the table) the same counters give TCU utilization 6.3%
hand-written and 7.7% compiled, and 64.8% and 80.7% of active warp-cycles
waiting at barriers.

### 5.6 Correctness evidence

- **Tests.** 239 of 239 test methods pass on the final source, one process per
  method: the 209 delivered tests and 30 new store-ordering cases.
- **Compiler defect fixed.** The lowering assigns element i of every tensor to
  thread i mod 16 and placed no barrier after a global store. A later load or
  store that maps elements to threads differently could read stale data or lose
  a write. 8 of 9 new test cases fail on the delivered compiler; all pass after
  the fix. The generated code of 124 archived benchmark runs is byte-identical
  before and after, so no reported measurement changes.
- **Reproduction.** 56 archived final-table cells were rerun on the
  workstation: all 45 T1/T2/T3 cells and 11 native cells (section 6 lists the
  rest). All 56 returned the archived cycle count exactly, and all 45 with an
  archived output hash returned bit-identical outputs.
- **Inputs.** 214 of 214 executed runs pass across two further random seeds,
  constant, zero, structured and wide-range inputs, attention scores with standard
  deviation up to 47.9 (0.08 in the default inputs), and rectangular and masked
  shapes. Worst absolute error: 8.2e-5 for compiled kernels, 4.1e-4 for the
  hand-written attention pipeline.
- **RTL.** Four Triton-generated binaries were run on the Verilator model of the
  RTL. All match the CPU reference at 1e-4.

| Case | SimX cycles | RTL cycles | RTL vs SimX |
| --- | ---: | ---: | ---: |
| GEMM 19×11×31, masked | 16,797 | 17,035 | +1.4% |
| GEMM 32×32×64, final T2 | 24,935 | 24,228 | −2.8% |
| GEMM 64×64×64, final T2 | 88,808 | 90,689 | +2.1% |
| Attention S=32, D=64, final T2 | 147,436 | 147,593 | +0.1% |

## 6. Limits

- Performance is simulated. There is no FPGA run, and RTL was run only on the
  four small cases above.
- GEMM 2048 was run once per kernel at tile depth 64. Depth 8, the T1 and T3
  levels and other seeds were not run at that size.
- Not rerun locally: the T0 SIMT cells and the hand-written attention pipeline
  with libm exp at S = 512 and 1024.
- The causes in section 5.1.1 were measured for N = 64 to 512, and the
  hand-written variants also at N = 1024. The edits to the compiled kernel are
  hand edits of the generated C++; keeping a loop-carried
  accumulator in registers is not implemented in the compiler.
- The backend parses TTIR text from one pinned Triton version and supports the
  operations the tests cover: masked loads and stores, pointwise arithmetic,
  loops, reductions and FP16-input dot products. Anything else fails with an
  explicit error.
- One hardware configuration, one core. The compiler does not use DXA
  multicast.
- Tile selection is offline. Attention tiles are bounded by the 16,384-byte
  local store.
- The SimX and RTL outputs agree with the reference but not bit for bit with
  each other (differences near 1e-7).

## 7. Reproduce

```bash
scripts/local_setup.sh && source scripts/local_env.sh
$python scripts/local_tests.py --jobs 6
$python scripts/local_matrix.py --manifest experiments/local/manifests/matched.json --jobs 6
$python scripts/local_report.py
```

Details are in [docs/reproduce_local.md](../docs/reproduce_local.md).
