# Triton Compiler for Vortex: final implementation and evaluation

Jiahao Zhang and Qiangsheng Yin — CS254

Evidence snapshot: 2026-11-13T03:52:18.617983+00:00. Provisional: False.

> **Correction, 2026-12-06.** The native/Triton ratios in this report compare
> unequal configurations: native GEMM uses DXA tile depth 8 against 64 for T2,
> and native attention uses libm `expf` against a polynomial. At equal tile
> depth T2 GEMM runs at 95–120% of the hand-written kernel's speed, and against
> a hand-written attention pipeline with the same exp and FP16 rounding T2 runs
> at 65–113%. The statements below that RTL never ran and that TCU/DXA
> utilization is null are also superseded. See the
> [course report](course_report.md) and the
> [verification tables](local_verification/README.md). The cycle counts in
> this report are unchanged and were reproduced exactly.

## Scope and outcome

The selected T1/T2/T3 matrix has 45/45 complete timed SimX runs with full CPU-output checks.
It covers GEMM64/128/256/512/1024 and causal attention at S64/128/256/512/1024, D64/D128, B1/H8.
2048 GEMM is outside this evaluation. Unfinished or interrupted runs never count as a numerical pass.
The combined75-cell table retains 9 historical T0/native timeouts;
these baseline timings remain unavailable. They are not relabelled as successful by proxy.

The compiler lowers a supported TTIR subset structurally to cooperative C++, then uses Vortex LLVM
to produce RV32 IR/assembly/device binaries. It does not dispatch by GEMM or attention kernel name.
Masked loads/stores, pointwise arithmetic, loops, reductions and FP16/FP32 dots are tested.
Unsupported forms fail explicitly. This is a version-pinned text-TTIR backend prototype, not a
complete native TritonGPU lowering or a demonstration of arbitrary-GPU portability.

## Hardware and baseline provenance

All reported cycles use the same one-core RV32 Vortex model: four threads/warp,16 resident warps,
issue width4,16KiB local memory, enabled WGMMA/TCU/DXA. This is the official multicast GEMM
regression configuration selected in P0. Global defaults instead have four resident warps,
issue width1 and disabled tensor/DMA extensions. RV32, warp width4 and16KiB are retained defaults.

Naive/T0 is compiler-generated ordinary SIMT with tensor/DMA lowering disabled; it is a compiler
ablation, not an independently tuned handwritten implementation. Native GEMM directly compiles
the pinned official sgemm_tcu_wg_dxa_mcast/kernel.cpp with our common-input host driver.
Native attention is our unfused transpose/QK/causal-softmax/PV implementation; both GEMMs reuse
that upstream kernel. It materializes S×S intermediates and rounds normalized P to FP16.
The fused compiler kernel rounds unnormalized block probabilities for PV. Attention speedups
therefore include fusion, causal tile elimination and rounding-order differences, and do not
establish superiority over the best equivalently fused handwritten kernel.

See [compiler scope](compiler_scope.md) and [baseline hashes](../experiments/configs/native_artifacts.json).

## Five new rounds

| Round | Accepted mechanism | Measured cycle reduction | Checks / pairs |
| --- | --- | ---: | ---: |
| R6 | Launch values and copy loops | 34.90% | 18 / 8 |
| R7 | Readonly direct A fragments | 44.23% | 21 / 8 |
| R8 | Row state, exact casts and guarded exp | 25.15% | 40 / 8 |
| R9 | Full-output T3 and first-load K pipeline | 31.11% | 30 / 8 |
| R10 | Paired ordinary/packed B reads and direct B layout | GEMM31.45%; attention59.56% | 43 / 9 |

R6 preserves mutable/aliasing pointees while snapshotting launch values. R7 forms raw packed A
fragments only in proved readonly regions, with rectangular full-tile and masked-tail paths.
R8 reuses dead row state and stable non-carried loop yields. Its FP16 conversion preserves IEEE-RNE
and the original device NaN payload policy; exp range specialization keeps the existing degree-eight
FP32 approximation and operation order, with the original fallback outside[-87,0].
R9 streams outer Q only when all writes form a terminal top-level epilogue. K prefetch uses two pinned
banks/barrier1, serial V uses barrier2. Full BO128 removes duplicated QK/softmax work from BO64.
R10 uses guarded paired FP16 reads, including direct K-major B placement, with scalar masked fallbacks.
All65536 half bit patterns pass the paired-copy test. FP32-to-half tests cover245760 normal boundaries,
8192 subnormal boundaries and2094 special values;34845 exp samples match original-device bits.
These samples supplement the guarded arithmetic proof; they are not an exhaustive FP32 exp proof.

Rejected attempts remain: early argument promotion missed its target; unguarded direct-A fragments
regressed; three in-place B-packing designs regressed; the first R10 attention candidate improved
only10.62% against its15% target. Thresholds were retained. Per-round controls, binary hashes,
counter evidence, failures and accepted snapshots are linked from the goal queue.

## Final policies and method

| Workload | T1 | T2 | T3 |
| --- | --- | --- | --- |
| GEMM | BM16/BN8/BK64, direct A, paired packed B | Same tile, serial DXA | Same tile, two-stage A/B DXA |
| Attention D64 | BN32/BO64/NRC16, direct Q/B and paired loads | BN32/BO64/NRC16, serial DXA | BN8/BO64/NRC8, K/V pipeline |
| Attention D128 | BN16/BO128/NRC16, direct Q/B and paired loads | BN8/BO128/NRC16, serial DXA | BN8/BO128/NRC16, direct Q, K pipeline and serial V |

NRC controls accumulator width. All attention variants use BM16, FP16 inputs/probabilities and
FP32 scores/state. Tile policies differ, so T3/T2 comparisons combine scheduling and tile effects.
The T3 source contains real next-iteration prefetch, but an overlap percentage is not measured.

The CPU reference evaluates quantized inputs in float64. The unchanged elementwise criterion is
|error|<=0.003+0.003·|reference|; small compiler probes also use1e-4. Each final selected record
retains complete output size, output/reference hashes, error metrics, generated code and archives.
All15 shape input hashes match frozen historical attempts. TCU and DXA work are independently
calculated from grid/tile/causal bounds and checked against actual counters.

One fresh worker/device is used per attempt. Final cells each have one timed sample. Six key small
cells additionally have one warmup and three measurements; repeat verification passed=True.
Warmup prepares compiler/host caches, not a persistent simulated-device cache. Compiler API time
and host simulation duration remain separate from device cycles. Native build time is separate
from Triton compile time. Large cells are not assigned statistical error bars from one sample.

Builds and simulations run on c02/c03/c04 own scratch with8 host CPUs and1GiB per simulation.
The model still has one GPU core. More allocated host CPUs do not create more simulated cores.
New small deadlines are1200s; previously unsuccessful/large retries use3600s. Low-QOS preemptions
are retained separately from timeouts; permitted default normal QOS is used for retries. Active
jobs are never restarted merely because an observation call ends. Completed scratch is retired
only after compilation archives are checked.

## Complete size results

Values are device cycles. TIMEOUT retains a one-hour bound, not zero cycles.

### Square GEMM

| Size | Naive/T0 | T1 | T2 | T3 | Native |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 4,122,386 | 154,130 | 88,808 | 111,096 | 86,043 |
| 128 | 32,133,738 | 987,085 | 559,680 | 696,766 | 639,597 |
| 256 | 254,727,770 | 6,946,261 | 3,924,178 | 4,686,938 | 4,967,929 |
| 512 | TIMEOUT (1 h) | 51,719,037 | 29,069,526 | 33,532,567 | 39,007,926 |
| 1024 | TIMEOUT (1 h) | 404,874,013 | 224,117,717 | 262,262,507 | 354,166,373 |

### Causal attention D=64

| Size | Naive/T0 | T1 | T2 | T3 | Native |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 148,339,878 | 3,929,428 | 3,333,343 | 3,372,158 | 17,377,722 |
| 128 | 527,032,123 | 11,699,395 | 9,696,308 | 10,605,516 | 62,941,018 |
| 256 | 1,979,800,846 | 39,043,473 | 31,513,074 | 36,658,349 | 243,929,836 |
| 512 | TIMEOUT (1 h) | 140,996,874 | 111,512,896 | 135,110,141 | 956,886,369 |
| 1024 | TIMEOUT (1 h) | 532,480,304 | 416,964,137 | 517,407,598 | TIMEOUT (1 h) |

### Causal attention D=128

| Size | Naive/T0 | T1 | T2 | T3 | Native |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 294,676,177 | 5,289,147 | 4,935,650 | 5,082,872 | 18,727,407 |
| 128 | 1,047,142,285 | 16,253,293 | 14,982,325 | 15,563,543 | 68,218,267 |
| 256 | TIMEOUT (1 h) | 56,120,691 | 50,407,269 | 52,971,004 | 262,177,265 |
| 512 | TIMEOUT (1 h) | 200,730,897 | 182,591,786 | 192,270,073 | 1,034,683,199 |
| 1024 | TIMEOUT (1 h) | 763,656,182 | 692,296,489 | 726,237,901 | TIMEOUT (1 h) |

FLOPs/cycle uses2MNK for GEMM and4BHS²D dense-equivalent work for every attention curve.
Causal tile work and padded tensor operations differ from dense-equivalent FLOPs. No target MHz
or TFLOPS conversion is assumed. Missing native pairs have no reported speedup.

![GEMM cycles](figures/final_gemm_cycles.png)

![GEMM native/Triton](figures/final_gemm_speedup.png)

![Selected T1/T2/T3 GEMM](figures/final_gemm_ablation.png)

![Attention cycles](figures/final_attention_cycles.png)

![Attention native/Triton](figures/final_attention_speedup.png)

![Measured counters and local memory](figures/final_counters.png)

![Compiler API time and device binary size](figures/final_compilation.png)

![Sequential optimization targets](figures/final_rounds.png)

## Remaining limits and next questions

T2 generally remains faster than T3 in the selected results. A prefetch schedule alone does not
establish latency hiding: double-buffer/local-memory costs and tile choices can outweigh overlap.
Direct global Q fragments trade local capacity for repeated ordinary reads. The next useful study
is a matched-tile pipeline ablation with validated overlap counters, followed by layout/register
pressure and occupancy analysis. Static spill sites are not dynamic spill traffic, and LSU/DXA
event counts are not DRAM-byte or utilization measurements. TCU/DXA utilization stays null.

Portability beyond pinned RV32/warp4/TCU/DXA/16KiB is unverified. The compiler requires four-warps
for the supported WGMMA geometry and reads core0 counters. Partial overlapping host views,
arbitrary Triton operations and standard kernel[grid] launch syntax remain outside tested support.
RTL crosschecking did not reach numerical execution because the pinned Verilator FPU DPI build
failed with retained bounds-check errors. No RTL timing, FPGA board result or arbitrary-GPU claim
is made. Historical P0–P6 and R1–R5 evidence remains intact.

## Evidence and reproduction

- [Exact final invocations and policies](../experiments/configs/R10_final.json)
- [Scheduling, retries and source/input hashes](../experiments/configs/R10_final_submission.json)
- [All75 selected rows and metrics](../experiments/summaries/R6_R10_final.csv)
- [Five-round goals and evidence](../doc/optimization_goals_R6_R10.md)
- [R10 per-cell verification](optimization_next/R10/acceptance.json)
- [Reproduction commands](optimization_next/reproduction.md)
