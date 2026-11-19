# Final selected T1/T2/T3 matrix

Verified 45/45 cells. All cycle values are actual timed SimX.
AWAITING_RESULT means an allocation has no completed benchmark record yet;
it does not imply a timeout or a passing test. Missing cycles stay empty.

| Case | T1 cycles | T2 cycles | T3 cycles |
| --- | ---: | ---: | ---: |
| gemm_64 | 154130 | 88808 | 111096 |
| gemm_128 | 987085 | 559680 | 696766 |
| gemm_256 | 6946261 | 3924178 | 4686938 |
| gemm_512 | 51719037 | 29069526 | 33532567 |
| gemm_1024 | 404874013 | 224117717 | 262262507 |
| attention_s64_d64 | 3929428 | 3333343 | 3372158 |
| attention_s128_d64 | 11699395 | 9696308 | 10605516 |
| attention_s256_d64 | 39043473 | 31513074 | 36658349 |
| attention_s512_d64 | 140996874 | 111512896 | 135110141 |
| attention_s1024_d64 | 532480304 | 416964137 | 517407598 |
| attention_s64_d128 | 5289147 | 4935650 | 5082872 |
| attention_s128_d128 | 16253293 | 14982325 | 15563543 |
| attention_s256_d128 | 56120691 | 50407269 | 52971004 |
| attention_s512_d128 | 200730897 | 182591786 | 192270073 |
| attention_s1024_d128 | 763656182 | 692296489 | 726237901 |

Source/tuning/input/hardware and complete-output checks are verified per cell.
Each task requests8 host CPUs and1GiB. The simulated machine remains one core.
T1 uses ordinary loads, T2 serial DXA, and T3 an actual two-stage DXA schedule.
