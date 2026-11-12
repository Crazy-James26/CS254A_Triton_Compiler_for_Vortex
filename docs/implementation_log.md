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
