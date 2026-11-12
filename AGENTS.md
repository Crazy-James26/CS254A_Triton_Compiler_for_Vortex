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
- P7 is optional and outside the current P0–P6 request.
