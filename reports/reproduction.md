> Historical P0–P6 snapshot. Current R6–R10 results and commands are in
> [the final report](final_report.md) and [current reproduction](optimization_next/reproduction.md).

# Reproducing the experiments

The canonical checkout is `/home/jameszhang23/CS254/Triton_2_Vortex_Compiler`.
Run jobs through Slurm on c00–c05; source, reports and durable logs stay in home.
Node scratch is local, not shared. The existing coursework checkout is not used
as the writable implementation tree.

## Versions and prepared environments

`environment.lock` pins Vortex, Triton and every inspected submodule. The actual
hardware macros/hash are in `experiments/configs/vortex.json`; actual package,
header, compiler and runtime hashes are in `experiments/configs/node-c*.json`.
The immutable local Vortex toolchain is `/home/jameszhang23/CS254/vortex-tools`
(LLVM 20.1.8 with Vortex target features). Triton 3.3.1 supplies LLVM 21 for TTIR.
These LLVM C++ objects are never linked together.

`scripts/bootstrap_sources.py` populates pinned `external/` checkouts using the
lab's local Git objects. `scripts/prepare_node.slurm` builds a clean c03 runtime,
installs Triton 3.3.1/NumPy 2.2.6 in scratch and registers the external backend.
It requires the pinned submodules and the existing Vortex toolchain. It ends
with the unchanged native tensor/DXA smoke. `scripts/replicate_node.slurm` copies
only the reusable environment to c04 while this project's c03 allocation exists,
then verifies native cycles there. Exact Python dependencies are captured on
each used node; plotting uses a separate NumPy/Matplotlib environment.

`scripts/compute_env.sh` knows the prepared c00/c03/c04 paths. A different node
needs preparation and a verified environment entry before running a job. Do
not point another node at a scratch path merely because the pathname is equal.

## Device checks and fixed cases

From the project root, submit the checked scripts, for example:

```bash
sbatch scripts/p4.slurm
sbatch scripts/p5.slurm
sbatch scripts/p5_math.slurm
sbatch scripts/p6_regress.slurm
```

The regression launcher isolates each device lifetime. Running a whole imported
device test suite in one process is unsupported by the pinned SimX reopening
behavior; the driver raises an explicit error before a second lifetime.

The unified runner can be called inside an allocation after sourcing the compute
environment. For example, on an already prepared node:

```bash
source /home/jameszhang23/CS254/Triton_2_Vortex_Compiler/scripts/compute_env.sh
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/manual-${SLURM_JOB_ID}
export TRITON_VORTEX_WORK="$work/compile" TRITON_CACHE_DIR="$work/triton-cache"
mkdir -p "$TRITON_VORTEX_WORK"
"$python" /home/jameszhang23/CS254/Triton_2_Vortex_Compiler/benchmarks/run.py \
  --build "$TRITON_VORTEX_BUILD" --scratch "$work/cases" --phase P6 \
  --implementation triton_t2 --case gemm_64 --timeout 600 --warmup 1 --repeats 3
```

Cases and seeds are fixed in `benchmarks/cases/`. `--resume` skips only an exact
matching completed PASS/UNSUPPORTED key; it does not skip TIMEOUT or failed work.
The parent kills the entire worker group on a deadline. Deterministic input I/O
is removed after a completed record, while failed output evidence and compiler
stages are retained in home. Larger deadlines must be stated in the raw record.

GEMM defaults are BM=16, BN=8, BK=16. T0/T1/T2 select SIMT, WGMMA, and
WGMMA+DXA. Attention accepts `--attention-config split32`, `full`, or `full_fast`:
the first uses split output/libm, the second local reuse/full output/libm, and
the third additionally enables the checked FP32 exp approximation. Default
attention measurements use full_fast. The standalone compiler defaults to libm.

`scripts/p6_gemm.slurm`, `p6_repeat.slurm`, `p6_attention.slurm`,
`p6_correctness.slurm` and `p6_tiles.slurm` reproduce the final experiment groups.
The first extended c03 jobs were preempted; complete replacement jobs override
only the node/array selection. All script versions and raw logs are retained.
The native artifact registry points to checksummed binaries copied to prepared
node environments; rebuild with `scripts/build_native.py` if those are absent.

## Figures, tables and selection

After `scripts/p6_report_env.slurm` prepares the isolated plotting environment:

```bash
sbatch scripts/p6_plot.slurm
```

This reads existing JSONL and regenerates `final_results.csv`, matched speedups,
tile ablations, selected-run tables, a data-hash manifest and eight figure types
in PNG/PDF/SVG. It performs no device execution. The final run requires all 16
primary T2 statuses; `REPORT_DRAFT=--draft` permits a provisional preview.

Selection uses the latest recorded phase/source group, then passing non-warmup
seed-0 random samples within that group. The median and range retain the actual
sample count. An old short timeout is not erased by a longer successful rerun.
All analysis uses `benchmarks.records.load_records` to honor P1 correction rows.
Only matching timed runs can form speedups. Functional steps, interrupted work
and missing measurements cannot become a zero-cycle performance point.

The six required plots are figures 1–6. Figure 6 explicitly shows measured
event counts and resources because utilization counters were not collected.
Figure 7 separates first compilation hashes from cache reuse; figure 8 retains
the full correctness/timeout matrix. T3 is visibly unimplemented.

## Exploratory RTL and cleanup

RTL uses the installed Verilator 5.028 and the same generated device kernel.
`scripts/p6_rtl.slurm` supplies the missing TLB package explicitly and retains
upstream warnings with `-Wno-fatal`. The generated-model build exposed a padding
read beyond a temporary array; `p6_rtl_diagnose.slurm` preserves the original,
and `p6_rtl_resume.slurm` checks 4100 independent 138-bit selections before
zero-extending the four reviewed generated temporaries. No RTL or kernel source
is changed by this workaround. Raw model and padding hashes are retained.
The recorded attempt did not reach kernel execution: further generated FPU DPI
array-bounds errors remained after the reviewed LSU repair. Bounds checks were
not disabled. This is a failed RTL build attempt, with no numerical/timing pass.

`scripts/archive_compilations.py --phase P6 --clean` must run on the owning
compute node. It protects numeric IDs of active array tasks, checksum-archives
retired compiler/cache evidence into home, then removes only project-owned
scratch. Keep live jobs and the reusable node environments. Cleanup records are
in `experiments/cleanup.jsonl`; raw logs and the original supplied documents
are preserved.
