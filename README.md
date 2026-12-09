# Triton Compiler for Vortex

Jiahao Zhang and Qiangsheng Yin · CS254

A research compiler prototype that lowers a supported Triton TTIR subset to
cooperative C++, then uses Vortex LLVM to produce RV32 device binaries. The
evaluation covers GEMM and fused causal attention using WGMMA, DXA staging and
two-stage prefetch. Lowering follows the input operations and loops rather than
selecting handwritten kernels by function name.

Start with the **[course report](reports/course_report.md)**: what was
reproduced, adapted and new, and the verified comparison against hand-written
kernels. Read the **[complete experiment report (中文)](reports/experiment_report_zh.md)**
for project goals, hardware/software settings, P0–P6 implementation, every
optimization round R1–R10, unsuccessful attempts, final comparisons and the
repository-relative locations of the evidence.

## Results

The frozen final evaluation has **45/45 passing T1/T2/T3 measurements**:
GEMM64–1024 and attention S64–1024, D64/D128, B1/H8. The full matrix including
Naive/T0 and Native has **66 PASS and 9 one-hour TIMEOUT** results. A timeout
has no measured cycles and is not counted as a correctness pass.

| Workload | T1 cycles | T2 cycles | T3 cycles | Native cycles |
| --- | ---: | ---: | ---: | ---: |
| GEMM1024 | 404,874,013 | 224,117,717 | 262,262,507 | 354,166,373 |
| Attention S1024 D64 | 532,480,304 | 416,964,137 | 517,407,598 | TIMEOUT (1 h) |
| Attention S1024 D128 | 763,656,182 | 692,296,489 | 726,237,901 | TIMEOUT (1 h) |

T2 is fastest among T1/T2/T3 at all 15 shapes. T3 has real prefetch but
remains slower than T2. Its final GEMM1024 result also takes about 3.3% more
cycles than its historical R5 selection.

**Comparison with hand-written kernels (corrected 2026-12-06).** The Native
columns above are not like-for-like baselines. Native GEMM stages 8 columns of
K per DXA transfer and T2 stages 64, so the 1.58× at GEMM1024 is mostly tile
depth. Native attention calls libm `expf` and the compiled kernels use a
polynomial. With those matched
([tables](reports/local_verification/README.md)):

- GEMM at equal tile depth 64: T2 runs at 95% (N=64) to 122% (N=2048) of the
  hand-written multicast kernel's speed; at depth 8 it runs at 61–77%
  (N=64–1024). Measured causes (`scripts/gemm_causes/`, course report section
  5.1.1): DXA multicast costs the hand-written kernel 10–28% in this
  configuration and its depth-64 version passes A through memory (3–8%);
  without those two costs T2 is at 74% (N=64) to 100% (N=1024) of it. At depth
  8, T2 reloads its accumulator from local memory for every K tile (32–39%).
- Attention against the hand-written pipeline with the same exp and FP16
  rounding: T2 runs at 65% (S=64, D=64) to 113% (S=1024, D=128) of its speed.

All timings are **timed SimX cycles**, with complete CPU output comparison.
They are not RTL, FPGA-board or host wall-time measurements. Native GEMM uses
the pinned official kernel. Native attention is our unfused reference; its
comparison includes fusion, causal work elimination and rounding-order effects.
Naive/T0 is compiler-generated SIMT, not a separately tuned handwritten kernel.

- [All 75 results: CSV](experiments/summaries/R6_R10_final.csv) · [JSON](experiments/summaries/R6_R10_final.json)
- [Final English report](reports/final_report.md) · [45-cell selected matrix](reports/optimization_next/R10/final_matrix.md)
- [Independent delivery audit](reports/optimization_next/delivery_verification.json)
- [Figures: PNG, PDF and SVG](reports/figures/)

## Tested target and scope

The fixed model is **one RV32 core, 4 threads/warp, 16 resident warps, issue
width 4 and 16 KiB local memory**, with TCU/WGMMA/DXA enabled. Each compiled
CTA uses four warps. These settings follow the upstream multicast GEMM
regression, not Vortex's unmodified global defaults. All final variants run on
this same model. Eight host CPUs per simulation do not mean eight GPU cores.

The prototype supports tested masked memory operations, pointwise expressions,
loops, reductions and FP16-input/FP32-accumulator dots. Unsupported forms fail
explicitly. Full TritonGPU lowering, standard `kernel[grid]` integration,
arbitrary Vortex configurations and multi-core performance are not established.
RTL construction did not reach kernel execution on the cluster; a later local
Verilator build runs four generated binaries, all matching the CPU reference
([RTL table](reports/local_verification/README.md)). See [scope and baseline
provenance](reports/compiler_scope.md).

## Repository

```text
backend/vortex/       TTIR lowering, target compiler and runtime helpers
kernels/              Triton kernels
baselines/            CPU references and Vortex native implementations
benchmarks/           Cases, isolated workers and result recording
tests/                Compiler/runtime regression cases
scripts/              Pinned-source bootstrap, Slurm jobs, audits and analysis
doc/                  Original proposal/plan and phase/round goals
docs/                 Phase notes and implementation log
experiments/          Configurations, raw records, source snapshots and summaries
reports/              Reports, acceptance evidence and figures
environment.lock      Upstream commits, tool versions and recorded environment
```

The [proposal](doc/Triton_Compiler_for_Vortex_Proposal.pdf) and
[original implementation plan](doc/Triton%20Compiler%20for%20Vortex%20Implementation%20Plan.md)
are byte-identical to the supplied documents. Their checksums are in
[doc/source_manifest.json](doc/source_manifest.json).

## Inspect the delivered results

No GPU runtime is required to read the reports or verify the repository data:

```bash
python3 scripts/verify_repository.py
```

This checks the frozen raw-data hash, original documents, 75 result statuses,
45 selected numerical passes, round gates and the new report's relative links.
It does not rerun simulations or replace the full recorded device audit.

## Local verification (2026-12-06)

Everything also builds and runs on one Linux workstation; see
[docs/reproduce_local.md](docs/reproduce_local.md). Rerun cells of the final
table return the archived cycle counts exactly. That pass also fixed a missing
barrier after global stores (the final benchmark kernels were unaffected),
tightened the numerical tolerance to 0.001, added equal-configuration
baselines, a same-flag T1/T2/T3 ablation, measured tile selection, TCU/DXA
utilization from counters and the RTL cross-check. Results are generated into
[reports/local_verification/](reports/local_verification/README.md) from
`experiments/local/results.jsonl`.

On that source `python3 scripts/verify_repository.py` reports "measured core
source changed", which is correct: the frozen archive belongs to the earlier
source. `--allow-changed-core` runs the other checks.

## Reproduce device experiments

The original runs use the laboratory Slurm cluster, nodes c00–c05, a prepared
Vortex LLVM toolchain and per-node scratch environments. The checked job scripts
retain those cluster paths. A fresh clone needs environment/path preparation;
it is not an environment-independent installer.

1. Inspect [environment.lock](environment.lock) and [the P0 environment notes](docs/phases/P0_environment.md).
2. Fetch the pinned Vortex/Triton sources with `python3 scripts/bootstrap_sources.py`.
3. Prepare the toolchain and node environments following the [reproduction guide](reports/optimization_next/reproduction.md).
4. Use [the final 45 policies](experiments/configs/R10_final.json) for selected reruns.

For example, from the project root on the prepared cluster:

```bash
sbatch --qos=normal --nodelist=c04 --array=42 --time=01:05:00 \
  scripts/optimization_round.slurm \
  --manifest "$PWD/experiments/configs/R10_final.json" --timeout 3600
```

Index 42 is T1 S1024D128. Each new attempt has its own run ID and does not
automatically replace the frozen published selection. Keep source, reports and
durable evidence in home; build and simulate in project-owned node scratch.
Archive and verify useful evidence before retiring completed intermediates.

## Experiment history

- [P0–P6 goals](doc/goals.md) · [historical P6 report](reports/P6_report_snapshot.md)
- [R1–R5 goals](doc/optimization_goals.md) · [R1–R5 report](reports/optimization/summary.md)
- [CPU scaling and 20-minute retries](reports/baseline20/) · [one-hour retries](reports/baseline60/)
- [R6–R10 goals](doc/optimization_goals_R6_R10.md) · [round reports](reports/optimization_next/)
- [Implementation log](docs/implementation_log.md)

R1–R10 are complete. [R11](doc/R11_proposed_goal.md) is a proposed matched-tile
T3 study and has not started. Historical documents preserve the status at their
own delivery dates; use the complete report and final CSV for current results.

See [repository delivery notes](docs/repository_delivery.md) for packaging,
excluded dependencies/intermediates and the distinction between the frozen
experiment source and later documentation commits.
