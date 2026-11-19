# R8 goal — shared row state and loop-yield lifetimes

Status: COMPLETE (accepted R8v7:40 checks and8 matched pairs;25.15% target reduction).

R7 reduced T1 GEMM128/256 geometric-mean cycles44.23% versus R6; the six
T2/T3 controls were unchanged. Current T2 S128D128 takes20016857cycles and
16064local bytes. Its maximum-update expression is repeated by alpha, score
exponentials and loop yield; the generated loop also copies an already
materialized row result into another yield buffer.

Cache multiply-used rank-one FP32 max values, reusing a dead same-shape local
operand only when ownership/lifetime checks permit. Reuse stable typed local
yield values without an extra materialization, preserving parallel loop-copy
semantics. Keep fallbacks for live observers, carry aliases and memory pressure.
No hardware, precision, tensor work or DMA work changes.

The initial row-state change saved1.23%, below target. Subsequent attempts add
an opt-in bit-exact IEEE FP32-to-FP16 conversion to remove the runtime call and
its register-clobber costs. Validate every normal/subnormal half-bin midpoint,
sign, overflow and special values; compare NaN payload bits with the original
device conversion. Preserve the existing FP32 exponential and tolerance.
Three in-place B-packing variants failed the performance gate and remain
explicitly disabled in the selected candidate; their records are retained.

Performance target: at least10% fewer T2 attention S128D128 cycles versus R7
(<=18015171cycles), with no more than5% regression on each of the other seven
frozen controls. Local memory must stay within16384bytes. Record instructions,
LSU, local bytes, code size and rejected attempts; do not infer larger results.

Correctness: existing masked/alias/observer/pipeline checks, dead-input reuse and
live-input observer tests, loop-carried swaps and materialized temporary yields.
Run each device lifetime in a fresh process with eight requested CPUs on prepared
c00–c05 scratch, then archive and clean own intermediates. Small comparisons use
1200seconds; unsuccessful retries use the authorized3600seconds.

Controls: experiments/configs/R8_controls.json. After actual acceptance, diagnose
T3 D128 duplication/memory pressure and revise R9's goal. R10 and full final1024
validation remain required; T1 attention S1024D128 is still unresolved.
