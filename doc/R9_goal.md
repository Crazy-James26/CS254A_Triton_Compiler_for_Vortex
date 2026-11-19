# R9 goal — full-output T3 attention within16KiB

Status: COMPLETE (30 checks and8 matched pairs accepted;31.11% target reduction).

R8 accepted40 checks and8 matched pairs. Target T2 S128D128 improved25.15%
(20016857->14982325cycles). T3 S128D128 now takes22592029cycles, still using
BO64: its two output tiles repeat QK and softmax, with1.5x full-output tensor work.

Defer a single-consumer outer FP16 A tile to masked direct fragments only when
all global writes are in a terminal top-level epilogue, with no writes inside
any loop. This removes Q staging without assuming input/output pointer disjointness.
Pipeline only the first proven loop DXA load (K) using two pinned banks; later
V loads remain serial at their original positions. K prefetch uses barrier1,
serial V uses barrier2; syncthreads retains barrier0. NUM_BARRIERS=8 permits both.
Keep the existing K-major compute/refill synchronization and raw FP16 mapping.
No kernel-name dispatch, hardware change or altered probability precision.

Target: T3 S128D128 BO128<=16944021cycles (at least25% below R8's22592029).
Seven other matched cases must stay within5% of their frozen R8 controls.
Full-output TCU work must equal T2's1179648 uops. With direct Q, two descriptors
must issue exactly two transfers per key tile; expected DXA totals are updated
independently from query/key/output tile counts, never copied from observations.
Measured shared memory must stay<=16384bytes. T3 must retain an actual staged K
loop; a serial fallback does not satisfy this goal.

Checks: original masked/alias/observer probes, outer-Q direct-tail/observer/write
fallbacks, and zero/negative/bounded/odd/even/tail pipeline trips. Verify distinct
barrier slots in generated code and measure actual TCU/DXA counters and full CPU
outputs. Controls are in experiments/configs/R9_controls.json. Run8 CPU jobs on
prepared c00–c05 own scratch; source/reports stay in home, archive before cleanup.
Use1200seconds, with authorized3600second retries for unsuccessful cases.

R10 and full final1024 coverage remain required. T1 S1024D128 is unresolved.
After R9 acceptance, diagnose remaining T1 staging/tiling and set R10's measured
performance and full-coverage goals. Do not infer large-case cycles.
