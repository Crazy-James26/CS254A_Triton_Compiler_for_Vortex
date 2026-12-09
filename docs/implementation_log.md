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

## Host CPU verification and 20-minute baseline completion

The user requested direct verification of host CPU scaling, then eight CPUs per
job if useful, and independent concurrent attempts for every missing or timed-out
matrix cell with a uniform 1200-second deadline. Auditing the pinned source found
SIMX_MT (default zero) and a domain-parallel executor; the earlier blanket claim
that SimX cannot benefit from more CPUs was too broad. Current build stamps omit
SIMX_MT. Controlled replay uses the exact archived T1 GEMM128 and T2 attention64x64
binaries, one-thread BLAS, physical-core affinity and three repetitions per count.
An isolated runtime enables SIMX_MT=8, preserving hardware settings, and logs its
actual worker count. Trial655140 was stopped and retained while correcting the
isolated build flags to match the existing runtime exactly apart from SIMX_MT and
a host diagnostic; controlled job655144 supersedes it.

Prepared all28 incomplete cells from the frozen75-cell coverage report: four
GEMM T0, ten attention T1, nine attention T0 and five native attention. New records
use phase BASELINE20 and separate reports, preserving the P0-P6 and R1-R5 evidence.
Each completed job archives its remaining compiler evidence before removing only
its own scratch workspace. Resource selection and measured results follow below.

The current-runtime controlled trials completed three repetitions per host CPU
count for both workloads on c04, with identical binaries, complete outputs and
all seven device counters. Median host launch/cleanup times: T1 GEMM12815.344s
(1 CPU),13.619s(8); T2 attention64x6411.688s(1),10.679s(8). These are modest
1.127x and1.094x gains, so the user's conditional eight-CPU policy now applies.
The gain is consistent with driver/async overlap and host placement even with
one simulation executor; the experiment does not isolate those contributions. CPU utilization stays about1.07 cores in the current eight-CPU trials.

Initial MT probes were found to load the existing plugin: changing LD_LIBRARY_PATH
inside Python is too late for the dynamic loader's search path. They remain in
the raw evidence but are excluded from the MT summary. Corrected workers re-exec
with the runtime search path set before process startup and record actual loaded
library paths. Verified startup is requested=8,domains=2,active=2; outputs and
counters match. Verified MT rows currently have one or two repetitions (the
summary records exact counts), rather than the three current-runtime repetitions.
MT did not establish an advantage over the current eight-CPU runtime, which is
therefore retained for baseline completion. CPU job655144 completed0:0.

T1 attentionS64D64 andS64D128 passed on c03(array655157). The other26 cells were
submitted on c00(655179),c02(655180),c03(655181),c04(655182); all request8 CPUs,1GiB
and1200seconds per case with25-minute allocation limits. Slurm can account16
logical CPUs for eight physical cores. The submission manifest covers28 unique
indices exactly once; no2048 case is included. New records preserve requested
resources, allowed CPU affinity and runtime-flags hashes.

At mid-run, pending indices23,24,26 were moved from c04 to available c02 and
index27 to c03; array655182 concurrency increased to19. Index25(native) remains
on c04. The reroute manifest preserves these scheduler changes. All28 cases
started; no unrelated allocation or task was changed. Historical naive attention
S64D128 now passes with294676177 cycles after704.297seconds, within the new budget.

Before the first20-minute deadlines,11 new cells passed: naive GEMM128/256;
attention T1 S64/128/256/512,D64 and S64/128,D128; naive attention S64D128 and
S128D64; native attention S256D128. Naive GEMM256 took1094.7seconds and native
S256D128881.7seconds. All pass rows include full CPU-reference checks; original
successful measurements remain retained even where their historical budget was
longer than20minutes. The new report explicitly distinguishes those scopes.

The first23 completed attempts yielded12 PASS and11 TIMEOUT, with no compiler or
numerical failures. T1 attentionS256D128 also passed. Recorded deadlines are
1200.005–1200.015seconds for these timeouts, with null cycles; they are not
reported as successful just because the runner exits cleanly. All23 corresponding
compiler archives were retained and their scratch directories removed. The last
five rerouted large cases remain active for their full independent20-minute budgets.

BASELINE20 finished all28 retries:12 PASS,16 TIMEOUT, zero NOT_RUN and no
compiler/numerical failures. The combined matrix is59/75 PASS. All28 scratch
archives passed checks; original P0-P6 and R1-R5 verification also passed.
Report655217 completed its numerical/artifact checks but its optional sacct step
could not connect to localhost:6819 on the compute host. Collected accounting
successfully from the submission host and removed that compute-only accounting
step from future report jobs; this was not a simulation failure.

## One-hour retries requested by the user

The user raised the remaining unsuccessful cases to one hour. All16 BASELINE20
timeouts are now submitted as BASELINE60 with3600seconds per process,8 CPUs and
1GiB per task; the allocation limit is65minutes for startup and archival cleanup.
Array655278 covers indices0-14;655301 covers index15. Pending indices11/14 were
routed to c02 and12 to c03; the other12 cases run on c04, with index15 on c03.
All16 were confirmed RUNNING. Manifests preserve each preceding timeout run ID.
No passed case is rerun. The common runner reads phase and deadline from the
manifest and archives each job's own compiler evidence before removing scratch.
Dependent report655311 runs after both arrays, overlays finished1-hour attempts
on the retained20-minute matrix and checks output/counter records, deadlines and
archives. Reports distinguish unfinished retries from their preceding20-minute
TIMEOUTs. These1-hour runs are active, not yet measured or claimed as passing.

## Five further rounds requested: R6–R10

The user requested five new sequential optimization rounds after the one-hour
baseline retries finish. Created an active R6 goal and a separate R6–R10 goal
queue, preserving the completed R1–R5 record. R6 initially targets entry snapshots
of ABI values/program IDs,15% lower geometric-mean T1 GEMM128/256 cycles and no
more than5% matched T2/T3 regression, with masked/alias/observer checks. Queued
R7–R10 targets remain hypotheses to revise after each completed round. No compiler
change or new optimization measurement has been made before BASELINE60 finishes.

The user asked whether the compiler is general or specialized. Audited the
structural TTIR lowering, rv32/warp4 target guard, fixed16KiB allocator,
four-warp WGMMA tile requirements and core0 counter queries. Documented the
supported-program-subset versus unverified-hardware-portability distinction in
reports/compiler_scope.md. This clarification does not change the requested
five-round optimization scope or the baseline hardware model.

Configuration provenance was checked in the pinned configure,VX_config.toml
and official sgemm_tcu_wg_dxa_mcast Makefile. RV32/warp4/16KiB match defaults at
this thread width. Sixteen resident warps, issue width4 and TCU/WGMMA/DXA enabled
are the official native-test overrides adopted in P0, not global defaults.
Clarified this distinction in the compiler scope report and user response.

Clarified baseline provenance after the user's follow-up: naive/T0 is our SIMT
compiler ablation, not hand-written code. Native GEMM directly compiles the pinned
official regression kernel. Native attention is our unfused staged implementation
with that official GEMM included for QK and PV. Both native builds explicitly
match the experimental hardware. Documented that attention speedups include
fusion and evaluation-order differences, and do not establish superiority over
an equivalent optimized fused native implementation.

While BASELINE60 remained live, prepared the R6 paired-comparison manifest and
isolated archival runner. It refuses execution until BASELINE60's completed
verification exists. Validated eight control records and their binary/input/
hardware provenance, and checked that all sixteen proposed invocations differ
only by the promotion flag within each pair. Python/shell syntax checks passed;
no compiler patch, device execution or optimization submission was made yet.

## BASELINE60 gate and R6 implementation

BASELINE60 arrays655278/655301 and report655311 completed0:0. All16 attempts
and archives passed verification:6 new PASS,10 TIMEOUT,65/75 total PASS. New
passes include T1 attention S1024D64 (1603579542cycles) and S512D128
(744706282cycles), both native S512 attention dimensions, and T0 S128D128/
S256D64. T1 S1024D128 remains timed out. Frozen raw BASELINE20/60 records and
combined coverage hashes are in reports/baseline60/freeze.json. All16 own
scratch workspaces were archived and retired. No timeout has inferred cycles.

Only after that gate, added opt-in promote_launch_args to VortexOptions,
Lowerer and the benchmark CLI. Launch-field values and used program/grid IDs
are retained in entry locals; pointer contents remain mutable and aliasable.
Prepared18 isolated correctness checks and16 paired comparisons against the
eight frozen selected controls. Performance gate remains15% T1 geometric-mean
cycle reduction and at most5% regression on each matched T2/T3 case.

Preflight655683 passed7 checks then stopped on my new test's scalar signature
typo (f32 instead of Triton's fp32), before lowering. Corrected it. Preflight
655684 then passed the new alias check but exposed an existing unused-smem
declaration warning for a pure scalar grid kernel. Marked that declaration
maybe_unused. Both failed attempts and archives are retained. Correctness job
655689 reruns the full suite; array655696 depends on its success, with8 CPUs,
1GiB and1200seconds per comparison. No performance gain is claimed yet.

R6v1 finished all16 comparisons, reproducing frozen controls byte-for-byte and
cycle-for-cycle:18 checks and unchanged tensor/DMA work passed, but T1 gain was
only2.42%. Preserved it under experiments/snapshots/R6_v1. R6v2 also fixed nt
from the metadata-guaranteed block thread count and assumed tid within that
contract;18 checks and8 new candidates passed, with11.04% T1 gain, still below
target. Preserved source/results/failed gate under R6_v2.

R6v3 additionally unrolls ordinary global-load copies by4. All18 checks and8
new candidates passed. Accepted T1 cycles: GEMM1283801836->2487937 and
GEMM25629116204->18856509, a34.90% geometric-mean reduction. All six matched
T2/T3 cases stayed within5% regression; tensor/DMA counts were unchanged and
all selected archives checked. Frozen source, selected records and acceptance
are under experiments/snapshots/R6_v3; accounting and machine evidence are in
reports/optimization_next/R6/. No1024 performance is inferred from these probes.

R6 residual: T1 instructions fell, but LSU counts and static spill/reload sites
rose (GEMM128 static sites26/30->74/82). This suggests register pressure but
does not quantify dynamic spills. Opened R7's explicit goal and eight frozen
controls: direct masked A fragments in proven readonly loops,20% lower T1
GEMM128/256 geometric mean versus R6, at most5% matched T2/T3 regression,
unchanged tensor/DMA work and stronger intervening-write fallback tests. The
overall five-round thread goal remains active; R8/R9/R10 and final1024 coverage
remain required. R7 implementation has not started yet; mapping/legality audit
is saved in docs/R7_preflight.md, including the wgmma-specific loader override.

## R7 direct-A fragments

Implemented opt-in direct_dot_a, deferring only rank-two FP16 loads with one
dot-A consumer inside readonly non-nested loops. The dense fragment mapping
comes from the pinned wgmma_context override, with raw FP16 bit packing, guarded
aligned32-bit reads and separately masked half-load fallback. An intervening
write probe proved that ordinary materialization is retained when the readonly
condition is false. Both original A product and replacement source were checked.

R7v1: correctness655768 passed20 methods; array655769 completed16 PASS with
exact R6 controls/tensor/DMA work, but T1 cycles regressed2.80%. Preserved source,
records and failed gate in experiments/snapshots/R7_v1. Per-fragment mask/alignment
checks outweighed the lower local-memory/LSU cost.

R7v2 adds a uniform full-tile guard from rectangular affine proofs, widened
nonnegative linear origins, explicit signed32 index bounds, even row strides
and base alignment. Full tiles bypass per-fragment predicates; all others retain
the masked path. Preliminary21-check suite655802 passed; after adding explicit
index-domain guards, final suite655810 also passed21 checks. Candidate array
655812 passed all8 cases against655769's frozen controls, with all archives
checked. T1 GEMM1282487937->1395460 and GEMM25618856509->10454988:44.23%
geometric-mean reduction versus R6. The six T2/T3 cases kept identical cycles.
Acceptance and machine evidence are in reports/optimization_next/R7; source and
selected records are frozen in experiments/snapshots/R7_v2. Direct-A site/full
path metadata, CPU outputs and independent tensor/DMA formulas were verified.

Activated R8 (doc/R8_goal.md) with eight frozen R7 controls. It targets T2
S128D128's repeated row-state max expression and redundant loop-yield snapshots,
seeking at least10% lower cycles from20016857 with at most5% regression on the
other seven controls. Dead-input reuse must preserve observers, and yield elision
must exclude every carried buffer to retain parallel-copy semantics. R8 has no
compiler patch yet; source audit/tests are specified in docs/R8_preflight.md.
A queued R9 hypothesis (not an implementation claim) records how direct readonly
outer Q and first-load-only K pipelining might fit full-output T3 D128 into16KiB.
R9/R10 and all final1024 tests remain required; the overall thread goal is active.


## R8 rejected candidates and exact conversion

R8v1 caches the multiply-used row maximum in a proven dead rank-one FP32
operand and reuses non-carried typed yield temporaries, excluding all carried
buffers from parallel-copy elision. Suite655846 passed28 checks; array655853
passed16 measurements with frozen control binaries/cycles and fixed tensor/DMA
work. Target T2 S128D128 changed20016857->19771369cycles (1.23% improvement),
below the frozen10% gate. Source/results are retained under R8_v1.

Three in-place K-major B packing attempts preserved the same raw FP16 data and
passed their numerical/observer checks, but lost performance. V2 scalar cycles
(31 checks655889; array655890) measured24397655 target cycles; V3 grouped cycles
(31 checks655900; array655904) measured22193444; V4 cooperative block transpose
(34 checks655930; array655938) measured21971732. Rejected source/results are
frozen under R8_v2/v3/v4. B repacking now has a separate opt-in flag, disabled
for the selected row-state/conversion candidate. No performance gate was relaxed.

V5 partially inlines IEEE-RNE FP32-to-FP16 conversion for half normals and tiny
zero results, retaining the runtime fallback for remaining cases. Normal-bin
midpoints passed245760 bit-exact comparisons;46 special/boundary cases passed
with NaN class/sign checked. Initial655954 exposed a boolean/method name collision
in the optional B packer; corrected enable_b_repack and retained that failure.
Suite655955 then passed36 methods. Candidate array655956 had7 PASS and one
GEMM256 task PREEMPTED after17seconds, not a numerical failure or timeout.
Fresh controls655965 all8 PASS and reproduced the frozen R7 binaries/cycles.
Target18837208cycles improved5.89%, still below10%. V5 snapshot explicitly
retains15 PASS and1 PREEMPTED, with no inferred cycles. Recovery655980 verified
the scheduler interruption and original invocation, archived the interrupted
compilation and removed only its own r8-655958-3 scratch directory.

V6 inlines the remaining subnormal/overflow/Inf/NaN branches with integer bit
operations, preserving the pinned runtime's NaN sign, quiet bit and upper payload.
It keeps the existing FP32 exponential, probability precision and correctness
tolerance. Suite655981 adds8192 subnormal-bin boundary comparisons and2094
special inputs including all upper NaN payloads/both signs, checked against a
separate original-device conversion before the candidate runs. The complete
suite has38 methods. Candidate array655983 depends on suite success and retains
8 CPUs/1GiB/1200seconds per case. Administrative array655982 was cancelled while
entirely pending to correct a relative manifest argument to its absolute path.
No V6 gain or acceptance is claimed before actual measurements and verification.


R8v6 finished38 checks and all8 candidate measurements. All frozen controls and
work counters matched. Target18785528cycles gives6.15% improvement, still below
the10% gate. The candidate's normal245760/subnormal8192/special2094 conversions
all matched their references bit for bit, including original-device NaN payloads;
__truncsfhf2 disappeared from the cast-probe disassembly. Frozen source, records
and failed acceptance are in experiments/snapshots/R8_v6.

R8v7 adds a separately gated exp normal-result path for[-87,0], retaining the
same range-reduction arithmetic, degree-eight polynomial and evaluation order.
Other inputs use the unchanged original vortex_exp, including NaNs, overflow,
underflow and positives. Within this interval the existing n is always<=0 and
>=-126; selecting z-0.5 also produces the same integer n at either signed zero.
Suite655992 compares dense interval inputs, boundary neighbors, random broader
inputs and special values directly against original-device output bits before
running the rest of the40-method suite. Candidate array655993 depends on that
success; no approximation or correctness tolerance was loosened.


R8v7 accepted:40 checks passed, including34845 bit-exact original-device exp
comparisons; all8 candidate measurements passed against frozen R7 controls.
T2 S128D12820016857->14982325cycles (25.15% reduction). Other controls stayed
within5%, with unchanged GEMM cycles and lower attention cycles. All fixed
input/hardware/precision/tensor/DMA and archive checks passed. Source, selected
records, acceptance and machine evidence are frozen in R8_v7. All seven R8
attempts and their numerical/performance failures remain documented.

Activated R9's concrete goal and frozen controls. T3 S128D128 still uses BO64,
22592029cycles and1.5x T2's tensor work. Target BO128 within16KiB using proven
outer-A streaming and first-load-only K pipelining, with distinct explicit K/V
barrier slots. Target<=16944021cycles, no more than5% regression on seven other
controls, T2-equivalent1179648 TCU uops, independent transfer counts and full
CPU-checked outputs. Implementation begins only after this R8 acceptance.


## R9 outer A and first-load pipeline

Added opt-in stream_outer_a with a structural proof: all global stores must be
in a top-level terminal epilogue, and no load/dot/loop may follow that epilogue.
Only rank-two FP16 loads with one dot-A use at loop depth0 are deferred. Existing
masked/raw fragment mapping and full-tile guards are reused. Live observers,
pre-loop writes and writes after a dot inside a loop preserve the original
materialized snapshot. No input/output no-alias assumption was introduced.

Added opt-in pipeline_first_load_only. The first eligible loop load gets two
pinned banks and real next-iteration prefetch on barrier1. Other eligible loads
stay serial at their original operations on barrier2, leaving syncthreads slot0.
Worker expectations now remove the Q transfer/descriptor only for requested,
proved attention streaming; transfer counts are calculated from tile counts.
The target uses full BO128 with identical input/probability/state precision.

Initial suite656006 passed the first four checks then stopped because the new
output-alias probe created partially overlapping NumPy views, which the runtime
explicitly rejects. Kept that failure; changed the probe to equal-address,
equal-byte-size FP16/FP32 views, supported by the existing runtime. Final
suite656015 passed30 checks: eight outer-load cases,14 common masked/alias/
observer checks, seven first-load pipeline boundaries and a full-output S23D128
attention tail. The tail used16000 local bytes, one staged K slot, two distinct
barrier IDs,20480 TCU uops and20 DMA transfers; full CPU output passed. Array
656017 submits16 paired runs for eight frozen R8 controls,8CPU/1GiB/1200s each.
No R9 performance acceptance is claimed until those measurements are verified.


R9 accepted:30 checks and8 pairs passed. Full-output T3 S128D128 takes
15563543cycles versus22592029 (31.11% reduction). TCU1769472->1179648 and
DXA2432->1152 agree with independent tile formulas; local16000. All seven other
cycles remain identical. Source/records/gate/machine evidence frozen in R9_v1.

Activated R10 as the fifth new round. Targets:>=10% lower T1 GEMM128/256 cycle
geometric mean from1395460/10454988, >=15% lower T1 S128D128 than a fresh
pre-edit control, <=5% regressions on six T2/T3 controls, and the final45-cell
T1/T2/T3 full-output matrix through1024. Preflight656033 measures the new T1
attention control before R10 compiler edits. Proposed mechanisms are guarded
paired B reads and outer-Q streaming with BN16 for T1 D128. No R10 gain is
claimed yet, and T1 S1024D128 still needs an actual passing run.


Pre-edit T1 S128D128 control656033 passed at40187937cycles (86166ms wall),
16256 local bytes. Froze its binary/input/hardware/tuning before editing the
compiler. The15% attention target is<=34159746cycles.

R10v1 adds opt-in paired_b_loads for already packed, single-consumer FP16 B
loads. A uniform rectangular full-tile/alignment/even-stride guard protects a
32-bit memcpy load with known4-byte alignment, then splits the raw halfwords
into the original BlockMajor locations. The existing separately masked scalar
copy remains the fallback. No extra local buffer or pointer no-alias assumption.
T1 attention uses R9's outer-Q path and BN16/BO128, with no DXA operations.

Initial suite656036 passed19 checks, including odd/even stride tails, an odd
starting B column, and B reading through an exact alias after a global write.
T1 S23D128/BN16 full-output CPU check also passed with independent TCU counts.
Final suite656037 covers35 methods, adding R9 outer-load and pipeline boundaries;
array656038 depends on success and submits9 matched control/candidate pairs.
No R10 performance acceptance or final1024 success is claimed yet.


R10v1 passed35 checks and18 measurements. GEMM1281395460->987085,
GEMM25610454988->6946261:31.45% lower geometric mean, exceeding10%.
T1 S128D12840187937->35920264 is only10.62% lower, missing the15% gate.
All six T2/T3 controls retained identical cycles and fixed tensor/DMA counts.
Source/selected records/failed gate are frozen in R10_v1; the threshold stays.

R10v2 adds opt-in direct_b_loads for ordinary single-consumer rank-two FP16
B loads with N>8 and N%8=0. It materializes the load at its original operation,
using transposed local indices to form the existing K-major WGMMA layout.
Masks/fill values remain unchanged, and observers retain ordinary materialization.
This avoids repeated V-to-Bstage copies without adding DXA or deferring mutable
input reads. New four B-layout tests cover N16/N128, masked odd tails and an
original-value observer. A T1 D64/BN32 full-output test complements D128/BN16.
Suite656057 has40 methods; array656058 runs9 fresh matched pairs after success.
No second-version gain is claimed before the measurements finish.


R10v2 passed40 checks and all9 pairs: T1 GEMM geometric-mean cycles fell31.45%,
T1 S128D12840187937->29188937 (27.37%). All six other cycles/work counts stayed
identical. Small probes pass, but R10 remains active pending the final45-cell
matrix. Snapshot R10_v2 retains code/records/gate. One-hour actual T1 S1024D128
probe656076 started from this version; its compilation was confirmed complete
before subsequent edits. It remains a separately labelled diagnostic, not an
inferred final result. It must not be restarted just because observation yields.

R10v3 additionally widens eligible rectangular FP16 copies to aligned32-bit
reads. Row-major destinations use one32-bit memcpy store; K-major destinations
split raw halfwords to their existing indices. Full-tile, even-stride and
alignment proof guards both; separately masked scalar copies remain at the
original load point for tails, odd strides and unaligned starts. This is an
opt-in paired_fp16_loads flag, preserving all previous controls. Tests include
all65536 FP16 bit patterns without arithmetic, odd-width/tail and shifted-column
fallbacks, alongside existing wide-B observer and alias probes. Suite656078 has
43 methods; array656083 depends on success and reruns9 fresh matched pairs.

Added full-output element counts and output/reference hashes to new benchmark
records. This changes retained verification metadata, not the numerical check,
precision tolerance, compiled kernel or timed device work. Final matrix auditing
requires those counts, fixed input hashes, selected tuning/source/hardware,
independent TCU/DXA formulas and checked compilation archives for every cell.


R10v3 small probes accepted:43 checks and all9 matched pairs PASS, reproducing
frozen control binaries/cycles and fixed TCU/DXA work. T1 GEMM128987085 and
GEMM2566946261 give31.45% lower geometric mean than1395460/10454988. T1
S128D12840187937->16253293 gives59.56% reduction; local15232bytes. All six
T2/T3 controls retain identical cycles. Source/records/probe gate/machine evidence
are frozen in R10_v3. These small probes do not complete R10 or its1024 gate.
The selected source is now frozen for the full45-cell matrix. T1 D64 uses the
verified BN32/BO64 outer-Q/direct-B/paired-load policy, D128 uses BN16/BO128.


Froze the final45-cell manifest with explicit per-cell selected tuning, shape,
profile run and source hashbd302af1536d6d996bbf413a13aabe4f9f115cc29708eec8ed29e66f7d4f9e68.
All15 shape input-hash sets agree with every frozen P6/BASELINE20/60 attempt.
Arrays656119 (S1024D128,c04),656120 (S1024D64,c03),656121 (GEMM1024,c02),
656122 (attention512,c04),656123 (remaining30,c04) cover exactly45 unique cells.
Every task requests8CPUs/1GiB; large deadlines3600s, other cases1200s.

A transient ReqNodeNotAvail reason held some656123 pending tasks while c04
itself remained MIXED. Each task was rechecked immediately before updates:
indices15–23 had already resumed and were COMPLETING, so were left unchanged;
only still-PENDING indices24–32 had their node constraint moved to c02. Original
array/task IDs are preserved; no running simulation or other user's task was
cancelled or restarted. Routing evidence is in R10_final_submission.json.
Current main report is explicitly labelled historical P6 until the final matrix
finishes, preventing its older10/16 result from being mistaken for current scope.


The V2-only S1024D128 diagnostic656076 was PREEMPTED after19:06, before the
parent emitted a full-output result. Separately, final T1 S1024D64 task656120_39
(raw job656124,c03) was PREEMPTED after11:36. These are scheduler interruptions,
not program deadlines or numerical failures; no device cycles are inferred.
The V3 final S1024D128 tasks and seven other initial1024 tasks kept running.

The first generic archive job656199 failed before touching source scratch because
compute-node sacct points at an unavailable localhost accounting service. Captured
authoritative terminal accounting on the login host, validated it together with
exact job/node preemption log markers, and updated retirement to consume that
saved evidence on the correct node. Recovery221/222 jobs archive both originals;
unknown original parent source hash stays null for the V2-only diagnostic, with
its compiled code and V2 snapshot retained. Current final source remains frozen.

Account association permits low,normal and defaults to normal. Slurm rejected
QOS updates for all already-running jobs, so no active allocation/process was
changed or restarted. New final T1 S1024D64 retry656220 uses normal on c04,
8CPUs/1GiB/3600s, the exact frozen final source/tuning and original index39.
Final selection prefers this retry array over the earlier interrupted attempt;
raw history is retained. Future round/retirement wrappers now default to normal,
reducing avoidable preemptions without changing simulated hardware or metrics.


Recovery jobs656221(c04) and656222(c03) both completed0:0 and verified their
compilation archives before retiring only r10-656076-0 and r10-656124-39.
Both interrupted attempts are now explicit PREEMPTED records with null device
cycles and no numerical pass. Final T1 S1024D64 retry656220_39 is confirmed
RUNNING on c04/normal; the other eight final1024 allocations remain RUNNING
with their original low QOS because Slurm disallows changing QOS after start.
No active simulation was cancelled or restarted. Final matrix remains36/45
verified, source frozen; nine1024 outcomes are still outstanding.


## Final R6–R10 acceptance and delivery

All45 final selected T1/T2/T3 cells completed and passed full CPU output checks,
including every1024 shape. Final GEMM1024 T1 raw job656128 on c02 finished
53:06/0:0 at404874013cycles. T1 S1024D128 completed763656182cycles with
1048576 checked outputs, max abs6.2312585e-5 and1883.3s worker wall time;
the earlier one-hour timeout remains in history with no inferred old cycles.

Final report/independent audit656271 completed0:0. It checked all five round
performance targets from raw control/candidate records, all152 accepted per-round
correctness records, actual ELF FP16/FP32 encodings,15 independently regenerated
input hashes, all45 output sizes/hashes and independent TCU/DXA formulas.
Six key cells passed one warmup and three matching timed measurements. Eight
new figure classes have PNG/PDF/SVG exports; original P6 figures/data remain.
The combined75-cell result is66 PASS and9 historical naive/native timeouts.
Those are explicit missing baselines, not counted toward45 selected passes.

Storage audits656272/656273/656274 completed0:0 on c02/c03/c04 with no retired
R6–R10 workspaces left. Reusable node environments and c04 report-env remain.
R10's goal/queue and README now record completion; the proposed next matched-tile
T3 goal is queued in R11_proposed_goal.md and has not been launched. Original
proposal/plan bytes, rejected attempts, preemptions, failures and raw logs remain.


## 2026-11-18 — Complete experiment report and GitHub delivery

Added reports/experiment_report_zh.md covering goals, fixed hardware/software,
P0–P6, all R1–R10 methods and measured effects, CPU scaling, 20-minute/one-hour
retries, the full 75-cell final matrix and repository-relative evidence paths.
The report retains negative results: T3 is slower than T2 at every selected
shape, and final GEMM1024 T3 takes about3.3% more cycles than its R5 selection.
No new performance measurements or RTL results were created.

Reworked README.md and .gitignore for delivery, retaining raw logs, generated
code and source snapshots while excluding external checkouts, environments,
ordinary build/cache trees and the redundant CPU-scaling scratch runtime bundle.
Added docs/repository_delivery.md and a portable standard-library audit at
scripts/verify_repository.py. It checks75 cells,45 selected raw numerical/timing
records, source/original-document hashes, five round gates and relative links.
The measured backend/benchmark/baseline/kernel hash remains unchanged.

The user authorized a first commit on main and upload to
Crazy-James26/CS254A_Triton_Compiler_for_Vortex. Preserve existing local history.
The requested HTTPS origin remains stored; existing SSH authentication can
perform the initial push through a command-scoped rewrite. Build the home
dist/ source package from the committed tree after validation.


## 2026-12-06 — Workstation verification, store-ordering fix and matched baselines

Branch `report-final` (created as `local-verification`). The pinned sources, the v3.0.1 toolchain and the
project hardware configuration were built on one Linux workstation
(docs/reproduce_local.md). `TRITON_VORTEX_LOCAL=1` lifts the c00–c05 and
scratch-path checks; without it compiler, driver and runner behave as before.
New evidence goes to experiments/local/ and the archived ledger
experiments/results.jsonl is not appended to. Generated tables are in
reports/local_verification/; the summary is reports/course_report.md.

Reproduction. Archived final-table cells rerun locally return the archived
device cycles exactly (count and list in reports/local_verification/). The 209
existing test methods pass.

Compiler defect fixed. The cooperative lowering gives element i of every tensor
to thread i mod 16 and emitted no barrier after a global store. A later load,
dot or store with a different element-to-thread mapping could read or overwrite
an address before its owner had written it. tests/compiler/test_store_sync.py
shows it: 8 of 9 new cases fail on the delivered compiler (T0, T1 and T2). The
lowering now emits `__syncthreads()` after every global store except when the
store is the last global memory access of the kernel and outside a loop.
Regenerated C++ for 124 archived R10 runs is byte-identical, because the
benchmark kernels end in one final store, so no archived measurement changes.
All 239 test methods pass on the final source.

Correctness criterion. baselines/cpu/correctness.py now uses atol=rtol=0.001
instead of 0.003. The worst error over all recorded local runs is 8.2e-5 for
compiler-generated kernels and 4.1e-4 for the hand-written attention pipeline.
Inputs now include wide-range GEMM values and peaked/extreme attention scores
(score standard deviation 5.3 and 47.9, against 0.08 for the default inputs),
plus two further random seeds and rectangular/masked shapes.

Matched baselines. New native builds: the upstream multicast GEMM kernel with a
64-deep DXA tile (`native_wgmma_dxa_k64`), and the unfused attention pipeline
with the compiler's polynomial exp (`native_unfused_tcu_fastexp`) and also its
inline FP32-to-FP16 rounding (`native_unfused_tcu_fastmath`). Triton T2 was also
run at BK=8. The earlier headline ratios compared different tile depths (GEMM)
and different exp implementations (attention); see reports/course_report.md.

Ablation and tiles. T1/T2/T3 were rerun with one flag set and one tile.
scripts/autotune.py sweeps tile candidates and writes the fastest numerically
passing tile per case to experiments/configs/autotuned_tiles.json.

Counters. The driver and native session now read scheduler, barrier-stall, TCU
dispatch and DXA latency counters. DXA and TCU class counters reset at each
launch; core class counters accumulate. The native session sums accordingly.
Cycle counts are unchanged by the extra reads (86,043 and 88,808 at 64^3).

RTL. The Verilator runtime builds locally with Verilator 5.050 and the same
tensor/DXA configuration (build/local/rtl_build.sh). scripts/local_rtl_check.py
runs four Triton-generated binaries on SimX and RTL; all match the CPU reference
at 1e-4 and RTL cycles are within 3% of SimX. SimX and RTL outputs are not
bit-identical (differences near 1e-7).

scripts/verify_repository.py still fails on this branch with "measured core
source changed", as intended: the archive belongs to the frozen source. It
passes on a clean export of the last commit, and `--allow-changed-core` runs the
remaining checks while printing the mismatch.

Not done: FPGA runs, torch.compile integration, multi-core configurations.

GEMM 2048 (2026-12-06). Phase L5_GEMM2048 finished: the hand-written K=64
kernel took 2,142,772,504 cycles and Triton T2 (BK=64, final flags) took
1,750,427,944, so T2 runs at 122% of hand-tuned speed. Both pass the float64
reference (max abs error 1.9e-5) and their output hashes are identical. One
run each; depth 8, T1 and T3 were not run at this size. scripts/local_report.py
was rerun and reports/course_report.md sections 1, 2, 5.1, 5.5 and 6 updated.

GEMM causes (2026-12-06). scripts/gemm_causes/ measures why T2 is ahead of the
hand-written GEMM at tile depth 64 and behind at depth 8, one change at a time.
kernel.cpp is a parameterized copy of the hand-written kernel (TILE_KD, A_REG,
NO_MCAST); with TILE_KD=64 A_REG=0 NO_MCAST=0 it builds the same kernel.vxbin
as gemm_deep and reproduces its cycles (84,342 / 578,238 / 4,318,645).
build_native.sh patches a copy of the baseline driver for NO_MCAST; the
baseline sources are not edited. run_triton.py applies text edits to the
generated C++ (join, regacc, nostepsync); these are what-if edits, not compiler
changes. Records: experiments/local/gemm_causes/records.jsonl (N = 64 to 256
from run.sh; N >= 512 from the same scripts before they were moved into the
project, same kernel hashes). All variants pass with bit-identical outputs.
Findings: (1) multicast slows the hand-written kernel 10-19% at depth 64 and
24-28% at depth 8 in this configuration, and the Vortex kernel without
multicast (sgemm_tcu_wg_dxa, run_upstream.sh) takes 20-27% fewer cycles than
the multicast kernel; (2) gemm_deep passes A as a memory
descriptor, unlike the upstream kernel, and is 3-8% faster with A in registers;
(3) with both changed T2 is at 74% (N = 64) to 100% (N = 1024) of the
hand-written kernel; (4) T2 at depth 8 loses 32-39% to reloading the accumulator
from local memory every K tile. reports/course_report.md sections 1, 5.1, 6
and the new 5.1.1 were updated; the sentence that the comparison "does not
favor the compiler" was wrong and is removed. The header comment of
baselines/vortex_native/gemm_deep/kernel.cpp still says the tile depth is its
only change; the file was left untouched because it is a measured baseline.

Scaling causes (2026-12-07). scripts/scaling_causes/ measures why the cycle
ratios change with tile depth, multicast and problem size. kernel.cpp extends
the gemm_causes kernel with SYNC_ONLY (the cluster still meets at the group
barrier but every CTA fetches its own B tile) and PROFILE (the first warp of
each CTA reads mcycle at the phase boundaries and thread 0 writes the totals
behind C). build_native.sh patches copies of the baseline driver and session.h
(extra counters, room for the profile); the baseline sources are not edited.
run_triton.py applies two what-if edits to the generated C++: profile (the same
timestamps) and noloop (the K loop or key loop never runs). They are not
compiler changes. Records: experiments/local/scaling_causes/records.jsonl, 147
runs, all correct; summarize.py prints the tables. The plain attention runs
regenerate the reported source and cycle counts exactly (3,333,343 at S=64,
D=64). Profiled runs take 7-28% more cycles than plain runs, mostly from the
write of the profile after the last timestamp; the phase totals of a profiled
depth-64 run add up to within 2% of the plain run, those of a depth-8 run to
9-16% more, so depth-8 phase numbers are approximate.
Findings: (1) T2 GEMM at BK=8 against BK=64 does the same 64-wide WGMMA work
and moves the same bytes; only the per-K-step overhead (about 1.2k cycles of a
1.9k-cycle step) is paid 8 times, so the ratio is 1.6x to 2.1x, not 8x. BK=128
would need 2 blocks' worth of the 16 KB local memory per block. (2) Multicast
costs 12-23% at depth 64 and 32-34% at depth 8; the rendezvous alone accounts
for 48-62% of that at depth 64 and 63-79% at depth 8, and 94-98% of the added
cycles are core-idle cycles. (3) T2 pays about 4.4k block-cycles once
per block (zeroing the accumulator, masked element-wise C store) against about
1.0k for the hand-written kernel, and the same cycles per K tile; with one K
tile per block at N=64 that is the whole 74%, and deepening K alone at a fixed
64 x 64 output moves the ratio from 74% to 99%. (4) The T2 attention kernel
needs 15,744-16,000 bytes of local memory, so the dispatcher runs one block at
a time (4 of 16 warps active); it pays 24.8k (D=64) or 48.9k (D=128) cycles
once per block, 24-32% of the run at S=64 and about 3% at S=1024, and its
causal skipping is coarse at small S (1.5x the needed key tiles at S=64,
1.03x at S=1024). The report and slides were not changed.

T3 against T2 (2026-12-07, same scripts, stage "pipeline"; 190 records in
total, all correct). run_triton.py gained three names that change the compile
or the launch: t3 (num_stages=2), relax (relax_readonly_sync) and lmemNNNN
(launch with a larger local-memory claim; the generated code is unchanged).
The T3 runs reproduce the recorded cycles within 0.1%. Findings: T3 at BK=64
needs 6,656 bytes of local memory per block (two copies of each tile) against
3,584 for T2, so the dispatcher runs two blocks at once instead of four (8
instead of 15-16 active warps). T2's unchanged code launched with a 6,656-byte
claim is 1.21-1.31x slower than normal T2; T3 is 1.28-1.29x. At a depth where
both tiers run four blocks (BK=32) T3 is 2-3% faster than T2; at BK=16 and 8
it is 6-8% slower. The profile shows the prefetch does shorten the wait for
tiles (1,452 to 848 cycles per K tile at N=256) but the tensor steps get
longer by about as much (2,800 to 3,316). T2 at BK=128 uses the same 6,656
bytes and matches T2 at BK=64 at N=512, 22% ahead of T3.

Compile time (2026-12-08, scripts/compile_time/measure.py; 15 records in
experiments/local/compile_time/records.jsonl). The course sheet lists compile
time as a measurement and the reports had none beyond the per-run
compile_time_ms field, which is taken while six jobs run in parallel. The
script compiles one kernel into an empty Triton cache with the options of the
reported T2 runs and times each backend stage; nothing is simulated. Five cold
compilations each, run one at a time on the workstation, median: GEMM (BK=64)
1.06 s, attention D=64 1.23 s, attention D=128 1.22 s. Of that the Triton
frontend (Python AST to TTIR) is 0.21-0.23 s, the TTIR-to-C++ lowering 7 ms
(GEMM) and 14 ms (attention), and the three clang steps (C++ to LLVM IR, to
assembly, assemble and link twice) 0.84-0.98 s. The binaries have the sizes of
the reported runs (5,616, 10,048 and 8,128 bytes), so these are the same
compilations. No source of the compiler changed.

## 2026-12-09 — Rerun script for the final report

`scripts/reproduce_report.sh quick|full` reruns the measurements of the final
report on timed SimX and `scripts/report_results.py` prints them as tables and
compares each cycle count with `experiments/local/manifests/report.json`. The
manifest lists the benchmark cells (hand-written and generated GEMM and
attention, tiers T0, T1 and T3) and the recorded values of the runs that go
through `scripts/gemm_causes` and `scripts/scaling_causes`. Only records
appended since the script started are compared, because `experiments/local/`
already holds the records of the earlier runs. No source of the compiler,
kernels, baselines or runner changed.

Verification on 2026-12-09, in a fresh clone of branch `report-final` at commit
`a0927ad`: `scripts/local_setup.sh` passed (86,043 cycles), `quick` printed 56
values, all equal to the recorded ones, and `scripts/local_tests.py` passed 239
of 239 tests. The `full` mode was not run in this repository. It was run on a
standalone copy of the same code, where it printed 83 values, all equal (run
time 2 h 3 min on 12 cores), including T0 on GEMM 256 at 254,727,770 cycles,
the value of the cluster run.
