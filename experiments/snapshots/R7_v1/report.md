# R7: direct masked A fragments

Acceptance: pending or failed; inspect gates below.
Completed matched pairs: 8/8. Correctness suite: True.
T1 cycle geometric-mean ratio: 1.0280029130722237; target <=0.80.
T2/T3 regression gate (each <=1.05): True.

| Case | Variant | Control cycles | Direct A cycles | Ratio |
| --- | --- | ---: | ---: | ---: |
| gemm_128 | triton_t1 | 2487937 | 2524520 | 1.0147041504668326 |
| gemm_256 | triton_t1 | 18856509 | 19638601 | 1.0414759699157463 |
| gemm_256 | triton_t2 | 3924178 | 3924178 | 1.0 |
| gemm_256 | triton_t3 | 4686938 | 4686938 | 1.0 |
| attention_s128_d64 | triton_t2 | 13873964 | 13873964 | 1.0 |
| attention_s128_d128 | triton_t2 | 20016857 | 20016857 | 1.0 |
| attention_s128_d64 | triton_t3 | 16079799 | 16079799 | 1.0 |
| attention_s128_d128 | triton_t3 | 32467457 | 32467457 | 1.0 |

Hardware, inputs, precision and tile options are checked against the frozen controls.
Acceptance requires identical control binaries/cycles, tensor/DMA work, archived
compiler evidence, and the20-check direct-A correctness suite. Earlier failed
preflight attempts remain in raw records. No timeout is treated as a result.
