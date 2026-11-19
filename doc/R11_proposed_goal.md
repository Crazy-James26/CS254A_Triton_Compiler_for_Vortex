# Proposed next goal — matched-tile T3 scheduling

Status: QUEUED, not started. The requested five new rounds R6–R10 are complete.
This records the next research objective; it does not launch another round.

Measured problem: T3 D64 uses BN8 while T2 uses BN32. At S128, T3 takes
10605516cycles versus T29696308; at S1024, T3 takes
517407598 versus416964137. Pipeline presence therefore cannot
be interpreted as a speedup or isolated overlap effect.

Hypothesis: use readonly outer Q, BN16/BO64/NRC16 and first-load-only K
pipelining to reduce iteration/state/barrier costs within16KiB. Compare it with
serial DXA using the same tile, Q path, arithmetic and layout. Preserve distinct
K/V barrier IDs and real next-iteration prefetch. Do not attribute improvements
to overlap until existing counters or a validated trace establish the interval.
Keep utilization/overlap null when no valid denominator is available.

Initial performance targets: reduce T3 D64 cycles by at least15% on both S128
(<= 9014688) and S1024 (<= 439796458), with no more than5%
regression on frozen T1/T2 and D128 controls. Require an actual completed full
output for S1024, identical hardware/precision/inputs, and independent tensor/
DMA formulas. Establish matched-tile controls before any new optimization edit.

Correctness: masked/odd/tail inputs, exact aliases, observers, writes that force
fallback, zero/negative/bounded/odd/even pipeline trips and all outputs. Keep
RV32/warp4/16KiB and the pinned interface fixed. Continue8CPU simulations on
prepared c00–c05 own scratch, archive before cleanup, and preserve every failed
or timed-out attempt. Cross-configuration portability and best fused native
attention remain separate unverified questions.
