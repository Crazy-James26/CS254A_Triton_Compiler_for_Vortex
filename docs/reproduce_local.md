# Reproducing on a workstation

The original runs used Slurm nodes c00–c05 and node-local scratch. The same
pinned sources, toolchain release and hardware configuration also build on a
single Linux workstation. The timed simulator is deterministic, so a correct
local build returns the archived device cycles exactly.

## Requirements

- The Vortex v3.0.1 prebuilt toolchain (LLVM 20.1.8, RV32 GNU toolchain, libc32,
  libcrt32) in `~/tools/vortex`, or set `TRITON_VORTEX_TOOLS`.
- GCC, CMake, make, rsync, git and Python 3 with `venv`.
- About 2 GB of disk for `external/`, `.venv/` and `build/`, all of which are
  ignored by Git.

## Setup

```bash
scripts/local_setup.sh
source scripts/local_env.sh
```

The setup script fetches the pinned sources, creates a Python 3.10 environment
with `triton==3.3.1` and `numpy==2.2.6`, builds the timed SimX runtime with the
tensor/DXA configuration and builds the native baselines. It stops unless the
upstream `sgemm_tcu_wg_dxa_mcast` 64×64×64 smoke reports 86,043 cycles, the
archived value.

Two host-only changes are applied to the build copy under `build/local/vortex`,
never to `external/`: the configure script accepts Ubuntu releases newer than it
lists, and `-Werror` is removed from the simulator Makefiles because GCC 15
warns inside third-party headers. Neither changes the simulated model.

`scripts/local_env.sh` sets `TRITON_VORTEX_LOCAL=1`, which lifts the checks that
restrict execution to c00–c05 and `/scratch/jameszhang23`. Without it the
compiler, driver and runner behave exactly as on the cluster. Local evidence is
written under `experiments/local/` so the archived ledger
`experiments/results.jsonl` is never appended to.

## Running

```bash
# every unit and device test, one process per test
$python scripts/local_tests.py --jobs 6

# rerun cells of the final table and compare with the archive
$python scripts/local_matrix.py --manifest experiments/configs/R10_final.json \
    --phase L0_REPRO --jobs 6 --case gemm_64 --case attention_s64_d64
$python scripts/local_compare.py --phase L0_REPRO

# matched baselines, ablation, tile sweep and wider inputs
$python scripts/local_matrix.py --manifest experiments/local/manifests/matched.json --jobs 6
$python scripts/local_matrix.py --manifest experiments/local/manifests/inputs.json --jobs 6
$python scripts/autotune.py select --phase L0_REPRO --phase L3_MATCHED
$python scripts/local_report.py     # writes reports/local_verification/
```

RTL cross-check (optional, needs the toolchain's Verilator):

```bash
scripts/local_rtl_setup.sh           # builds build/local/build_rtl
$python scripts/local_rtl_check.py   # writes experiments/local/rtl/crosscheck.json
```

After changing the compiler, baselines or benchmarks,
`python3 scripts/verify_repository.py` reports "measured core source changed".
That is the intended result: the archived measurements belong to the frozen
source. `--allow-changed-core` runs the remaining checks and prints the mismatch.

One simulation uses one host thread. On a six-core desktop running several jobs
at once the simulator advances 60–120 thousand device cycles per second: Triton
shapes up to 256 finish within minutes, 512 in 5 to 25 minutes and 1024 in one
to three hours. The hand-written attention pipeline with libm exp is about
eight times slower than that.

## Environment variables

| Variable | Meaning |
| --- | --- |
| `TRITON_VORTEX_LOCAL` | `1` lifts the cluster node and scratch-path checks |
| `TRITON_VORTEX_TOOLS` | Vortex toolchain directory |
| `TRITON_VORTEX_BUILD` | configured Vortex build directory |
| `TRITON_VORTEX_EVIDENCE` | root for `results.jsonl` and `runs/` (default `experiments/`) |
| `TRITON_VORTEX_NATIVE_REGISTRY` | JSON registry of built native baselines |
