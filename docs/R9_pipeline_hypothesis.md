# Queued R9 hypothesis — revise after R8

No implementation or performance claim. Current T3 D128 splits BO64, duplicating
QK/softmax work. Full BO128 with all current K/V double buffers exceeds16KiB.
A possible full-output design is direct readonly outer-Q fragments plus a
pipeline of the first DXA load (K), with V issued serially later in the loop.

Memory estimate for BN8,D128,BO128: output8192 + two K banks4096 + serial V2048
=14336bytes before intermediates. Removing the staged Q4096bytes may leave enough
room for the current roughly1.7KiB intermediates, unlike four K/V banks. Exact
allocator measurements and correctness are required. This keeps a real two-stage
K pipeline; it must not silently relabel a serial T2 schedule as T3.

Outer Q deferral needs a new legality proof. A conservative generic region has
all global loads/dots/loops before a terminal store epilogue, and NO global
stores inside any loop. Mere first-store-after-last-dot text order is insufficient:
a store after dot inside a loop can change Q before later iterations. Analyze
scope/nesting. Restrict a load to one dot-A SSA consumer and preserve observers.
Do not use kernel names. The new outer-query path would bypass its DXA load but
keep K/V descriptors; do not pretend the old three-descriptor count still holds.
Use the existing masked/raw FP16 fragment mapping and full-tile alignment guard.

First-load-only pipelining can be a generic explicit option: the first proven
DXA load in a staged loop gets two pinned banks and next-iteration prefetch;
later loads use the serial DXA path at their original locations. Check two
concurrent barrier objects against pinned vx_barrier.h and descriptor/TCU
ordering rules. Keep the K-major refill synchronization. Validate empty, bounded,
odd/even and tail trips. Two descriptors still issue two transfers per key tile;
query transfers disappear only with proven direct Q. Worker counter expectations
must follow the actual schedule, with independent formula-based checks.

For full BO128, expected tensor work should match T2 full output, unlike the
BO64 split's1.5x tensor work. Target initially25% fewer T3 D128 cycles, but revise
from R8's actual memory and timing results before activating this round. Keep
all hardware/precision fixed and final1024 tests mandatory.

Pinned barrier audit: vx_barrier.h packs an explicit id, not an allocated unique
id. Current serial dxa_load emits ready(1), and pipeline_schedule also uses id1.
First-load-only overlap therefore MUST use distinct slots: keep K-prefetch id1
and assign serial V id2 (CTA-local packed ids). Check the configured barrier
capacity and retain syncthreads' separate slot. Merely creating two C++ objects
with id1 would alias their phases/expect_tx counts and is incorrect.
