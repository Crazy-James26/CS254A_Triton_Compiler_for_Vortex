# One-hour baseline completion

All16 attempts and their compiler archives passed report655311 verification.
The combined matrix is65/75 PASS;10 cells still have no timed performance result.
Each new attempt requested8 host CPUs,1GiB and a3600-second process deadline.
Original successful measurements are retained; this is not a uniform one-hour measurement of all75 cells.

## Newly passing cells

| Case | Implementation | Cycles | Process seconds |
| --- | --- | ---: | ---: |
| attention_s128_d128 | triton_t0 | 1047142285 | 1751.278 |
| attention_s512_d128 | triton_t1 | 744706282 | 2897.538 |
| attention_s1024_d64 | triton_t1 | 1603579542 | 3071.034 |
| attention_s512_d64 | native_unfused_tcu | 956886369 | 3281.347 |
| attention_s256_d64 | triton_t0 | 1979800846 | 3412.909 |
| attention_s512_d128 | native_unfused_tcu | 1034683199 | 3535.363 |

## Still timed out

- gemm_512: triton_t0
- gemm_1024: triton_t0
- attention_s512_d64: triton_t0
- attention_s1024_d64: native_unfused_tcu
- attention_s1024_d64: triton_t0
- attention_s256_d128: triton_t0
- attention_s512_d128: triton_t0
- attention_s1024_d128: native_unfused_tcu
- attention_s1024_d128: triton_t0
- attention_s1024_d128: triton_t1

T1 attention S1024D128 remains an optimization target, not a solved timeout.
No compilation or numerical failures occurred in this batch. Timeouts have null cycles.
R6 now starts from the frozen selected controls, targeting argument/program-ID
snapshots without changing pointee alias semantics. See doc/optimization_goals_R6_R10.md.
The complete Native/T0/T1/T2/T3 table is coverage.md; baseline provenance and
fusion/precision limits are documented in reports/compiler_scope.md.
