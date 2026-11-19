> Historical P0–P6 snapshot. Current R6–R10 results and commands are in
> [the final report](final_report.md) and [current reproduction](optimization_next/reproduction.md).

# Primary T2 coverage

| Case | Status | Device cycles | Max absolute error | Selected runs |
| --- | --- | ---: | ---: | --- |
| gemm_64 | PASS | 205,457 | 3.5e-07 | [P6, n=4](../experiments/runs/P6/gemm_64_20261112T041235029243Z_9427dd69/result.json) |
| gemm_128 | PASS | 1,437,398 | 8.12e-07 | [P6, n=1](../experiments/runs/P6/gemm_128_20261112T041118082959Z_e4b3a595/result.json) |
| gemm_256 | PASS | 10,800,014 | 1.85e-06 | [P6, n=1](../experiments/runs/P6/gemm_256_20261112T041125376953Z_f454bef1/result.json) |
| gemm_512 | PASS | 83,137,767 | 4.33e-06 | [P6, n=1](../experiments/runs/P6/gemm_512_20261112T041216072052Z_10243ca4/result.json) |
| gemm_1024 | TIMEOUT | — | — | [P6, n=0](../experiments/runs/P6/gemm_1024_20261112T041823059235Z_0d4bc36f/result.json) |
| gemm_2048 | TIMEOUT | — | — | [P6, n=0](../experiments/runs/P6/gemm_2048_20261112T041953236672Z_193a8349/result.json) |
| attention_s64_d64 | PASS | 9,150,347 | 6.11e-05 | [P6, n=3](../experiments/runs/P6/attention_s64_d64_20261112T041217969559Z_37ab162e/result.json) |
| attention_s64_d128 | PASS | 14,848,064 | 5.96e-05 | [P5, n=1](../experiments/runs/P5/attention_s64_d128_20261112T034936807572Z_5d2e1d2e/result.json) |
| attention_s128_d64 | PASS | 31,353,407 | 7.24e-05 | [P5, n=1](../experiments/runs/P5/attention_s128_d64_20261112T035016536617Z_f60205f7/result.json) |
| attention_s128_d128 | PASS | 50,449,465 | 6.82e-05 | [P5, n=1](../experiments/runs/P5/attention_s128_d128_20261112T035046985869Z_cbf8b7de/result.json) |
| attention_s256_d64 | PASS | 114,850,593 | 6.28e-05 | [P6, n=1](../experiments/runs/P6/attention_s256_d64_20261112T042053056770Z_12065cd9/result.json) |
| attention_s256_d128 | PASS | 183,747,129 | 7.07e-05 | [P6, n=1](../experiments/runs/P6/attention_s256_d128_20261112T042053057186Z_42ad6528/result.json) |
| attention_s512_d64 | TIMEOUT | — | — | [P5, n=0](../experiments/runs/P5/attention_s512_d64_20261112T035405283383Z_d3482c2a/result.json) |
| attention_s512_d128 | TIMEOUT | — | — | [P5, n=0](../experiments/runs/P5/attention_s512_d128_20261112T035607818700Z_2bc3dfb4/result.json) |
| attention_s1024_d64 | TIMEOUT | — | — | [P5, n=0](../experiments/runs/P5/attention_s1024_d64_20261112T035535664523Z_b6774224/result.json) |
| attention_s1024_d128 | TIMEOUT | — | — | [P5, n=0](../experiments/runs/P5/attention_s1024_d128_20261112T035738265724Z_1e3a4d05/result.json) |

TIMEOUT means numerically unverified within the recorded deadline. A previous short timeout does not invalidate a later complete passing run.
