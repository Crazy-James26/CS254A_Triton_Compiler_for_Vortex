# Full size and baseline coverage

Cycles below are timed SimX millions (six decimals preserve integer cycles), not RTL/board data.
GEMM uses square M=N=K; attention uses B=1, H=8, causal masking.

Native means handwritten WGMMA+DXA GEMM or unfused TCU attention. It is distinct from naive/T0 SIMT.
T1 uses WGMMA without DXA; T2 uses serial DXA; T3 uses two-stage DXA.

Complete matrix: 75 cells; PASS=47, NOT_RUN=14, TIMEOUT=14.
The earlier 40/40 gate covers only GEMM Native/T1/T2/T3 and attention T2/T3.
It does not establish complete baseline/ablation coverage.

NOT_RUN means no measurement. TIMEOUT means a historical attempt did not finish within its recorded budget;
it is not a claim that the case cannot complete. Large historical baselines were not rerun in R1-R5.

## gemm

| N | Native | naive / T0 | T1 | T2 | T3 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 64 | 0.086043 | 4.122386 | 0.494056 | 0.100803 | 0.105882 |
| 128 | 0.639597 | NOT_RUN | 3.801836 | 0.613762 | 0.699447 |
| 256 | 4.967929 | NOT_RUN | 29.116204 | 4.146457 | 4.695319 |
| 512 | 39.007926 | NOT_RUN | 229.846293 | 30.399920 | 33.302349 |
| 1024 | 354.166373 | NOT_RUN | 1839.374799 | 232.457396 | 253.874273 |

## attention

| S / D | Native | naive / T0 | T1 | T2 | T3 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 64 / 64 | 17.377722 | 148.339878 | NOT_RUN | 4.838987 | 5.025887 |
| 128 / 64 | 62.941018 | TIMEOUT | NOT_RUN | 14.967291 | 16.572063 |
| 256 / 64 | 243.929836 | TIMEOUT | NOT_RUN | 51.124792 | 59.139307 |
| 512 / 64 | TIMEOUT | TIMEOUT | NOT_RUN | 186.741851 | 221.581871 |
| 1024 / 64 | TIMEOUT | TIMEOUT | NOT_RUN | 710.554747 | 854.481247 |
| 64 / 128 | 18.727407 | TIMEOUT | NOT_RUN | 6.755368 | 10.616566 |
| 128 / 128 | 68.218267 | TIMEOUT | NOT_RUN | 21.360602 | 35.254990 |
| 256 / 128 | TIMEOUT | TIMEOUT | NOT_RUN | 73.962256 | 126.192734 |
| 512 / 128 | TIMEOUT | TIMEOUT | NOT_RUN | 272.249152 | 473.688842 |
| 1024 / 128 | TIMEOUT | TIMEOUT | NOT_RUN | 1040.594288 | 1829.749183 |

Attention T1 has no timed measurements in these datasets; this is a missing ablation, not an unsupported classification.
Native attention is unfused, so comparison with fused Triton attention includes algorithm/fusion differences.
GEMM T1 at 1024 retains conservative synchronization; smaller selected T1 rows enable readonly synchronization tuning.
2048 GEMM is excluded at the user's request. Exact cycles, source phases and run IDs are in coverage.csv.
