# Optimization rounds after P0–P6

The user requests at least five sequential rounds. The 2048 GEMM remains in the
historical dataset but is excluded from new acceptance sweeps. A timeout is not
a correctness pass. The same pinned single-core SimX configuration is retained.
Source and reports stay in home; builds and execution use c00–c05 scratch.

| Round | Goal | Acceptance | Status |
| --- | --- | --- | --- |
| R1 | Improve T1 operand layout and loop-carried storage. | Compare ordinary/packed loads and buffer reuse on matched GEMMs; verify masked and old-carry semantics; record counters and remaining cost. | COMPLETE |
| R2 | Tune T2 transfer depth and local reuse. | Sweep BK, validate multiple sizes and masks, compare against R1 and native; complete a 1024 GEMM with CPU verification and measured cycles. | COMPLETE |
| R3 | Implement T3 DXA double buffering in the compiler. | Genuine TTIR-driven prologue/steady-state/drain; verify odd/even/zero-trip and masked iterations; compare identical tiles against T2, retaining regressions. | COMPLETE |
| R4 | Optimize T3 and attention storage/layout. | Measure resource and cycle changes, tune scheduling/tiles within 16 KB; preserve FP16/FP32 precision and CPU checks; diagnose remaining bottlenecks. | COMPLETE |
| R5 | Tune WGMMA width, close 1024 coverage and consolidate variants. | Compare NRC8/16 at matched attention layouts; complete GEMM 1024 and attention S=1024 at D=64/128, plus S=512 intermediates; CPU-checked outputs and timed cycles required; rerun relevant regression and publish limitations. | COMPLETE |

Each completed round receives a report with implementation, matched measurements,
failures, remaining bottlenecks, and the revised next-round objective. These are
initial round goals; later mechanisms will follow evidence from preceding rounds.
Wall-clock budgets are scheduling limits, never reported as device speedups.
RTL and board validation remain separate from SimX timing claims.

Final gate: c00 job647766 completed the last T1 1024 control; report job650619
passed all forty selected timed/numerical measurements, binary/counter checks,
twelve figure files and the unchanged original delivery snapshot. See
[verification](../reports/optimization/verification.json) and
[the completed report](../reports/optimization/summary.md). Proposed R6 goals
are in [next optimization round](../docs/next_optimization_round.md); R6 has not
been implemented or measured.
