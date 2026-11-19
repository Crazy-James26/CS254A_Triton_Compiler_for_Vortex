# Baseline completion with a 60-minute deadline

Finished 16/16 attempts for previously incomplete cells. Full matrix: PASS=65, TIMEOUT=10.
New attempts: PASS=6, TIMEOUT=10.
Original valid measurements remain unchanged. New attempts use a 3600-second process deadline, including compilation where applicable.
Rows without a completed new attempt retain the preceding report's status and provenance.
Existing valid rows can come from earlier runs with longer budgets; this is not a claim that all 75 cells finish within 60 minutes.
All PASS results have full CPU reference checks. TIMEOUT has no inferred cycles.
Cycles are timed SimX millions; attention is B=1, H=8 and causal.

New T1 attention uses the selected T2 K-major kernel/tile (BN32 for D64, BN8 for D128, NRC16), with DXA disabled.
T0 retains the original SIMT kernel/configuration. Native attention remains the unfused TCU implementation.
A Slurm COMPLETED state also includes cleanly recorded benchmark TIMEOUTs; use the measurement status below.
Per-attempt host times and resources are in attempts.csv. Archived scratch evidence is checked by verification.json.

## gemm

| Size | Native | naive / T0 | T1 | T2 | T3 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 64 | 0.086043 | 4.122386 | 0.494056 | 0.100803 | 0.105882 |
| 128 | 0.639597 | 32.133738 | 3.801836 | 0.613762 | 0.699447 |
| 256 | 4.967929 | 254.727770 | 29.116204 | 4.146457 | 4.695319 |
| 512 | 39.007926 | TIMEOUT | 229.846293 | 30.399920 | 33.302349 |
| 1024 | 354.166373 | TIMEOUT | 1839.374799 | 232.457396 | 253.874273 |

## attention

| Size | Native | naive / T0 | T1 | T2 | T3 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 64 / 64 | 17.377722 | 148.339878 | 10.436187 | 4.838987 | 5.025887 |
| 128 / 64 | 62.941018 | 527.032123 | 32.867406 | 14.967291 | 16.572063 |
| 256 / 64 | 243.929836 | 1979.800846 | 113.728525 | 51.124792 | 59.139307 |
| 512 / 64 | 956.886369 | TIMEOUT | 419.116336 | 186.741851 | 221.581871 |
| 1024 / 64 | TIMEOUT | TIMEOUT | 1603.579542 | 710.554747 | 854.481247 |
| 64 / 128 | 18.727407 | 294.676177 | 16.612775 | 6.755368 | 10.616566 |
| 128 / 128 | 68.218267 | 1047.142285 | 55.096219 | 21.360602 | 35.254990 |
| 256 / 128 | 262.177265 | TIMEOUT | 197.794895 | 73.962256 | 126.192734 |
| 512 / 128 | 1034.683199 | TIMEOUT | 744.706282 | 272.249152 | 473.688842 |
| 1024 / 128 | TIMEOUT | TIMEOUT | TIMEOUT | 1040.594288 | 1829.749183 |
