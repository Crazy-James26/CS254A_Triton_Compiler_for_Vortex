# SimX host CPU scaling

Raw evidence: /home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/cpu-scaling-655144

Identical archived device binaries, unchanged modeled hardware, same node/allocation.
Current-runtime rows have three repetitions; MT rows list their verified repetition counts.
CPU reference uses one BLAS thread. Reported seconds cover the driver launch and cleanup.
Host CPU counts refer to separate physical cores. Device cycles are not host execution time.

| Runtime | Case | Host CPUs | Repeats | Median s | Speedup vs current/1 | CPU seconds / wall | Identical results/counters |
| --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
| current | gemm_128 | 1 | 3 | 15.344 | 1.000 | 1.000 | True |
| current | gemm_128 | 2 | 3 | 15.406 | 0.996 | 1.000 | True |
| current | gemm_128 | 4 | 3 | 13.633 | 1.125 | 1.102 | True |
| current | gemm_128 | 8 | 3 | 13.619 | 1.127 | 1.068 | True |
| current | attention_s64_d64 | 1 | 3 | 11.688 | 1.000 | 1.000 | True |
| current | attention_s64_d64 | 2 | 3 | 12.291 | 0.951 | 1.000 | True |
| current | attention_s64_d64 | 4 | 3 | 11.182 | 1.045 | 1.108 | True |
| current | attention_s64_d64 | 8 | 3 | 10.679 | 1.094 | 1.067 | True |
| mt8 | gemm_128 | 2 | 1 | 28.184 | 0.544 | 1.803 | True |
| mt8 | gemm_128 | 4 | 1 | 13.161 | 1.166 | 2.067 | True |
| mt8 | gemm_128 | 8 | 1 | 13.989 | 1.097 | 1.996 | True |
| mt8 | attention_s64_d64 | 2 | 2 | 26.651 | 0.439 | 1.790 | True |
| mt8 | attention_s64_d64 | 4 | 1 | 10.776 | 1.085 | 2.065 | True |
| mt8 | attention_s64_d64 | 8 | 1 | 11.879 | 0.984 | 1.999 | True |

Current runtime flags, MT runtime flags, host topology, binary hashes and individual trial logs are retained with the raw evidence.
The isolated MT build adds SIMX_MT=8 and a startup diagnostic; verified startup reports requested=8, domains=2, active=2.
Early MT probes that loaded the existing plugin are retained in raw logs and excluded from the table.
The current runtime at eight host CPUs gives 1.127x / 1.094x speedups on these two cases; new simulations therefore request eight CPUs.
Verified MT probes do not establish a gain over that current eight-CPU runtime, which remains selected.
