# R7: direct masked A fragments

Acceptance: PASS.
Completed matched pairs: 8/8. Correctness suite: True.
T1 cycle geometric-mean ratio: 0.5576608156893414; target <=0.80.
T2/T3 regression gate (each <=1.05): True.

| Case | Variant | Control cycles | Direct A cycles | Ratio |
| --- | --- | ---: | ---: | ---: |
| gemm_128 | triton_t1 | 2487937 | 1395460 | 0.5608904083986049 |
| gemm_256 | triton_t1 | 18856509 | 10454988 | 0.554449818892776 |
| gemm_256 | triton_t2 | 3924178 | 3924178 | 1.0 |
| gemm_256 | triton_t3 | 4686938 | 4686938 | 1.0 |
| attention_s128_d64 | triton_t2 | 13873964 | 13873964 | 1.0 |
| attention_s128_d128 | triton_t2 | 20016857 | 20016857 | 1.0 |
| attention_s128_d64 | triton_t3 | 16079799 | 16079799 | 1.0 |
| attention_s128_d128 | triton_t3 | 32467457 | 32467457 | 1.0 |

Hardware, inputs, precision and tile options are checked against the frozen controls.
Acceptance requires identical control binaries/cycles, tensor/DMA work, archived
compiler evidence, and the21-check direct-A correctness suite. Earlier failed
preflight attempts remain in raw records. No timeout is treated as a result.
