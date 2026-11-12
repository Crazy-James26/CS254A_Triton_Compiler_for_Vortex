# Implementation log

## IR-001 — Project bootstrap and P0 audit

Objective: preserve the supplied proposal/plan and establish phase gates before
changing compiler code.

Hypothesis: the existing Vortex v3.0 source and LLVM 20 tools can seed an isolated
project environment without inheriting coursework modifications.

Files: original documents in doc/, AGENTS.md, README.md, doc/goals.md, phase report.

Implementation: copied both attachments without editing; compared bytes and
SHA-256. Created independent goals for P0–P6 and activated the sequential project
goal. Inspected existing Vortex VERSION, build rules, ABI flags, and agent guide.

Validation: existing Vortex HEAD is 942e381aadd9660128470dc5c0d18ad27d7e0a4b;
VERSION reports Vortex 3.0 / toolchain v3.0.1. Existing sgemm sources are modified,
so they are unsuitable as an unchanged upstream baseline. Direct SSH to c00 was
refused by pam_slurm_adopt because this project has no allocation there. A Slurm
query succeeded with network access; other active jobs belong to other projects.

Results: original documents preserved. P0 is in progress; no kernel test has run.

Next action: create a clean pinned source copy; obtain a separate allocation;
build and test on scratch, recording commands, versions, failures, and results.

## IR-002 — Pinned environment, frontend verification, build recovery

Objective: verify real tool versions and reproduce P0 on compute scratch.

Hypothesis: pinned clean source plus existing shared tool installations suffice;
the LLVM versions must communicate across a file boundary rather than a C++ ABI.

Files: scripts/p0*.{py,slurm}, host_env.sh, environment.lock,
architecture_audit.md, design_decisions.md; clean upstream copies in external/.

Implementation: allocated separate c00 jobs (4 CPU/8GB native, 1 CPU/2GB
frontend). Staged source into project scratch; logs remain in home. Triton 3.3.1
uses LLVM 21.0.0git whereas installed Vortex LLVM is 20.1.8/a81a5957. Added a
source-to-TTIR probe with no GPU execution. Audited launch/ABI/tensor/DXA/barriers
and found newer BlockMajor DXA support than the design prose describes.

Validation/results:

- 643899: dependency build FAIL, missing boost/serialization/vector.hpp in the
  compute image; Ramulator finished but cocogfx could not compile. Raw build log
  and manifest retained. Located pinned shared Boost 1.82.0 and libpng 1.6.39;
  host_env.sh exposes their include/library paths for retry.
- 643911: frontend probe FAIL, missing constexpr slot in ASTSource signature.
  Inspected pinned ast_to_ttir; include BLOCK='constexpr' in the signature.
- 643917: frontend probe PASS after correction. Genuine tt.get_program_id,
  tt.make_range, masked tt.load/tt.store emitted; TTIR and package freeze retained.
  This validates the frontend only, not a Vortex backend.
- Initial Slurm submission rejected a six-node required list with nodes=1;
  select a single node for each allocation instead. No allocation was created
  by the rejected request.

Next action: recover native builds with explicit dependency paths; inspect ELF
and emitted instructions, repeat native runs, save resolved config, then assess
the P0 gate. No later phase has started.

## IR-003 — P0 gate passed

Objective: complete ordinary/tensor native checks and repeatability without
changing upstream behavior.

Implementation: selected system GCC 11.4 for the simulator; preserved compiler
warning checks and upstream source. Added repeatability/ELF audit and JSONL
collation, complete resolved hardware configurations and source bootstrap recipe.

Validation: c00 jobs 643930 and 643934. Both ordinary and WGMMA/DXA 64³ tests
passed initial execution and two repetitions. Ordinary: 336912 instructions,
798766 cycles; tensor: 58688 instructions, 86043 cycles. Repeated cycles agreed
exactly. No speedup comparison because precisions/configurations differ. ELF32
kernel aliases verified. Frontend probe passed in job 643917.

Results: P0 COMPLETE; P1 IN_PROGRESS. The raw logs, command manifests, ELF/dumps,
configuration hashes, original failures and JSONL records are saved in home.
Removed 165MB of the failed-first-frontend job's unused wheel cache, retaining
its installed environment for P1. Source and reports remain in home.

Analysis: LLVM version separation and BlockMajor operand layout are explicit
P2/P3 constraints. P0 host dependency products were reused across compiler
retries; prepare a fresh pinned-environment build for final baseline measurements.

Next action: deterministic CPU GEMM/causal attention references, numerical
metrics, the 16-case manifest and unified native baseline runner. Native
attention is a required P1 implementation task, not assumed to exist upstream.

## IR-004 — P1 functional baselines and common-input validation

Objective: compare actual Vortex output against independent high-precision
references from identical FP16 inputs, including native causal attention.

Implementation: float64 CPU references, deterministic FP16 inputs and manifests;
upstream WGMMA/DXA device kernel with a common host driver; three device kernels
for unfused QK/softmax/PV; case runner with timeout, resume, JSONL, metrics and
failure artifacts. Source/host code lives in home, builds and temporary data in
the project's c00 scratch. No CUDA/PyTorch GPU execution is used.

Validation: job 643960. Five reference tests passed. Common-input GEMM 64³
passed (86043 cycles, max abs error 3.50e-7). Attention B=1/H=8/S=64/D=64 passed
(initially reported 93029313 cycles; counter sum withdrawn in IR-006,
174.9s native-process wall time, max abs
error 5.14e-8, NRMSE 9.09e-8). Raw output/log/record retained. Attention is a
scalar functional baseline, with FP16 input and FP32 scores/probabilities.

Failure: after recording attention PASS, the initial runner's work.rmdir failed
because the simulator left an additional working file. The cleanup now checks
for remaining files; it only deletes known reproducible I/O. This was a batch
cleanup failure, not numerical or device failure. Prior records remain intact.

Analysis: native scalar attention is much slower than GEMM; softmax and FP16
conversions are substantial work in this simulator. Do not assume a 45-second
sweep timeout proves a functional failure. Preserve TIMEOUT and use adequate
timeouts for correctness. Concurrent independent small tests fit within the
four allocated CPUs; exact command/results remain separate.

Next action: complete zeros/structured/constant and multiple seeds, full shape
status sweep, unmodified upstream GEMM 64/128/256, build provenance and runner
timeout/resume checks. P1 remains in progress.

Commits: P0 d2c7dd8; initial P1 1a64d9b. Later records identify further commits.

## IR-005 — Tensor attention baseline and runner checks

Objective: retain the simple attention correctness baseline while also reusing
native GEMM/tensor interfaces for attention, as required by P1.

Hypothesis: QK/PV through the pinned WGMMA/DXA kernel removes repeated scalar
FP16 conversions; software expf may remain the dominant cost. Test this rather
than treating scalar attention as a strong tensor-performance baseline.

Files: baselines/vortex_native/session.h and attention_tcu/; baseline runner
implementation selection, precision/layout fields and binary fingerprints;
tests/baselines/test_runner.py; p1_attention_tcu.slurm.

Implementation: extracted the existing native session code into a shared header.
The tensor-attention adapter transposes K on device, runs the unchanged GEMM
body per head for QK, applies causal stable softmax on device, converts normalized
P to FP16, then reuses GEMM for PV. Every transpose/GEMM/softmax launch contributes
to device cycles. Input remains BHSD; scores/softmax accumulation are FP32;
probabilities are FP16 for TCU input. This intermediate precision is explicit
and must match the eventual compiler comparison. The original scalar baseline
keeps FP32 probabilities and remains separately identified.

Validation: c00 job 643974 has passed random seeds 0/1, zeros and structured
inputs for both scalar attention and GEMM so far; constant inputs are running.
Nine reference/runner tests passed, including subprocess-tree termination on
timeout, failure-vs-timeout status, invalid measurement rejection and mismatched
precision/input/hardware comparisons. Tensor-attention validation is submitted
as job 644005 and is not yet claimed successful.

Analysis: original scalar attention stage cycles are QK 17176182, softmax
32564615, PV 43288516. The disassembly contains expf, __extendhfsf2, __adddf3 and
__muldf3. These establish software helper use, but do not by themselves measure
the fraction of cycles spent inside each helper. Preserve this limitation.

Correction: these three logged cycle values are cumulative snapshots, not
individual stage durations; IR-006 corrects their interpretation.

Next action: validate tensor attention; finish input-pattern checks; collate the
full fixed-shape sweep without converting timeouts to failures or zero cycles.

## IR-006 — Correct cumulative counter accounting

Objective: remove double counting before treating native attention numbers as
performance evidence.

Diagnosis: the initial reading stopped at ProcessorImpl::run/reset. Reading
Core::reset shows perf_stats_ deliberately survives kernel launches. Consecutive
tensor GEMM stages also increased the snapshots by approximately 87029 each,
directly exposing the mistake. The counter API reports running totals.

Implementation: bracket launches with MPM reads and add deltas, record delta and
total in each stage log. Build new host binaries in separate v2 directories to
avoid replacing binaries in active simulations. Preserve a source snapshot,
build log and binary hashes in an artifact registry. Old results remain in raw
JSONL; append measurement_correction records with supersedes_run_id and make
summary readers resolve replacements. Old aggregate instruction totals are
unrecoverable and become null. Recovered cycle totals use the final cumulative
snapshot since device creation; they are not represented as new runs.

For the first scalar attention run, cumulative snapshots were 17176182,
32564615 and 43288516, so stage deltas are 17176182, 15388433 and 10723901;
the total is 43288516, not 93029313. Correctness/error metrics remain valid.

Validation: job 644015 builds corrected drivers and runs two identical GEMM
launches to test that per-stage counts stay comparable and sum to the cumulative
total, then reruns common-input GEMM and tensor attention. Pending at this entry.

Next action: review the counter-contract evidence and complete the P1 gate.

## IR-007 — P1 gate review

Objective: verify the corrected measurement path before beginning compiler work.

Validation: 644015 passed a two-launch native GEMM counter contract (86043,
86039; total 172082) and fresh GEMM/tensor-attention correctness. Tensor attention
measured 17377722 cycles / 14845624 retired instructions, agreeing with the total
recovered from its original cumulative snapshots. The scalar baseline passed
random seeds 0/1 and zeros/structured/constant. The final reference/runner suite
passed all ten tests, including correction-aware raw-data preservation.

Results: P1 gate COMPLETE, P2 IN_PROGRESS. The 16 primary shapes are frozen and
callable; 64/128/256 GEMM pass and large short-budget cases are explicitly TIMEOUT.
Scan 643982 continues with bounded attention cases and unchanged upstream GEMM
runs. The plan allows these large runs to continue while compiler work starts;
P6 must complete their coverage and final measurement requirements.

Next action: inspect the pinned Triton backend/IR APIs, define the minimal kernel
ABI and SIMT mapping, implement real source-to-Vortex copy/vector-add first.

## IR-008 — Initial true Triton compiler path

Objective: implement source-to-Vortex compilation with a real external backend,
rather than treating native kernels as compiled Triton output.

Implementation: target/options/stage registration; version-pinned TTIR parsing
and cooperative SIMT C++ emission; Vortex LLVM 20 subprocess pipeline including
startup discovery, bare-metal link and vxbin packing; ctypes v2 runtime driver.
Initial tests use genuine @triton.jit copy, vector-add, affine, 3D grid/masking
and a masked 19×13 by 13×11 GEMM. TTIR pure expressions stay symbolic; only
loads/dot results use local storage. This direct TTIR route has no TTGIR stage.

Validation: first job 644061 registered the target and generated C++ for all
six kernels. All stopped during C++ compilation with signed/unsigned comparison
diagnostics. P2 remains IN_PROGRESS, and no device-execution claim is made.

Diagnosis/next action: preserve TTIR's typed signed comparisons through deferred
C++ expressions and explicit wrapping integer arithmetic, then retry in ordered
fail-fast tests. Preserve failed sources/commands/cache output from scratch.

## IR-009 — P2 execution and gate passed

Objective: validate the real compiler path, ABI, masks and grid mapping.

Changes: preserve signed i32 representations and use unsigned arithmetic for
wrap; emit only required literal helpers; distinguish already-typed storage from
expressions so integer loads remain assignable. Respect FP contraction options
and unsigned extension semantics. Reproduction script installs the plugin only
in the project scratch environment and archives earlier generated artifacts.

Validation: 644067 failed on unused literal helpers; 644072 passed six genuine
Triton execution tests. 644081 passed those six but exposed lvalue-cast errors in
the new integer wrap test. 644085 passed all seven tests in 6.339s, including
copy, vector-add, in-place affine, zero mask, 3D grid, masked 19×13×11 GEMM and
i32 overflow. No handwritten device kernel or CUDA execution substitutes for
the generated code. All compiler-stage artifacts are retained; no TTGIR is
generated in this direct TTIR-to-C++ route.

Results: P2 gate COMPLETE, P3 IN_PROGRESS. A final P2 archival rerun adds full
version/input/configuration provenance to each record. P1's bounded sweep also
finished; unchanged upstream GEMM 64/128/256 passed with 86043/639597/4967929
cycles, and all 16 primary shapes have explicit statuses.

Next action: add loop-carried tile semantics and WGMMA lowering, verify emitted
tensor instructions, then run the six full GEMM sizes and masked boundary cases.

P2 final provenance rerun 644140: all seven PASS in 6.491s. Device cycles are
1614 (copy), 2795 (add), 1702 (in-place affine), 1441 (empty mask), 7238 (3D
grid), 191444 (masked small SIMT GEMM), 2099 (integer wrap). GEMM max abs error
is 8.20e-8; other outputs match exactly. Input/version/config hashes are stored.

## IR-010 — Loops, WGMMA and counter interpretation

Objective: map actual tl.dot to tensor instructions and support multi-K-tile GEMM.

Implementation: read the pinned loop TTIR and native fragment load/store layout;
add scf.for carries/yields and a tensor-dot path with four-warp CTAs, row-major A,
block-major B and n-major FP32 accumulators. Emit WGMMA via the existing device
intrinsic, decode ELF instructions, and read TCU CSR deltas alongside cycles.
Retired old compiler work is checksum-archived before scratch removal; 7 jobs /
4617050 bytes were cleaned without removing the live environment/native builds.

Validation: 644480 stopped on an unnecessary lane declaration for constant C;
corrected emission without suppressing warnings. 644540 passed ordinary tests,
single-tile WGMMA and SIMT loop checks, plus numerical masked-loop WGMMA, but its
count assertion expected 64 macro instructions while the CSR returned 1024 uops.
Reading Core::commit and the pinned geometry establishes 2×4×2=16 uops per warp
WGMMA. Adjust the analytical model/name, retaining the failed hypothesis and raw
count; this does not alter a golden baseline or widen a tolerance.

Next action: confirm the revised counter check and 64³ kernel, then freeze the
implementation for the six-size T1 sweep and document traffic/performance limits.

## IR-011 — Verified tensor execution and common runner integration

Objective: freeze a correct T1 implementation for all requested GEMM sizes.

Validation: job 644625 passed ten tests in 15.379s. ELF encodings identify FP16
input/FP32 output WGMMA; the masked-loop counter matches 1024 retired TCU uops.
The 64³ case reports 640643 cycles, 599104 retired traces, 16384 TCU uops and
2432 shared bytes/CTA. On the matched 19×31×11 test, T0 took 381653 cycles and
T1 47202. The counter model is m_steps×n_steps×k_steps=2×4×2 uops per warp MMA.

Changes: integrate compiler workers into the existing fixed-input runner, rather
than a separate benchmark definition. Each worker archives compiler stages,
verifies binary/dynamic tensor use, and returns actual Vortex output to the same
CPU comparison. Kernel cycles, compiler API time, runtime wall time and complete
process wall time remain separate. The parent enforces case timeout and kills
the entire worker group; partial compile artifacts/results survive timeouts.

Analysis: the initial T1 uses local-memory carry/yield copies and per-dot staging.
It is correct but has substantial non-tensor overhead. Final comparisons must
use matched input hashes/configuration/precision; no comparison to a different
seed/precision is promoted as a performance claim.

Next action: sweep 64/128/256 with sufficient deadlines, 512/1024/2048 with
explicit bounded statuses, plus both rectangular probes. Keep backend source
fixed during this sweep; P4 starts after the P3 gate.

## IR-012 — P3 gate passed

Job 644674 completed all six main GEMM sizes plus two rectangles. 64/128/256
passed with 640643 / 4923463 / 38548415 cycles and max abs errors 3.50e-7 /
8.12e-7 / 1.85e-6. Both aligned and masked rectangles passed. The three large
cases are explicit 60s TIMEOUT records. Compiler stages, FP16/FP32 WGMMA encodings
and expected expanded TCU counts are preserved; gemm_t1.csv lists every case.

P3 COMPLETE, P4 IN_PROGRESS. Next: recognize only proven rectangular affine loads,
program physical-address DXA descriptors, use transaction barriers, and compare
against the unchanged T1 with identical seeds, precision and hardware.

## IR-013 — Conservative DXA recognition and isolated device workers

Implement symbolic rectangular-mask/address proofs, physical-buffer descriptors,
RowMajor A / BlockMajor B, transaction barriers and exact dynamic DXA counts.
Nonrectangular or unproved loads retain LSU. SimX job 644970 passed seven checks
before device-reopen topology diagnostics expanded to 10.66 GB. Cancelled the
job; retain the raw stream losslessly with checksum verification. Isolate each
device test and explicitly reject repeated device lifetimes in the Python
driver. A stale endpoint during upstream teardown is suspected, not established.

c00 became unavailable while completing allocations. Migrate only this project's
work to c03, rebuilding the same pins/configuration in node-local scratch and
requiring a native tensor/DXA smoke before compiler tests. No other workload was
changed. Jobs 645123/645125/645140 cover the replacement environment, 12 isolated
checks and matched T1/T2 sweep, respectively. Results pending.

Environment 645123 passed on c03, reproducing the native 64³ tensor/DXA result
at exactly 86043 cycles. Compression 645124 verified a 46,531,832-byte gzip
against the original 10,663,404,030-byte stream (SHA-256 in its manifest).
A queue transition allowed 645072 to run before migration cancellation: ten
isolated cases passed, and the eleventh was cancelled. Retain those records;
645125 is the complete-suite replacement.

## IR-014 — P4 gate passed

645125 passed all 12 isolated checks. 645140 passed four strictly matched T1/T2
shape pairs and 256³ T2. 64³ improved from 640643 to 205457 cycles; 128³ from
4923463 to 1437398; both rectangles also improved. LSU retired traces fell by
roughly half. This serial implementation makes no overlap/utilization claim.
256³ T2 reports 10800014 cycles and 1.846e-6 max absolute error. Complete
descriptor/barrier/debugging analysis is in P4_dxa.md. P4 COMPLETE; P5 begins
with a real streaming causal attention source and reductions/exp support.

## IR-015 — Real streaming attention, local reuse and measured exp approximation

Frontend 645367 exposed maxnum/add reduction regions and three loop carries.
Implement those regions and FP32 exp, preserving causal/head/tail semantics.
645399 passed minimal SIMT/tensor but its larger case hit the runtime deadline.
Materialize shared exp values: all five checks in 645450 pass. Then add opt-in
dot-input recycling constrained by SSA uses and loop depth, pointwise in-place
accumulator updates and redundant-yield elimination. Full-output D=128 occupies
16192 bytes and passes in 645527, avoiding fourfold QK recomputation.

An optional degree-eight FP32 exp path avoids costly RV32 libm. 645545 measured
at most 1 ULP across 20009 device samples and passed both attention dimensions
without changing tolerance. Preserve the libm/default path and all three attention
configurations. S=17/H=2/D=128 drops from 12660590 (split32/libm) to 3438539
(full/libm) to 1103375 cycles (full/FP32 exp). The initial math invocation 645537
incorrectly collected imported device tests together and hit the lifetime guard;
repair test imports/selection, retaining its failures. See P5_attention.md.

## IR-016 — Frozen ten-case attention sweeps

Commit 9bf4f0f freezes the implementation for T2 array 645551 and T0 array
645552. Both S=64 T2 dimensions pass: 9150347 / 14848064 cycles, with max
absolute errors below 6.11e-5. Native build 645553 succeeded; its subsequent
unit discovery lacked the project import path from scratch. 645557 repaired
the invocation and passed all ten reference/runner tests; 645558 runs the
matched native tensor cases. No backend or benchmark source changes during
these sweeps. The cleanup script now uses squeue's numeric %A (not array display
%i) to protect every active array task and also handles retired phase-sweep dirs.

## IR-017 — P5 explicit-status gate passed

645570 regenerated all ten T0/T2/native attention statuses and four matched
passing pairs. T2 passes S=64/128 at both D=64/128; six large probes time out.
T0 passes S=64/D=64 at 148339878 cycles. Native/T2 speedups are 1.899/1.261×
at S=64 and 2.007/1.352× at S=128. Numerical verification of all ten remains an
unmet target, stated explicitly. P5 COMPLETE under its specified status gate;
P6 will extend selected deadlines and finish reproducible evaluation/reporting.

## IR-018 — Repeated measurements and bounded scaling

P6 verifies native/T2 GEMM through 512, repeats key 64-sized cases with identical
cycles, and passes final compiler/attention/carry-observer regressions. BK8/16/32/64
all pass with constant tensor work. BK64 plus local reuse takes 100803 cycles
versus default T2 205457 and native 86043; keep the tuned ablation separate.
T2 attention S=256 at both dimensions passes in 645882 after retaining three
preempted attempts. Pending normal-QOS retries hit the user's memory quota;
resubmit only our jobs on available low-QOS resources. No unrelated job changed.

Eight figures and complete sixteen-case status tables regenerate from JSONL.
Draft plotting 645957 succeeded and was visually inspected. Missing metrics
remain null. Native extended attention and RTL are pending; build failures and
transparent overrides are recorded in P6_evaluation.md. Lint warnings stay visible.
Actual environment captures cover c00/c03/c04.

## IR-019 — Final delivery verified

The final snapshot has sixteen primary T2 statuses: ten PASS and six TIMEOUT.
Native/T2 S=256/D=64 passes at 243929836/114850593 cycles (2.124×); native
D=128 hits its 1800s deadline while T2 passes at 183747129 cycles. All missing
measurements remain null. No numerical pass is claimed for the larger timeouts.

RTL did not execute. Four generated LSU temporaries required a reviewed zero
extension; 4100 independent bit selections validated that repair. The model then
failed on additional generated FPU DPI array-bounds errors. Bounds checks were
retained and all six failed setup/build stages were recorded with raw logs.
This is a tool/model-validation limit, not an RTL or FPGA performance result.

646169 regenerated eight plot types in PNG/PDF/SVG plus coverage, FLOPs/cycle,
matched speedups and tile tables. 646180 independently passed artifact/data/link
checks, all sixteen statuses, fourteen matched comparisons, tensor/DXA counts,
ELF formats and byte-identical original documents. Key repeated cycles agree
exactly. Retired scratch on c00/c03/c04 was checksum-archived and cleaned;
reusable environments and raw evidence remain. P0–P6 acceptance gates COMPLETE.

## OPT-R1 — T1 layout and carried storage

Completed job 646552: twelve benchmark cases plus the old-carry observer pass.
TTIR loads used only as N=8 dot B operands can now pack directly into WGMMA's
block-major layout. Exposed existing proven local reuse to the common runner;
tuning is included in the resume key, command and experiment record. Measured
cycle reduction is 21.8–22.4% at 64/128/256, with 2432→1280 local bytes. R2 now
focuses on DXA depth, jointly with reuse, and full 1024 execution. See
reports/optimization/R1.md and doc/optimization_goals.md. User confirmed at least
five rounds; 2048 GEMM is no longer required, historical evidence is preserved.

## OPT-R2 — T2 depth and full 1024 execution

Job 646565 passed fifteen T2 tuning cases, two T1 controls, and full GEMM1024.
BK64 selected using 256³ only; 1024 passes at 232457396 cycles, 1080.123s host,
max abs 9.6763e-6. The 90s deadline was inadequate. Native/T1 1024 controls
continue separately as 1-core jobs; c00 native had a missing node-local binary
and was retried on c04. R3 now targets true compiler-generated double buffering.

## OPT-R3 — Compiler-generated two-stage DXA

Seven isolated device checks and nine GEMM comparisons passed (646675/646687,
646688–646690). Includes empty/negative bounds, bounded and odd/even loops,
and masked tails. First four jobs failed at missing log directory creation;
fixed parents=True and reran. T3 uses two reserved banks per affine load,
prologue, guarded prefetch, transaction barrier and reader-completion barrier.
Nested loops/global stores are rejected. T3 is slower than matched T2 at tested
depths; R4 targets excess readonly synchronization and attention layout.

## OPT-R4 — Readonly synchronization and K-major attention

67 passing checks/runs; two retained initial SimX aborts. Added typed transpose
views, strided K-major WGMMA and DXA KMajor V layout. Restored K-major microtile
synchronization after buffer-miss failures; all ten layout checks then passed.
Block-major barrier elision has mixed results: T3 BK64 256³ improves 5.2%, while
best T2 remains R2's conservative setting. S128D128 T2 falls from 50.45M to
21.78M cycles. T3 D128 must split output and repeats QK/softmax. R5 will test
NRC16, select using S128, and complete large CPU-verified runs in parallel.

## OPT-R5 — Width tuning, alias guard, and large-case closure (in progress)

NRC16 lowering passes FP16/FP32 flag decoding and unchanged dynamic TCU work.
S128 selects NRC16 for T2 D64/D128 and T3 D128, NRC8 for T3 D64. Choices were
frozen before S256/512/1024 evaluation; see R5_selection.json. T3 GEMM1024 passes
at 253874273 cycles; tuned T2 remains faster at 232457396 versus native354166373.

An observer regression exposed premature reuse through a transposed view whose
source had another consumer. Restrict ownership transfer to single-use sources;
other transposes retain the copy path. The regression and full related checks
pass after repair. Both attention paths generate byte-identical C++/ELF before
and after the guard (view_guard_equivalence.json). Large running kernels are
unchanged. Failed pre-fix numerical evidence is retained.

Moved the T1 1024 control from c00 to c04 after identical C++/ELF checks and a
99.6s c04 256³ timing. Stopped only own duplicate job646660; recorded CANCELLED,
not TIMEOUT. Replacement646922 continues. New default sweeps exclude retired
2048; the original case and historical P0-P6 dataset remain available. Original
raw snapshot SHA256 matches the prior final manifest exactly.

### R5 scheduling recovery

Jobs646859/646860/646861 were PREEMPTED at S1024 after their S256/S512 checks
passed. Recorded interruption with null cycles and retained partial compiled
artifacts. Normal-QOS retries647526–647528 were blocked by QOSMaxMemoryPerUser;
cancelled only these own pending jobs. Distribute retries to c00 and retain a
c04 copy of the longest T3 D128 case. Stop the redundant copy after a complete
CPU-checked result. Other projects and their allocations remain untouched.

### Home quota incident and second T1 preemption

c04 job647767 was preempted after 98 minutes; the c00 copy647766 continues.
Home reached its 2048 GiB hard quota during this period. A failed write left an
empty interruption result; after recovery it was replaced with the correct
PREEMPTED record. The user requested a home-storage audit. The Triton project
is 574 MiB; the main external locations were the approximately 692 GiB c00
scratch archive and hundreds of GiB of Git temporary garbage/checkpoints in
FlexLLM_Hetero_SpecDec. See reports/storage_audit_20261112.md. No other project's
files/jobs were changed here. A concurrent operation released roughly 211 GiB.
Only this project's retired cache copies were hash-checked and compressed
(97632594 -> 22135904 bytes); archive_storage.json records the recoverable tar
files and final verification checks their hashes.

### R5 final acceptance — complete

c00 job647766 passed T1 GEMM1024 at 1839374799 SimX cycles, 10158.093 simulator
host seconds, max absolute error 9.6763e-6 and NRMSE 2.9161e-7. The batch accumulated
02:49:17 CPU over 02:49:21 elapsed. Its 67108864 tensor micro-ops match T2/T3,
with zero DXA transfers. T1 still retires 1661108288 instructions and 189071360
LSU traces, motivating the proposed next round.

Dependent report job650619 completed 0:0 in 7s: all 40 selected measurements pass,
actual binary formats/counters and local-memory bounds pass, four figures were
regenerated in 3 formats and visually inspected. Original P0–P6 verification
also passes. Snapshot R1_R5_results.jsonl SHA256 is
fc4c74ae973adbb4e755d166a2eb3dcad33a40d519d39769c7ff60bc794481cf.
All five round goals are COMPLETE. Proposed R6 targets T1/T2 overhead and T3
full-output attention within 16 KiB; it has not been implemented or measured.
Final c00 R2 cleanup submitted as 651372; earlier cleanup 650622/650623/650625
completed successfully. No other project's allocation or files were changed.

Cleanup651372 completed0:0 and archived the final retired c00 T1 workspace.
The final local-link/snapshot check passed; no Triton allocations remain.
Home was609/2048GiB at the last check after concurrent external cleanup.

## Full size/baseline coverage disclosure

The user requested every size and asked why naive and T1 were absent. Added a
combined coverage report from the unchanged original and optimization datasets.
Native and naive/T0 are separate columns. All five GEMM T1 sizes have results;
attention T1 has no timed runs. The full matrix has 47 PASS, 14 NOT_RUN and 14
historical TIMEOUT cells out of 75. The earlier 40/40 gate is the selected
GEMM Native/T1/T2/T3 plus attention T2/T3 subset, not complete baseline coverage.
Updated the summary, final verifier and report pipeline to disclose both scopes;
proposed R6 starts by closing the baseline gap. No new simulations or invented
measurements were introduced by this reporting change.
