# R10: paired B reads, T1 BN16 and complete final size matrix

Acceptance: False; small probes: True; matched pairs: 9/9.
T1 GEMM geometric-mean ratio: 0.6855393043824534, required<=0.90.
T1 S128D128 ratio: 0.4044321309650704, required<=0.85.
Final selected matrix verified: 0/45.

| Case | Variant | Control cycles | Candidate cycles | Ratio | Status |
| --- | --- | ---: | ---: | ---: | --- |
| gemm_128 | triton_t1 | 1395460 | 987085 | 0.7073545640863944 | PASS |
| gemm_256 | triton_t1 | 10454988 | 6946261 | 0.6643968410102431 | PASS |
| gemm_256 | triton_t2 | 3924178 | 3924178 | 1.0 | PASS |
| gemm_256 | triton_t3 | 4686938 | 4686938 | 1.0 | PASS |
| attention_s128_d64 | triton_t2 | 9696308 | 9696308 | 1.0 | PASS |
| attention_s128_d128 | triton_t2 | 14982325 | 14982325 | 1.0 | PASS |
| attention_s128_d64 | triton_t3 | 10605516 | 10605516 | 1.0 | PASS |
| attention_s128_d128 | triton_t3 | 15563543 | 15563543 | 1.0 | PASS |
| attention_s128_d128 | triton_t1 | 40187937 | 16253293 | 0.4044321309650704 | PASS |

Full completion requires all45 final T1/T2/T3 cells through1024 with actual
timed SimX cycles, CPU-checked complete outputs and checked compilation archives.
Small-probe acceptance alone does not finish R10. Missing/timeout cycles remain null.
