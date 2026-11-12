# P4 — DXA staging and synchronization

Status: COMPLETE. Jobs 645125 (12 isolated checks) and 645140 (matched sweep).

## Implemented

The compiler tracks symbolic polynomial addresses alongside TTIR expressions.
DXA requires a rank-two FP16 tile, zero padding, contiguous columns, row stride
equal to the column extent, and exactly the two rectangular upper bounds.
Tile origins must be nonnegative program IDs or loop inductions proven to start
at a nonnegative constant. A nonrectangular mask, unknown base or unproved
offset retains the ordinary LSU path. Runtime checks extents against the actual
physical buffer and rejects possible signed-index overflow.

Each accepted load receives a descriptor slot and local buffer. The host encodes
the pinned public DCR ABI from generated headers, rather than copying descriptor
constants from older prose. A uses RowMajor; an exclusively consumed B tile of
width eight uses BlockMajor (2 columns × 4 K elements per physical block). This
matches the WGMMA descriptor and removes the software B packing operation.
Other widths retain the existing packing path. Descriptors and acceptance or
rejection reasons are preserved in compiled metadata.

The loader warp registers one pending transaction and issues a four-lane
wgather-based DXA instruction. Every warp arrives and waits on CTA barrier 1.
WGMMA therefore observes completed local writes. Existing post-WGMMA CTA
barriers protect the staging buffer before the next loop iteration. This is
serial staging; there is no double buffering or claimed DXA/compute overlap.

## Verification

Job 644970 passed the first seven inherited checks, then encountered an upstream
SimX device-reopening failure before DXA-specific execution. c00 briefly resumed job 645072 before migration cancellation; its first ten
isolated cases passed, including 64³ T2 (205457 cycles, 256 DXA transfers).
The eleventh was interrupted by cancellation. Job 645125 repeats the full suite
on c03 after environment job 645123 reproduced native 64³ at 86043 cycles,
identical to c00. All 12 isolated checks passed.
The suite includes masked/unaligned edges, two K iterations, a full 64³ case,
and a nonrectangular FP16 mask that must decline DXA. Retired tensor micro-ops
and completed DXA transfer counts must match the tile expansion exactly.

## Results

All nine sweep runs passed, with the same seed-0 input hashes, source hash,
precision and hardware configuration. T1/T2 errors are identical for each pair.

| Shape (M,N,K) | T1 cycles | T2 cycles | T1/T2 | T1 LSU traces | T2 LSU traces |
| --- | ---: | ---: | ---: | ---: | ---: |
| 64,64,64 | 640643 | 205457 | 3.118 | 88832 | 41856 |
| 128,128,128 | 4923463 | 1437398 | 3.425 | 683008 | 302592 |
| 64,96,32 | 521305 | 190206 | 2.741 | 71808 | 37440 |
| 37,53,29 | 224234 | 82463 | 2.719 | 29470 | 15764 |

256³ T2 also passed: 10800014 cycles, 16384 DXA transfers, 1048576 retired
TCU micro-ops, maximum absolute error 1.846e-6. Its earlier P3 T1 result is
38548415 cycles, but the table uses only within-sweep pairs.

Device cycles and counters are per-launch deltas. LSU traces include local
and global instructions. DXA global reads count work-list spans; local writes
count banked-row beats, not bytes. Raw count units are retained; utilization
or overlap cannot be inferred from these counts alone. There is no evidence
of a small-shape slowdown in these four measured cases. Reducing LSU traces
by roughly half does not establish a corresponding reduction in DRAM traffic.

## Debugging evidence

At the eighth in-process device reopening in 644970, SimX printed
`unregistered cross-domain edge: dram-xbar ->` followed by 10,663,404,030 bytes
dominated by padding. The job was cancelled. The topology validator dereferences
module names through channel endpoints, so stale simulator topology during
reopening is the leading diagnosis; it is not yet a proven upstream root cause.
The workaround is isolated device processes, also used by the common runner.
Job 645124 losslessly compressed the stopped log to 46,531,832 bytes and
verified the SHA-256 after decompression before removing the redundant original. The upstream simulator source is unchanged.

## Remaining

P4 gate passed; proceed to P5 attention. T3 pipelining remains an optional,
unimplemented enhancement. Native descriptor programming cost is host time;
it is not mixed with simulated device cycles. The explicit compile-and-launch
interface and one device lifetime per worker remain runtime limitations.
