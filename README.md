# Triton Compiler for Vortex

Jiahao Zhang and Qiangsheng Yin — CS254 research project.

Original materials are in `doc/`: the proposal PDF and the implementation plan
are byte-for-byte copies of the supplied attachments. The initial delivery covers P0–P6; continuing optimization is tracked below.

See [phase goals](doc/goals.md), [implementation log](docs/implementation_log.md),
and [course report](reports/final_report.md) for progress and verification.

Source and reports live here in home. Builds, caches, simulation working files,
and temporary traces live in project-owned scratch directories on c00–c05;
Slurm assigns the compute resources. Durable logs are copied back to home.

The tested path is Triton source → canonical TTIR → generated cooperative C++ →
Vortex LLVM 20 → RV32 ELF/vxbin. It includes masked SIMT operations, loops,
FP16/FP32 WGMMA, eligible DXA staging and fused causal streaming attention.
Unsupported TTIR fails explicitly; standard Triton launch syntax is not integrated.

Use the checked Slurm scripts, not the login node, for compilation and execution.
[Reproduction instructions](reports/reproduction.md) explain environments,
individual cases, timeout/resume, numerical checks and plot regeneration.
[Primary coverage](reports/results_tables.md) retains all 16 required shapes,
including timeouts. [Raw records](experiments/results.jsonl) preserve failed and
interrupted attempts; [summaries](experiments/summaries/final_results.csv) contain
only supported measurements with missing metrics left empty.

## Continuing optimization

Five additional optimization rounds R1–R5 are complete (40/40 selected
timed/numerical measurements, including the required 1024 cases). See
the [full size/baseline matrix](reports/optimization/coverage.md) for the wider
scope: 47/75 cells have complete results; missing measurements and historical
timeouts remain explicit. See
[the round goals](doc/optimization_goals.md) and the evidence in
[R1](reports/optimization/R1.md), [R2](reports/optimization/R2.md),
[R3](reports/optimization/R3.md), [R4](reports/optimization/R4.md), and
[R5](reports/optimization/R5.md). The [optimization report](reports/optimization/summary.md)
links the selected measurements, compiler limitations and scheduling evidence;
[its reproduction guide](reports/optimization/reproduction.md) contains the
current launch flags and report commands. Proposed further work is recorded in
[the next-round goals](docs/next_optimization_round.md).
The original P0–P6 report is a retained delivery snapshot; its coverage counts
must not be read as the current optimization status. New acceptance requires
complete 1024 GEMM/attention verification; 2048 GEMM is no longer required.
