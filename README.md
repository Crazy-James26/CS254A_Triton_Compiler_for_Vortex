# Triton Compiler for Vortex

Jiahao Zhang and Qiangsheng Yin · CS254A course project

A compiler backend that runs [Triton](https://github.com/triton-lang/triton)
kernels on [Vortex](https://github.com/vortexgpgpu/vortex), the open-source
RISC-V GPU.

## What it does

- **Compiles Triton to Vortex.** The backend lowers a supported subset of
  Triton's tensor IR to C++ for the threads of a Vortex block and builds an
  RV32 binary with the Vortex LLVM toolchain. Lowering follows the operations
  and loops of the input; it does not select hand-written kernels by name.
- **Uses the Vortex accelerators.** `tl.dot` becomes the WGMMA instruction of
  the tensor unit. Tile loads that are rectangles of a matrix become transfers
  of the DXA tile loader, with optional prefetch of the next tile.
- **Runs and checks the result.** GEMM and fused causal attention run on timed
  SimX, the cycle-level Vortex simulator, and every output is compared with a
  CPU reference.
- **Compares with hand-written kernels.** The same runner measures
  hand-written Vortex kernels for GEMM and attention.

The results are in the [course report](reports/course_report.md) and the
[complete experiment report (中文)](reports/experiment_report_zh.md).

## Setup

You need Linux with GCC, CMake, make, rsync, git and Python 3, and the Vortex
v3.0.1 prebuilt toolchain in `~/tools/vortex` (or in `$TRITON_VORTEX_TOOLS`).
No GPU is needed.

```bash
scripts/local_setup.sh        # about 5 minutes and 2 GB
source scripts/local_env.sh
```

The script fetches Vortex and Triton at the commits in `environment.lock`,
builds the simulator and the hand-written baselines, and creates the Python
environment. Everything it creates stays inside this folder and is ignored by
Git. Details are in [docs/reproduce_local.md](docs/reproduce_local.md).

## Use it

```bash
# run the tests (239 tests, about 5 minutes)
$python scripts/local_tests.py
$python scripts/local_tests.py --match test_wgmma

# compile the GEMM kernel and print the time of each stage
$python scripts/compile_time/measure.py gemm build/cache/gemm

# run benchmarks on the simulator
$python scripts/local_matrix.py --manifest experiments/configs/R10_final.json --case gemm_256
$python scripts/local_matrix.py --manifest experiments/local/manifests/matched.json
```

A manifest lists benchmark cells: a case from `benchmarks/cases/`, an
implementation and the compiler options. New records go to
`experiments/local/`.

| Implementation | Meaning |
| --- | --- |
| `triton_t0` | Generated code, plain thread loops |
| `triton_t1` | Generated code with WGMMA |
| `triton_t2` | Generated code with WGMMA and DXA |
| `triton_t3` | T2 that also fetches the next tile while multiplying |
| `native_*` | Hand-written Vortex kernels for comparison |

Shapes up to 256 finish within minutes. N = 1024 takes one to three hours.

To check the archived records without a simulator:

```bash
python3 scripts/verify_repository.py --allow-changed-core
```

The original runs used a Slurm cluster. Its job scripts and paths are described
in the [reproduction guide](reports/optimization_next/reproduction.md).

## Reproduce the reported results

```bash
scripts/reproduce_report.sh quick   # GEMM N and attention S up to 256: about 10 minutes
scripts/reproduce_report.sh full    # adds 512, 1024 and tier T0: about 2 hours
```

The script reruns every measurement of the final report on the simulator and
prints the cycle counts as tables: GEMM (generated code and five hand-written
variants), attention, the tiers, the runs at tile depth 128, and the per-block
profiles. The simulator is deterministic, so each count must equal the value
recorded in `experiments/local/manifests/report.json`. Only the records of the
new run are compared, not the earlier ones kept in this repository. A value
that differs is printed with the recorded one beside it, and the last line
counts equal, different and missing values:

```
56 values equal the recorded ones, 0 differ, 0 expected runs are missing (quick mode).
```

Times are for 12 cores; `JOBS=4 scripts/reproduce_report.sh quick` limits the
number of simulations that run at once.

## Layout

```text
backend/vortex/   the compiler: lowering, tile analysis, Triton backend, device helpers
kernels/          Triton kernels: GEMM, attention, vector add, copy
baselines/        CPU references and hand-written Vortex kernels
benchmarks/       benchmark cases and runner
tests/            unit and device tests
scripts/          setup, test and benchmark runners, cluster jobs, analysis
experiments/      configurations and raw run records
reports/          reports, tables and figures
doc/, docs/       proposal, plan, implementation log and notes
```

## Limits

- Simulation only, with one hardware configuration (`experiments/configs/vortex.json`).
- A tested subset of Triton 3.3.1. Unsupported code stops with a compile error.
- Kernels are launched through the benchmark runner and the tests, not through
  Triton's usual `kernel[grid]` call.
