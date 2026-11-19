# R10 goal — T1 transfers and final1024 validation

Status: COMPLETE (43 checks,9 matched pairs,45/45 final cells and independent delivery verification).

R9 accepted30 checks and8 matched pairs, reducing T3 S128D12831.11% to
15563543cycles with full BO128,16000bytes and T2-equivalent tensor work.
R10 is the fifth new round; R1–R5 do not count toward R6–R10.

For T1 GEMM, replace eligible single-halfword B reads with guarded aligned32-bit
pairs, preserving raw FP16 bits and the existing BlockMajor destination indices.
Reuse the rectangular full-tile/address-domain proof. Tail, odd-stride, unaligned
and unproved accesses retain separately masked scalar reads. No over-read,
probability precision, hardware or tensor/DMA work changes are permitted.

For T1 attention D128, use the proved outer-Q path from R9 to free4KiB and
evaluate BN16 with full BO128. Keep the original masks, causal interval and
FP16 probability/FP32 state. Preserve ordinary loads for T1, a serial DXA
schedule for T2 and an actual two-stage schedule for T3; report each explicitly.

Performance: at least10% lower T1 GEMM128/256 cycle geometric mean versus
1395460/10454988. At least15% lower T1 S128D128 cycles versus its freshly
measured pre-edit R10 control. Six other T2/T3 matched controls must regress
no more than5%. Controls are frozen in experiments/configs/R10_controls.json;
the additional T1 attention control is measured before compiler edits.

Correctness: masked/odd-stride/tail inputs, exact aliases, live observers,
intervening writes, pipeline zero/negative/bounded/odd/even trips, and full
CPU-checked outputs. Independently verify tensor/DMA formulas and archive hashes.
All local allocations must stay<=16384bytes on the same pinned hardware.

Completion also requires timed full-output checks for the final selected
T1/T2/T3 on GEMM64/128/256/512/1024 and attention S64/128/256/512/1024 at
D64/D128:45 cells. Exclude2048. In particular T1 S1024D128 must finish; a timeout
or extrapolated cycles does not pass. Publish these alongside retained T0/native
coverage, clearly preserving their old timeout statuses and provenance.

Run8CPU/1GiB allocations on prepared c00–c05 using only own scratch. New small
cases use1200seconds; failed/previously unsuccessful cases use the authorized
3600seconds. Source, reports and evidence stay in home. Archive useful output
before retiring only this project's completed intermediates. Document rejected
attempts and remaining limits. Do not complete the overall goal before this
round and the full final matrix are actually accepted.

Pre-edit T1 S128D128 control656033 passed at40187937cycles;
the15% attention target is<=34159746cycles.

R10v3 small probes accepted:43 checks,9 pairs; GEMM geometric-mean reduction
31.45%, attention40187937->16253293cycles (59.56%). Ordinary single-consumer
B loads form K-major directly, and guarded paired FP16 copies remove per-element
mask/copy overhead. All65536 half bit patterns and fallback cases passed.
The source is frozen atbd302af1536d6d996bbf413a13aabe4f9f115cc29708eec8ed29e66f7d4f9e68.
Final arrays656119/656120/656121/656122/656123 run45 cells on c04/c03/c02;
large cases had3600second deadlines. R10 stayed active until every cell was
verified; the final gate has now passed. Version2 probe656076 is a separate actual1024 diagnostic.

Final acceptance: reports/optimization_next/R10/acceptance.json and
reports/optimization_next/delivery_verification.json. All1024 T1/T2/T3 cells
finished with full CPU output checks. Reports/final_report.md contains all75
statuses, preserving9 historical T0/native timeouts. The queued next objective
is doc/R11_proposed_goal.md; no sixth optimization round has been launched.
