# P0–P6 goals and phase gates

The attached implementation plan is authoritative for scope. This checklist
tracks execution; it does not alter the original. Status vocabulary:
NOT_STARTED, IN_PROGRESS, COMPLETE. COMPLETE requires linked acceptance evidence.

| Phase | Goal | Acceptance gate | Status |
| --- | --- | --- | --- |
| P0 | Establish a reproducible Vortex v3.0/Triton environment and audit the compiler/hardware interface. | Pin commits/tools/build configuration; reproduce an ordinary native kernel and a native TCU/DXA kernel; establish ISA/ABI, launch, WGMMA layout, DXA/barrier, and timed-counter paths. | COMPLETE |
| P1 | Establish independent CPU references, native GEMM/attention, and a reproducible benchmark runner. | Small native GEMM and attention agree with CPU; all 6 GEMM and 10 attention cases are callable or explicitly unsupported; deterministic inputs, timeout/resume, raw results and error metrics are recorded. | COMPLETE |
| P2 | Implement actual Triton-source compilation and execution on Vortex. | copy, vector_add, elementwise, masked memory, and small SIMT GEMM pass; preserve TTIR/TTGIR where used, LLVM IR, assembly, binary; validate grid, indexing, ABI and runtime. No substitution with handwritten kernels. | COMPLETE |
| P3 | Lower tl.dot to WGMMA with correct operand/accumulator layouts. | GEMM 64/128/256 pass; all six main sizes and boundary cases receive explicit status; binary/counters prove WGMMA execution; preserve layout analysis and gemm_t1.csv. | COMPLETE |
| P4 | Add eligible DXA staging and correct synchronization. | Multiple shapes pass without deadlock or premature buffer reuse; descriptors/barriers documented; T1/T2 cycles compared under identical settings; record a synchronization/debugging failure and its repair if encountered. T3 pipelining is an enhancement. | COMPLETE |
| P5 | Support causal multihead attention, progressing to tiled fused/streaming execution. | All 10 cases (B=1,H=8,S=64–1024,D=64/128) run automatically with explicit status; supported cases pass numerical checks; target all 10 passing; record algorithm/layout/precision and t0/t2 results. | COMPLETE |
| P6 | Complete reproducible correctness, performance, ablations and course report. | All 16 main shapes have results/reasons; raw JSONL regenerates summaries/figures; compare matched precision/configuration using timed device cycles; separate host/compile time; conclusions cite experiments and counter availability. | COMPLETE |

## Execution order

P0 → P1 → P2 → P3 → P4 → P5 → P6. A later phase remains NOT_STARTED until
the preceding gate passes. P0–P6 share one active chat goal; this file defines
each phase's separate objective and gate without creating competing active goals.

## Evidence

- Source attachments copied and SHA-256 checked; see `source_manifest.json`.
- P0: [environment audit](../docs/phases/P0_environment.md).
- P0 gate passed: native job 643930, repeatability job 643934, frontend job
  643917; raw logs, ELF, config and JSONL retained in experiments/.
- P1 gate passed: GEMM and scalar/tensor attention agree with CPU; four input
  patterns and two random seeds tested; 10 reference/runner tests and a native
  counter-contract check pass. Bounded large-shape sweep 643982 finished with
  explicit statuses, as permitted by the plan's P1 large-case rule.
- P1 sweep finished: all 16 primary shapes have explicit statuses; unchanged
  upstream GEMM 64/128/256 passed. Large 45-second probes are TIMEOUT, not FAIL.
- P2 gate passed: seven genuine Triton-to-Vortex tests in job 644085, including
  masked GEMM, 3D launch and signed integer wrap; LLVM IR/asm/ELF/vxbin retained.
- P3 gate passed: 644625 passed 10 checks; 644674 passed 64/128/256 and both
  rectangles, with explicit 512/1024/2048 timeouts. T1 CSV and tensor proof retained.
- P4 gate passed: 645125 passed 12 isolated checks; 645140 passed all nine runs,
  including four matched T1/T2 shape pairs and 256³ T2. See P4_dxa.md.
- P5 gate passed: 645570 produced all ten T0/T2/native statuses and four matched
  attention pairs. T2 passes S=64/128 at both D values; six larger cases timed
  out in bounded probes. The target of ten numerical passes is not yet met.
  See P5_attention.md and attention_t0.csv / attention_t2.csv.
- P6 gate passed: 646169 regenerated eight figures in three formats and complete
  tables; 646180 independently checked all 16 primary statuses, 14 matched
  comparisons, tensor/DXA evidence, document links and byte-identical originals.
  Primary T2 coverage is 10 PASS / 6 TIMEOUT: GEMM through 512, attention through
  S=256 at both D values. Unverified larger shapes and failed RTL builds remain
  explicit limits. Final report: ../reports/final_report.md.
- Scratch cleanup 646157/646158/646159 archived retired node-local evidence and
  removed unused intermediates; reusable environments and all raw logs remain.
