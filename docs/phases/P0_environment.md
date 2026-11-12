# P0 — Environment and architecture audit

Status: COMPLETE. Native correctness and repeatability gate passed on c00.

## What was implemented?

Isolated clean Vortex 3.0 and Triton 3.3.1 sources, fixed commits and dependency
pins in environment.lock, compute-only Slurm scripts, separate SIMT/tensor build
trees, original document archive, and P0–P6 goals. Durable source and reports
remain in home; builds and installed Python packages are in project scratch.

Architecture/ABI findings: [architecture_audit.md](../architecture_audit.md).
Compatibility and source/documentation discrepancies:
[design_decisions.md](../design_decisions.md).
Reproduction commands: [reproduce_p0.md](../reproduce_p0.md).

## What was verified?

- Proposal and plan copies are byte-identical to the supplied attachments;
  SHA-256 values are in doc/source_manifest.json.
- Vortex 942e381aadd9660128470dc5c0d18ad27d7e0a4b; Triton
  d654e0f2d91f07496454e0fcbec2a9b97df37d47. Installed Vortex Clang is
  20.1.8 at a81a5957f4060a2474ac372ff9eb98a64491aa0f.
- Native job 643930: ordinary sgemm -n64 and sgemm_tcu_wg_dxa_mcast
  -m64 -n64 -k64 both PASSED. The tensor smoke uses FP16 inputs/FP32 output,
  WGMMA_RS, 16 warps/core, 4 threads/warp, issue width 4 and TCU/DXA enabled.
- Job 643934 repeated both tests twice after reconfigure. ELF32/RISC-V
  headers and __vx_kentry_kernel_main symbols were checked and archived.
- Frontend job 643917 compiled actual Triton Python to TTIR containing program
  ID, range construction and masked loads/stores without any GPU runtime.
  This is a frontend probe, not an end-to-end Vortex backend.
- Fully resolved configuration flags and their hashes are retained in
  experiments/configs/vortex.json and the verification logs.

## What are the results?

| P0 smoke | Precision | Retired instructions | Timed device cycles (3 runs) | Correctness |
| --- | --- | ---: | --- | --- |
| sgemm 64³ | FP32 | 336912 | 798766 / 798766 / 798766 | PASS |
| WGMMA+DXA multicast 64³ | FP16 → FP32 | 58688 | 86043 / 86043 / 86043 | PASS |

The tensor test reported max reference drift 3 ULP versus its bound of 12 ULP.
Absolute/relative/NRMSE error metrics were not exported by these upstream tests
and remain null in the machine-readable records. The two rows have different
precision and hardware settings; they are not a speedup comparison. Counter
availability is source-audited; TCU/DXA utilization percentages were not measured.

Evidence: experiments/runs/P0/p0_20261112T011502489349Z_643930 (see its manifest); experiments/runs/P0/
verify-643934/ retains repetition logs, resolved flags and ELF inspection;
frontend-643917/ retains TTIR and package freeze. All command outcomes, including
failed attempts, are appended to experiments/results.jsonl.

## What did we learn?

Compute nodes need explicit shared Boost/libpng paths. The default Spack GCC 12
triggers -Werror=address in upstream SimObject inherited-member comparisons;
system GCC 11.4 compiles the unmodified simulator. Failed jobs 643899/643923
retain build logs. The frontend signature must include its constexpr slot;
job 643911 failed before this was corrected in 643917.

Triton uses LLVM 21.0.0git while Vortex uses LLVM 20.1.8. Keep compiler libraries
separate and lower through a file boundary; actual lowering is P2 work.
Pinned DXA source supports BlockMajor/Flat in addition to the layouts described
by older prose. Native B operands use BlockMajor. Kernel arguments use explicit
uint64 device addresses even on the RV32 target; the kernel-entry annotation,
startup, linker and vxbin symbol footer are part of the ABI.

P0 removed 165MB of no-longer-used wheel download cache after preserving package
versions and logs. Native build and installed frontend remain live for P1.

## What remains?

P0 gate is satisfied. P1 must establish independent CPU references, a common
input/output format and runner, native attention, and explicit status for all
16 shapes. P2 must implement genuine Triton-to-Vortex lowering/runtime; no
backend, WGMMA lowering, DXA lowering or attention support is claimed by P0.

The successful native retry reused dependency build products from its earlier
attempt (Ramulator built with GCC 12; simulator completed with GCC 11). Final
performance baselines should use a fresh build with the pinned host environment.
