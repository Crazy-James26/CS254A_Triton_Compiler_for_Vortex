# R7 goal — direct masked A fragments

Status: COMPLETE (accepted R7).

R6 reduced T1 GEMM128/256 geometric-mean cycles34.90%, but local A staging and
increased spill/reload traffic remain. Form eligible FP16 A fragments directly
from global masked loads inside readonly loops, using the pinned wgmma_context
mapping. Retain ordinary materialization for observers, intervening global writes,
unsupported layouts and any unproved case. Do not change hardware or precision.

Performance target: at least20% lower geometric-mean T1 GEMM128/256 cycles versus
the frozen R6 controls, with no more than5% regression for each of the six
matched T2/T3 cases. Keep the tensor and DMA work identical. Record actual
instructions, LSU, code size and spill/reload evidence, including rejected attempts.

Correctness gate: full CPU-checked outputs, masked odd-K/tail cases, exact aliases,
live observers, an intervening-write fallback and pipeline boundaries. Run on
c00–c05 with eight requested CPUs in this project's scratch; archive before cleanup.
New small attempts use1200seconds; unsuccessful retries use the authorized3600.

Controls are in experiments/configs/R7_controls.json. After measured acceptance,
diagnose the remaining T2 attention D128 lifetime/tiling costs and activate R8.
R9 and R10, including complete final1024 validation, remain required.
