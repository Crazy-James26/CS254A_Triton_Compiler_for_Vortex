# R10 findings

Status: COMPLETE. Forty-three compiler methods and9 matched pairs passed.
Independent final verification passed all45 selected T1/T2/T3 cells, six key
warmup/three-repeat groups, actual ELF encodings,15 regenerated input-hash sets,
full output sizes/hashes and independent tensor/DMA counts. All eight figures
are exported in PNG/PDF/SVG. The original proposal and plan remain byte identical.

The final small-probe gains are31.45% for the T1 GEMM128/256 geometric mean and
59.56% for T1 S128D128 (40187937->16253293cycles). All six other T2/T3 probe
cycles are unchanged. V1 missed the attention15% target at10.62%; V2 reached
27.37%; V3 paired FP16 copies reached59.56%. Each source/result/gate snapshot
is retained under experiments/snapshots/R10_v1/v2/v3. No threshold was lowered.

T1 S1024D128 now passes in763656182 timed SimX cycles,
1883.3seconds of worker wall time, with all1048576 outputs checked against a
float64 reference. Max abs error6.2312585e-5, NRMSE1.4549745e-4; the unchanged
criterion is0.003+0.003*abs(reference). Its earlier3600second timeout is retained,
with unknown original cycles. The new result is an actual full run, not scaling.

All1024 selected results:

| Workload | T1 cycles | T2 cycles | T3 cycles |
| --- | ---: | ---: | ---: |
| GEMM1024 | 404874013 | 224117717 | 262262507 |
| Attention S1024D64 | 532480304 | 416964137 | 517407598 |
| Attention S1024D128 | 763656182 | 692296489 | 726237901 |

Two scheduler preemptions are separate from program timeouts: V2-only diagnostic
656076 and final T1 S1024D64 task656120_39. Original logs and PREEMPTED records
are retained; both scratch areas were archived and retired. Normal retry656220
provides the final D64 result. Active jobs were not restarted. A failed archive
attempt656199 could not query compute-node localhost accounting; recovery used
terminal records captured on the login host. All three final storage audits pass
with no R6–R10 workspaces left; reusable node/report environments are preserved.

Remaining costs: T3 S1024D64 takes1.241x T2 cycles;
T3 S1024D128 takes1.049x T2. A source-level pipeline does not
establish useful overlap. Different selected key tiles and memory footprints
confound a pipeline-only attribution. T1 D128 also remains
1.103x T2 cycles despite the resolved deadline. Static spills,
LSU traces and DMA counts do not measure dynamic spills, DRAM bytes or utilization.

The combined75-cell report has66 PASS and9 retained historical T0/native
one-hour timeouts. Those baselines remain unavailable, not successful by proxy.
The requested five new rounds R6–R10 are complete; the next proposed matched-tile
T3 study is recorded in doc/R11_proposed_goal.md and has not been started.
