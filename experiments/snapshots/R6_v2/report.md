# R6: launch-value snapshots

Acceptance: pending or failed; inspect gates below.
Completed matched pairs: 8/8. Correctness suite: True.
T1 cycle geometric-mean ratio: 0.8896060378486765; target <=0.85.
T2/T3 regression gate (each <=1.05): True.

| Case | Variant | Control cycles | Promoted cycles | Ratio |
| --- | --- | ---: | ---: | ---: |
| gemm_128 | triton_t1 | 3801836 | 3382306 | 0.8896506845639843 |
| gemm_256 | triton_t1 | 29116204 | 25900651 | 0.8895613933739439 |
| gemm_256 | triton_t2 | 4146457 | 3924178 | 0.9463930290365968 |
| gemm_256 | triton_t3 | 4695319 | 4686938 | 0.9982150307572286 |
| attention_s128_d64 | triton_t2 | 14967291 | 13873964 | 0.9269522453996518 |
| attention_s128_d128 | triton_t2 | 21360602 | 20016857 | 0.937092362846328 |
| attention_s128_d64 | triton_t3 | 16572063 | 16079799 | 0.9702955510125686 |
| attention_s128_d128 | triton_t3 | 35254990 | 32467457 | 0.9209322424995724 |

Hardware, inputs, precision and tile options are checked against the frozen controls.
Acceptance requires identical control binaries/cycles, tensor/DMA work, archived
compiler evidence, and the18-check promoted correctness suite. Earlier failed
preflight attempts remain in raw records. No timeout is treated as a result.
