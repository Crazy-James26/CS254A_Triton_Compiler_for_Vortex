# R8: shared row state and loop-yield lifetimes

Acceptance: False; completed matched pairs: 7/8.
Correctness suite: True. T2 S128D128 cycle ratio: 0.9410672214923652, target <=0.90.
Other seven controls each <=1.05: False.

| Case | Variant | Control cycles | Candidate cycles | Ratio | Local bytes | Status |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| gemm_128 | triton_t1 | 1395460 | 1395460 | 1.0 | 1536 | PASS |
| gemm_256 | triton_t1 | 10454988 | pending | pending | pending | PREEMPTED |
| gemm_256 | triton_t2 | 3924178 | 3924178 | 1.0 | 3584 | PASS |
| gemm_256 | triton_t3 | 4686938 | 4686938 | 1.0 | 6656 | PASS |
| attention_s128_d64 | triton_t2 | 13873964 | 12101318 | 0.8722321897332298 | 15744 | PASS |
| attention_s128_d128 | triton_t2 | 20016857 | 18837208 | 0.9410672214923652 | 16000 | PASS |
| attention_s128_d64 | triton_t3 | 16079799 | 14417408 | 0.8966161828266634 | 11904 | PASS |
| attention_s128_d128 | triton_t3 | 32467457 | 28501361 | 0.8778439592604989 | 16000 | PASS |

Acceptance requires identical frozen control binaries/cycles, inputs, hardware,
precision and tile options; fixed tensor/DMA work; shared<=16384; full CPU
outputs, the observer/parallel-copy suite and checked archives. Failed and
unfinished attempts remain in raw records; no cycles are inferred.
