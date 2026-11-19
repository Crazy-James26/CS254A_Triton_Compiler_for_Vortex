# R8: shared row state and loop-yield lifetimes

Acceptance: False; completed matched pairs: 8/8.
Correctness suite: True. T2 S128D128 cycle ratio: 1.2188554376943392, target <=0.90.
Other seven controls each <=1.05: True.

| Case | Variant | Control cycles | Candidate cycles | Ratio | Local bytes |
| --- | --- | ---: | ---: | ---: | ---: |
| gemm_128 | triton_t1 | 1395460 | 1395460 | 1.0 | 1536 |
| gemm_256 | triton_t1 | 10454988 | 10454988 | 1.0 | 1536 |
| gemm_256 | triton_t2 | 3924178 | 3924178 | 1.0 | 3584 |
| gemm_256 | triton_t3 | 4686938 | 4686938 | 1.0 | 6656 |
| attention_s128_d64 | triton_t2 | 13873964 | 13679155 | 0.9859586632919042 | 15744 |
| attention_s128_d128 | triton_t2 | 20016857 | 24397655 | 1.2188554376943392 | 16000 |
| attention_s128_d64 | triton_t3 | 16079799 | 15176327 | 0.9438132280136089 | 11904 |
| attention_s128_d128 | triton_t3 | 32467457 | 31716031 | 0.9768560254041454 | 16000 |

Acceptance requires identical frozen control binaries/cycles, inputs, hardware,
precision and tile options; fixed tensor/DMA work; shared<=16384; full CPU
outputs, the observer/parallel-copy suite and checked archives. Failed and
unfinished attempts remain in raw records; no cycles are inferred.
