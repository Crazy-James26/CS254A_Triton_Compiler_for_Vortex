> New simulations now request eight CPUs and use a1200-second process deadline.
> Historical R1–R5 measurements used longer budgets; their frozen data remain
> unchanged. The current full matrix and CPU scaling evidence are in
> [baseline completion](../baseline20/coverage.md) and [CPU measurements](../baseline20/cpu_scaling.md).

# Reproducing the optimization rounds

Run from `/home/jameszhang23/CS254/Triton_2_Vortex_Compiler`. Use the pinned
environments in `environment.lock` and `scripts/compute_env.sh`. c00/c02/c04 are
prepared; c03 is also prepared but slower for these single-process simulations.
Each independent SimX process requests one CPU and 1 GiB. c04 allocates a whole
physical core as two logical threads. More allocated CPUs do not speed up the
single simulated core; independent cases are submitted concurrently.

For example, Slurm job647766 requests/allocates one CPU on c00, while identical
job647767 requests one and allocates two logical CPUs on c04. At 09:18 UTC on
2026-11-12 their batch steps had accumulated about 80/81 CPU minutes after
about 81 elapsed minutes, consistent with one busy host core per simulation.
Observed peak resident memory was approximately 98/103 MiB; each allocation
reserves 1 GiB. Redundant copies are stopped after one full numerical PASS.

All results here use timed SimX with one modeled GPU core, 16 warps, four threads
per warp, and 16 KiB local storage. Host duration is separate from device cycles.
No RTL or FPGA measurement is implied. A fresh device process is used per case
because the pinned SimX cannot safely reopen devices in one process. Warmup
therefore prepares host/compiler caches, not persistent simulated-device caches.

## Run individual cases

Optimized T2 GEMM uses BK64 and conservative synchronization:

```bash
sbatch --nodelist=c04 scripts/optimization_case.slurm --phase REPRO \
  --implementation triton_t2 --reuse-local-buffers --gemm-bk 64 --case gemm_1024
```

T3 uses compiler-generated two-stage DMA and optional block-major barrier elision:

```bash
sbatch --nodelist=c04 scripts/optimization_case.slurm --phase REPRO \
  --implementation triton_t3 --reuse-local-buffers --relax-readonly-sync \
  --gemm-bk 64 --case gemm_1024
```

T1's 1024 control retains conservative synchronization:

```bash
sbatch --nodelist=c04 scripts/optimization_case.slurm --phase REPRO \
  --implementation triton_t1 --reuse-local-buffers --pack-dot-b \
  --gemm-bk 64 --case gemm_1024
```

For attention, use the exact flags in [the frozen selection](R5_selection.json).
For example, T2 D64 selects BN32/NRC16:

```bash
sbatch --nodelist=c04 scripts/optimization_case.slurm --phase REPRO \
  --implementation triton_t2 --reuse-local-buffers --direct-b-views \
  --relax-readonly-sync --attention-layout k_major --attention-bn 32 \
  --wgmma-nrc 16 --case attention_s1024_d64
```

T2 D128 uses BN8/full output/NRC16. T3 D64 uses BN8/full output/NRC8. T3 D128
uses BN8/BO64/NRC16. Set `--attention-bo 64` for the latter. Use B=1/H=8, FP16
inputs and FP32 accumulation as specified by the case registry. The common
runner computes float64 references from the already-quantized inputs and checks
every output with `abs(error) <= 0.003 + 0.003*abs(reference)`; compiler regressions
use the tighter 1e-4 criterion. Near-zero references can produce large maximum
relative errors; all error metrics are retained without clipping.

Large processes have a 13800-second parent deadline and a four-hour allocation.
They must return a CPU-checked result; increasing a deadline is not a device
speedup. New default sweeps exclude retired 2048. Historical 2048 data remain in
the original snapshot. Explicit case flags are recommended for reproducibility.

Do not interpret the pinned runtime's ten-second CP warning as a completed
timeout. Its poll loop prints "nothing is executing" solely because the target
command has not retired after ten host seconds, even for successful long runs.
Keep the warning in logs and use the final process status, measurement and
whole-output CPU comparison to classify the attempt. Scheduler preemption and
intentional cancellation retain distinct statuses with null device cycles.

## Regenerate the reports

After all required results complete, the report job atomically creates
`experiments/snapshots/R1_R5_results.jsonl` using `analyze.py --freeze`. Incomplete
coverage refuses to create a snapshot or final artifacts. The pipeline reads
that snapshot when present, so later REPRO runs cannot silently change the
delivered curves.

```bash
sbatch scripts/optimization_report.slurm
```

This regenerates CSV/Markdown, four figures in PNG/PDF/SVG, and an independent
coverage/counter/binary audit. It also checks the original P0–P6 snapshot against
its original SHA256. Detailed commands, generated C++, LLVM IR, assembly, ELF,
metadata, numerical metrics and failed attempts remain under `experiments/runs`.

`coverage.csv` and `coverage.md` combine the selected optimization points with
the retained Native/T0 measurements. They disclose the full 75-cell matrix,
including 14 unmeasured cells and 14 historical timeouts. Their 47 complete
cells are a different scope from the forty-point optimization acceptance gate.

## Re-run correctness checks and cleanup

```bash
sbatch scripts/optimization_regress.slurm
sbatch --export=ALL,TRITON_OPT_PHASE=REPRO,TRITON_OPT_RELAX=1 scripts/optimization_pipeline.slurm
sbatch --export=ALL,TRITON_OPT_PHASE=REPRO,OPT_NRC=16 scripts/optimization_layout.slurm
```

After a round's jobs finish, `optimization_cleanup.slurm R1` (or R2–R5) archives
its compiler/cache evidence with checksum checks and removes only retired
project-owned scratch workspaces. Submit on the same node that ran the jobs.
Active allocations and reusable tool/runtime environments are skipped. Cleanup
records are appended to `experiments/cleanup.jsonl`; raw result logs stay in home.

Retired cache copies were further compressed during a home-quota incident.
`experiments/archive_storage.json` lists each checked archive and SHA256. For
those directories, extract `cache.tar.gz` inside its containing directory to
restore the original cache tree. Measured per-case C++/ELF, raw logs and
references were kept directly accessible. This saved 75496690 bytes without
discarding the cached contents.
