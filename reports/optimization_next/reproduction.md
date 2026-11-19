# Reproducing R6–R10 and the final selected matrix

Use the existing project at /home/jameszhang23/CS254/Triton_2_Vortex_Compiler.
Keep source/reports/results in home. Build/run only in allocations on prepared
c00–c05 own scratch. compute_env.sh currently registers c00/c02/c03/c04; c00 is
draining, so current runs use c02/c03/c04. Scratch is node-local. Do not point
an unprepared node at another node's identically named path.

The toolchain/source pins are in environment.lock. The selected hardware is
experiments/configs/vortex.json: one RV32 core,16 resident warps, four threads
per warp, issue width4,16KiB local memory, TCU/WGMMA/DXA enabled. Four warps
per compiled CTA are distinct from the16 resident warps. These overrides match
the upstream multicast regression, not the global ordinary-core defaults.

The exact45 final command policies and shapes are in R10_final.json. Indices:
GEMM64 through1024 occupy0–14 (T1,T2,T3 for each size). Attention S64 through
1024 occupies15–44 (D64 then D128, each T1,T2,T3). Index42 is T1 S1024D128;
39 is T1 S1024D64. The registry R10_final_submission.json records actual nodes,
array IDs, original/retry selection, resource requests, input hashes and source
hash. It is frozen selection evidence, not a request to resubmit all old jobs.

From the project root, rerun one chosen cell in a new allocation, for example:

```bash
sbatch --qos=normal --nodelist=c04 --array=42 --time=01:05:00 \
  scripts/optimization_round.slurm \
  --manifest /home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/configs/R10_final.json \
  --timeout 3600
```

Every simulation requests8 CPUs and1GiB. This is one simulated core; host CPU
allocation does not change the machine. Use1200-second worker deadlines for new
small tests and the authorized3600-second limit for unsuccessful/large retries.
The65-minute Slurm limit leaves room for CPU reference work and archiving. A
worker deadline includes compilation and the driver process. Float64 reference
time is recorded separately. Use the account's permitted default normal QOS:
low-priority jobs were actually preempted. Never restart a still-live task just
because an observation times out. Check squeue/sacct for the same job handle.

The runner creates r10-<job>-<task> under own scratch, retains generated stages
in home, archives compile/cache content, checks the archive and retires that
workspace. Source hash bd302af1536d6d996bbf413a13aabe4f9f115cc29708eec8ed29e66f7d4f9e68
identifies the final backend/benchmark/baseline/kernel source. R10_v3 keeps the
accepted small-probe snapshot. R6_v3/R7_v2/R8_v7/R9_v1 preserve earlier accepted
versions, with rejected versions alongside them. Existing laboratory checkouts
are not modified. A replay gets a new job/run ID and does not automatically
replace published selections in the final registry.

Correctness is a complete elementwise comparison against float64 references
from identical FP16 inputs: abs(error)<=0.003+0.003*abs(reference). Records retain
output element count/shape, output/reference hashes, error metrics, actual cycles
and independent tensor/DMA counter checks. Failed outputs are retained. There
is no CPU substitute for a timed device run. T0/native timeouts remain missing
cycles even if a different compiler variant completes.

To rerun the latest43 compiler checks in isolated device processes:

```bash
sbatch --qos=normal --nodelist=c04 scripts/optimization_round.slurm checks \
  R10_CHECK test_paired_b PairedB OuterA FirstLoadPipeline FullAttention DirectB PairedCopy T1Attention
```

These cover aliasing, live observers, intervening writes, zero/negative/bounded/
odd/even/tail loops, full attention output, scalar fallback and all65536 FP16
copy patterns. Original exp/cast bit proofs are retained under R8_CHECK and
R8's acceptance report; they are not silently replaced by a looser tolerance.
The repeat manifest R10_repeat.json runs six key cells with one warmup and three
fresh-device measurements. Warmup prepares host/compiler caches, not persistent
device caches. The45 final rows each have one primary sample.

To regenerate current progress, without rerunning simulations:

```bash
python3 scripts/report_r10.py
python3 scripts/report_final_optimization.py --draft
sbatch scripts/final_report.slurm --draft
```

The plotting job uses the retained c04 report-env (NumPy2.2.6/Matplotlib3.10.3),
with temporary font/cache files only in its own scratch. For publication, omit
--draft only after all45 final cells and repeat validation pass. The report
script refuses a premature final report. Its completed delivery snapshot is
immutable on later re-analysis. Figures final_*.png/pdf/svg are generated from
the selected summary, never from estimated cycles. The older fig1–fig8 files
and P6_report_snapshot.md remain historical evidence.

Reports use device cycles for speedup; host wall times differ by node and setup.
TCU/DXA event counts do not establish utilization or overlap, so utilization is
null. Attention uses4BHS²D dense-equivalent FLOPs for every curve; actual causal/
padded tensor work differs. There is no MHz/TFLOPS assumption or RTL timing claim.
Native GEMM is the pinned upstream kernel; Native attention is the unfused local
implementation documented in compiler_scope.md. Its speedups include fusion,
causal work elimination and intermediate rounding-order effects.


The recorded Git HEAD identifies the base checkout. Actual R6–R10 edits are
identified by the full frozen source hash and archived source; HEAD alone does
not contain these uncommitted research changes. Short report jobs may use
--qos=low if the account's normal memory quota is occupied; simulation retries
prefer normal when available. This queue choice changes scheduling, not hardware.


Earlier BK/local-memory tile scans remain in the historical
experiments/summaries/tile_ablation.csv and reports/P6_report_snapshot.md.
They are measurements of those earlier compiler versions, not substituted
points on the final-source curves. The final policy table and every selected
invocation are in the new report and R10_final.json.
