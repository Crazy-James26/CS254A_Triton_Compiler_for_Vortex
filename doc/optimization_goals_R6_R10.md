# Five additional optimization rounds: R6–R10

These are five new rounds requested after R1–R5 and the baseline completion runs.
All five rounds R6–R10 are accepted. Each objective was revised from the
preceding measurements; frozen goals, controls, rejected attempts and evidence
remain available. The next proposed goal is queued in doc/R11_proposed_goal.md.

BASELINE60 arrays655278/655301 and report655311 completed successfully.
All16 attempts and archives were verified:6 new PASS,10 TIMEOUT,65/75 total PASS.
Raw records and combined coverage were frozen before changing compiler code;
see reports/baseline60/freeze.json and findings.md.
A one-hour timeout remains missing performance evidence, never a correctness pass.

| Round | Optimization objective | Performance target | Status |
| --- | --- | --- | --- |
| R6 | Snapshot ABI/program IDs, specialize the known thread count and unroll ordinary-load copies. | At least15% lower geometric-mean T1 cycles on GEMM128/256 versus frozen controls; no more than5% matched T2/T3 regression. | COMPLETE:34.90% reduction,18 correctness checks and8 matched pairs accepted |
| R7 | Form eligible readonly T1 A fragments directly from masked global loads; retain safe fallbacks. | At least20% lower T1 cycle geometric mean versus R6 on128/256; no more than5% matched T2/T3 regression, identical tensor/DMA work. | COMPLETE:44.23% reduction,21 checks and8 matched pairs accepted |
| R8 | Cache shared row values in dead intermediates and elide redundant loop-yield copies within16KiB. | At least10% fewer T2 S128D128 cycles versus R7; no more than5% regression on the other seven controls; fixed tensor/DMA work. | COMPLETE:25.15% reduction,40 checks and8 matched pairs accepted |
| R9 | Fit T3 D128 full-output execution into16KiB and remove duplicated QK/softmax work. | Initially target25% fewer T3 D128 attention cycles versus R8, with full-output T2-equivalent tensor work. | COMPLETE:31.11% reduction,30 checks and8 matched pairs accepted |
| R10 | Tune and integrate the surviving improvements, using small cases to freeze policies before large tests. | Initially target a further10% geometric-mean cycle reduction on the measured bottleneck set, no more than5% regressions, and full1024 validation for the final selected implementations. | COMPLETE:31.45% T1 GEMM /59.56% T1 attention reduction;43 checks,9 pairs,45/45 final cells |

Each round must report its actual baseline, changed code, numerical checks,
matched tile/precision/hardware comparisons, cycle and instruction/LSU/TCU/DXA
counters, failures, remaining bottlenecks and the next objective. Performance
claims need completed timed SimX runs; source ordering and inferred large-case
cycles do not satisfy the gate. Rejected candidates remain recorded.

Keep hardware fixed: one simulated core,16 warps and16KiB local memory. Eight
requested host CPUs are independent of those hardware settings. Run through
Slurm on prepared c00–c05 nodes in this project's scratch; source and reports
remain in home. Use1200seconds for new small comparisons and3600seconds for
user-authorized retries of unsuccessful cases. Archive useful evidence before
cleaning retired scratch. Exclude2048 GEMM.

Correctness includes masked/tail cases, multiple3-D grid coordinates, input/output
aliasing, live observers, intervening writes and the pipeline's zero/odd/even-trip
cases where relevant. Never add no-alias assumptions for input pointees to make
argument promotion profitable. Preserve attention's FP16 probabilities/FP32 state.

R6 acceptance is recorded in reports/optimization_next/R6/acceptance.json.
Its findings identify increased spill/reload sites and remaining A staging.
R7 and R8 acceptances are in reports/optimization_next/R7/acceptance.json and
R8/acceptance.json; R9/R10 are also accepted. Final45-cell verification is in
reports/optimization_next/delivery_verification.json, with complete size tables
and current limits in reports/final_report.md. All nine selected1024 cells
passed. The combined75-cell table preserves9 older T0/native one-hour timeouts;
those are not relabelled as successful.
