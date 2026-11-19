# Triton-to-Vortex development

The unmodified plan is `doc/Triton Compiler for Vortex Implementation Plan.md`.
Track phase goals and acceptance evidence in `doc/goals.md`. Finish each phase's
gate before starting the next; never report an unexecuted test as passing.

- Keep source code, reports, configurations, and durable experiment records in
  this home directory. Run builds and simulations through Slurm on c00–c05,
  using a project-specific directory under `/scratch/jameszhang23` on that node.
- Do not use another project's allocation or change/cancel its jobs. Select
  modest CPU and memory requests appropriate for the work.
- Pin upstream commits. Inspect upstream documentation, instructions, layouts,
  and ABI definitions before implementing against them. Preserve lab checkouts.
- Keep functional verification separate from timed simulation. Missing counters
  remain null. Record failed builds, timeouts, unsupported cases, and commands.
- Append substantive changes to `docs/implementation_log.md`; update the phase
  report with evidence and remaining work. Keep raw logs under experiments/.
- Use ordinary, readable Python/C++ with small interfaces. Comments should explain
  a constraint or decision; avoid boilerplate narration and unnecessary machinery.
- Clean only this project's unused scratch intermediates after preserving useful
  evidence. Never delete active builds, other projects' files, or raw result logs.
- Continue the requested R1–R5 optimization rounds in `doc/optimization_goals.md`.
  Finish at least five rounds; after each, record measured bottlenecks and the
  next objective. New sweeps exclude 2048 GEMM. Required 1024 cases need complete
  CPU-checked outputs and timed cycles; a timeout does not satisfy that gate.
- Following the user's CPU-scaling request, request eight host CPUs for each
  new simulation job and parallelize independent cases. The controlled current
  runtime experiment showed a modest host wall-time benefit; this is not eight
  simulated cores. c04 can allocate two logical threads per physical core.
  New benchmark attempts use a 1200-second process deadline; the user-authorized
  BASELINE60 retries of remaining timeouts use 3600 seconds per case.
- The user requested five further sequential optimization rounds after BASELINE60:
  R6–R10 are tracked in doc/optimization_goals_R6_R10.md. Wait for that baseline
  and its verification before compiler changes. Set one active goal per round,
  quantify its cycle target and correctness gate, then diagnose remaining costs
  and start the next round after acceptance. Do not count R1–R5 toward these five.
