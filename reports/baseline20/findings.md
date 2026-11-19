# Completed 20-minute retries

All28 previously incomplete cells were retried with eight requested host CPUs:
12 passed full output checks and16 timed out at1200seconds. The combined table
has59/75 PASS,16 TIMEOUT and no unattempted cells. These are timed SimX cycles;
no RTL or board results are claimed. Older successful rows retain their original
budgets, which can be longer than20minutes.

The new measurements cover naive GEMM128/256; T1 attention S64/128/256/512,D64
and S64/128/256,D128; naive attention S64D128/S128D64; native attention S256D128.
Naive GEMM256 took1094.7s, native attention S256D128881.7s and T1 attention
S512D64822.3s including compilation. Remaining timeouts have null cycles.

The current-runtime host-affinity experiment measured1.127x and1.094x speedups
with eight CPUs on two fixed device binaries. It still uses about one busy
simulation executor. The isolated SIMX_MT=8 runtime actually enabled two workers;
its verified probes did not establish an advantage over the selected current
runtime with eight CPUs. Host timing does not change modeled hardware or cycles.

The user requested one-hour retries for all16 remaining timeouts. They are active
in BASELINE60; see ../baseline60/coverage.md for completed retry results. Each
job preserves evidence before cleaning scratch. The20-minute verification
confirms record and archive integrity, not complete timed performance coverage.
