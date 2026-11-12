# P1 — Native baselines and benchmark infrastructure

Status: IN_PROGRESS. P0 was completed before this work began.

## What was implemented?

- CPU float64 references for GEMM and causal BHSD attention. Inputs are generated
  deterministically and quantized to FP16 before either reference or device use.
- Fixed six main GEMM and ten attention shapes, two rectangular GEMM probes,
  seeds 0/1, and random/zeros/structured/constant patterns.
- Raw FP16 input/FP32 output interface and native runtime driver. GEMM reuses
  the unchanged upstream WGMMA+DXA multicast device kernel. Driver programs
  physical-address DXA descriptors and its BlockMajor B layout.
- Native unfused attention has device QK, stable causal softmax and PV stages.
  This is a scalar/SIMT functional baseline; it does not yet use TCU for QK/PV.
  It materializes FP32 scores/probabilities, so fused comparisons must label the
  algorithm difference. No full attention kernel was found in pinned tests;
  the upstream softmax test alone is not a complete attention baseline.
- A common runner records per-case status, full numerical metrics, fixed input
  hashes, versions, config hash, command/cwd, logs, warmup/repetitions, and process
  timeouts. Resume skips only matching successful/unsupported cases. Failed
  comparisons save inputs/reference/actual as a compressed sample in home.
- Each device launch is followed by an event wait and direct cycle/instruction
  reads. SimX resets counters per launch (processor.cpp); attention sums stage
  counts instead of incorrectly reporting only the last PV stage.

## What was verified?

Job 643960 on c00: five CPU-reference tests passed (rectangular identity, known
causal prefix averages, causal prefix invariance, nonfinite metrics, repeatable
FP16 inputs). Both baseline modules and runtime adapters compiled successfully.
The first common-input WGMMA/DXA GEMM 64³ random test passed with max absolute
error 3.501772880554199e-07 and NRMSE 8.0770481344208e-08.

The first full native attention test also passed; its raw record is in JSONL.
The batch then stopped because the simulator created an extra scratch file and
the initial cleanup expected an empty directory. Cleanup now preserves unknown
files and only removes the generated binary input/output files. The remaining
pattern/seed tests and full matrix still need to run.

## What are the results?

See experiments/results.jsonl and experiments/runs/P1/. Results are appended
as cases finish. Device timeout currently covers the native process; CPU
reference time is recorded separately. `simulator_wall_time_ms` is the entire
native driver process (including launch/transfer/runtime overhead), not pure
device latency. Build/compile timing is not yet exported and remains null.

Correctness criterion is elementwise abs_error ≤ 0.003 + 0.003·abs(reference),
with max absolute/relative errors and NRMSE also reported. Relative-error metric
uses denominator max(abs(reference), 1e-8); NRMSE uses reference RMS with floor
1e-12. These floors make zero-reference cases well-defined.

## What did we learn?

The native multicast kernel requires M divisible by 64 for complete four-CTA
groups, N divisible by 8 and K divisible by 8 under the pinned configuration.
The 37×53×29 probe is explicitly UNSUPPORTED by this adapter; that does not
relax the later compiler's masking requirements. Matched baselines share the
same pinned tensor-enabled machine even when attention uses scalar operations.

## What remains?

Finish native attention correctness and multiple patterns/seeds; inspect all
sixteen main case outcomes from the bounded sweep; retain unchanged upstream
GEMM runs at 64/128/256; complete timing/build provenance and runner verification.
Optimize native attention tensor usage as needed while keeping its algorithm
explicit. P2 remains NOT_STARTED until the P1 gate passes.
