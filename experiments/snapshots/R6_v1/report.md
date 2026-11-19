# R6: launch-value snapshots

Acceptance: pending or failed; inspect gates below.
Completed matched pairs: 8/8. Correctness suite: True.
T1 cycle geometric-mean ratio: 0.9757654281530076; target <=0.85.
T2/T3 regression gate (each <=1.05): True.

| Case | Variant | Control cycles | Promoted cycles | Ratio |
| --- | --- | ---: | ---: | ---: |
| gemm_128 | triton_t1 | 3801836 | 3712512 | 0.9765050359878753 |
| gemm_256 | triton_t1 | 29116204 | 28389067 | 0.9750263804993261 |
| gemm_256 | triton_t2 | 4146457 | 4070865 | 0.98176949622292 |
| gemm_256 | triton_t3 | 4695319 | 4545045 | 0.9679949328256504 |
| attention_s128_d64 | triton_t2 | 14967291 | 15043171 | 1.0050697217018096 |
| attention_s128_d128 | triton_t2 | 21360602 | 21035202 | 0.9847663469409711 |
| attention_s128_d64 | triton_t3 | 16572063 | 16472693 | 0.9940037640455507 |
| attention_s128_d128 | triton_t3 | 35254990 | 34081626 | 0.9667177894533512 |

Hardware, inputs, precision and tile options are checked against the frozen controls.
Acceptance requires identical control binaries/cycles, tensor/DMA work, archived
compiler evidence, and the18-check promoted correctness suite. Earlier failed
preflight attempts remain in raw records. No timeout is treated as a result.
