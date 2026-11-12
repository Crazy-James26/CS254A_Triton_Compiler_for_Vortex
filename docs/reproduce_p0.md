# Reproducing P0

Source pins and target settings are in environment.lock. The original proposal
and plan remain unmodified in doc/. The repository's external/ copies are clean
upstream checkouts and are not vendored into project history.

```bash
cd /home/jameszhang23/CS254/Triton_2_Vortex_Compiler
python3 scripts/bootstrap_sources.py
sbatch scripts/p0.slurm
sbatch scripts/p0_frontend.slurm
```

The native job requests c00, 4 CPU, 8GB and two hours using jcgroup/low. The
frontend job requests 1 CPU/2GB/30 minutes. Override the script's nodelist at
submission if another c00–c05 node is more suitable. Do not pass all six names
to --nodelist with nodes=1: Slurm interprets the list as required nodes.

Both scripts allocate project-specific scratch paths keyed by Slurm job ID.
Source remains in home, with a disposable scratch copy for upstream dependency
recipes that write outputs beside their sources. Configure-generated build
trees and simulator working files remain in scratch. Per-command logs and
manifests are written directly into home experiments/runs/P0/.

The toolchain is the existing `/home/jameszhang23/CS254/vortex-tools` installation.
The native script selects system GCC/G++ (11.4 on c00), plus shared Boost 1.82.0
and libpng 1.6.39 paths in scripts/host_env.sh. Compiler-rt, libc and the RV32 GCC
sysroot are taken from that Vortex tool directory. A fresh machine needs the
pinned Vortex prebuilt release installed per upstream docs first.

After a native job succeeds, submit the verification script with its scratch
path and job dependency:

```bash
sbatch --dependency=afterok:NATIVE_JOB_ID \
  --export=ALL,P0_WORK=/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-NATIVE_JOB_ID \
  scripts/p0_verify.slurm
```

This checks kernel aliases and ELF headers, records fully resolved configuration,
and repeats each native test twice. Builds use different directories for default
SIMT and WGMMA/DXA. No functional-mode cycles are used. P0 ordinary FP32 and
tensor FP16/FP32 smokes are separate correctness checks, not a fair speedup
comparison.

To retry a failed native step on the same node, set P0_WORK to that run's existing
scratch path when resubmitting p0.slurm. The runner writes a new home log directory
and manifest; it never overwrites prior experiment evidence. If changing host
compiler, a clean build is preferable for a final reproducibility run.

The frontend script installs triton==3.3.1 and numpy==2.2.6 into scratch, records
the package freeze, generates TTIR without choosing a GPU driver, and removes
download cache after success. It can reuse an existing scratch environment via
TRITON_VENV. Keep its Python path while later compiler work still uses it.

No tests should run on the login host. Metadata collation (record_p0.py) and
documentation updates do not launch a simulator or compiler.
