# Triton Compiler for Vortex: Implementation and Evaluation

Jiahao Zhang and Qiangsheng Yin — CS254

Evaluation snapshot: November 12, 2026 UTC. Source attachments and version pins
are preserved; the selected-run manifest identifies the exact measured records.

## 1. Scope and main findings

We built and executed a restricted Triton backend for Vortex 3.0. It compiles
actual Python Triton kernels through canonical TTIR, generated cooperative SIMT
C++, Vortex LLVM IR and RV32 assembly into device binaries. Supported operations
include masked memory access, elementwise arithmetic, loop carries, FP32
reductions and FP16-input/FP32-accumulator dot products. Tensor dots execute
WGMMA; proven rectangular loads can use DXA with transaction barriers.

The main result is a working compilation path with traceable correctness and
performance evidence, rather than a complete general-purpose Triton port.
Ten of sixteen primary T2 configurations completed numerical verification:
GEMM 64–512 and causal attention S=64/128/256 at D=64/128. The remaining six
configurations timed out and remain unverified. No CPU substitute or handwritten
kernel is selected when a Triton case is measured.

DXA reduces default 64³ GEMM from 640643 to 205457 cycles relative to WGMMA-only
T1. The handwritten native kernel is still faster at 86043 cycles. A separately
tuned BK=64/local-reuse variant reaches 100803 cycles, about 17% more than native.
Streaming attention improves on the measured native unfused tensor baseline,
with matched speedups of 1.26–2.12× on the completed pairs. These are simulated
device-cycle results for one hardware configuration, not FPGA board measurements.

## 2. Background and implementation

Triton expresses computation over statically shaped tiles; its original compiler
work motivates separating the tile program from the target-specific mapping.
This project implements a new restricted target for that programming model.
See [Tillet, Kung and Cox, MAPL 2019](https://research.ibm.com/publications/triton-an-intermediate-language-and-compiler-for-tiled-neural-network-computations).
Vortex provides an open RISC-V GPU platform for architecture research; this
project uses the pinned 3.0 source and its current WGMMA/DXA interfaces, rather
than attributing those interfaces to the original [MICRO 2021 Vortex paper](https://arxiv.org/abs/2110.10857).

Triton v3.3.1 is pinned at d654e0f2 and Vortex at 942e381a. Triton's bundled
compiler uses LLVM 21, while the available Vortex toolchain is LLVM 20.1.8. We
therefore use a file boundary between TTIR lowering and the Vortex compiler.
The backend is a genuine Triton BaseBackend, but its target lowering parses the
version-pinned TTIR text and generates C++; it does not implement a general
TritonGPU dialect conversion. Unsupported operations fail explicitly. All used
IR, assembly, ELF, command logs and vxbin stages are retained; TTGIR is not a
stage in this implementation.

One Triton program maps to a CTA of four four-thread warps. Tensor elements are
striped over threads. The ABI uses eight-byte pointer slots even on RV32, with
generated size/offset assertions. The runtime uses the public v2 device, queue,
buffer and kernel interfaces and accepts contiguous NumPy buffers. It supports
explicit compile-and-launch calls. Standard kernel[grid] launch syntax, partial
overlapping views and arbitrary Triton operators are outside the tested scope.

WGMMA uses row-major A, block-major B and FP32 accumulator fragments. ELF
decoding verifies the FP16/FP32 instruction format. Dynamic TCU micro-op counts
must match the hardware tile expansion; the measured counter counts 16 micro-ops
per warp-level WGMMA instruction, not one macro instruction.

DXA eligibility requires a proved rank-two FP16 rectangle, contiguous columns,
consistent stride/extents, nonnegative origins and zero padding. A nonrectangular
mask stays on LSU. Host descriptor programming follows the pinned generated ABI.
The loader warp registers a transaction before issuing DXA; all CTA warps wait
before consuming the local tile. Post-WGMMA barriers protect subsequent reuse.
T2 is serial staging. T3 double buffering is not implemented.

## 3. Streaming attention and local resources

The fused causal kernel maintains an FP32 running maximum m, normalization sum
l and output accumulator A. For each key block it computes m_new, rescales old
state by alpha=exp(m-m_new), accumulates exp(scores-m_new), and updates A with
the corresponding PV dot. The final output is A/l. This uses the tiled online
normalization approach underlying [FlashAttention](https://arxiv.org/abs/2205.14135);
we do not claim a new attention algorithm.

Inputs are BHSD FP16; scores, normalization and accumulation are FP32. The
unnormalized block probabilities are converted to FP16 for PV. Native tensor
attention instead converts normalized probabilities to FP16. Both are checked
against the same independent reference, but the rounding locations differ.
The kernel stages Q and V with DXA; transposed K uses LSU and software packing.
It avoids allocating an S×S intermediate.

Initially, 32-column output tiles kept local memory manageable but repeated QK
and softmax across output tiles. The final path reuses dot-only input buffers
within their loop depth, protects outer Q across iterations and updates a
single-use pointwise loop-carried accumulator in place. A carry-observer test
checks that an old value still read after dot cannot be overwritten. Full-output
D=128 occupies 16192 of 16384 local bytes, allowing at most one CTA/four warps
per core. D=64 occupies 9024 bytes and has the same CTA-capacity bound. These
are resource bounds; actual occupancy is not measured.

Exp results are materialized once. An explicitly enabled FP32 range-reduction
and degree-eight polynomial option further reduces RV32 libm cost. On 20009
actual-device samples, including underflow/overflow and special values, maximum
error was 1 ULP against float64 exp rounded to FP32. This is a sampled result,
not a global accuracy proof. The default compiler still uses libm; split32,
full-output/libm and full-output/FP32-exp configurations remain available. At
S=17/H=2/D=128 these take 12660590, 3438539 and 1103375 cycles, respectively.

## 4. Experimental method

The timed model has one core, 16 warps, four threads/warp, issue width four,
16 KB local memory and enabled TFR FP16 WGMMA/DXA. Exact resolved configuration,
pins and actual node tools are stored in environment.lock and experiments/configs.
Source and durable results reside in home; builds and execution use allocated
c00/c03/c04 scratch. Native 64³ reproduced 86043 cycles on all three nodes.
Host wall time is kept separate and is not used as device performance.

The CPU reference computes in float64 from the already-quantized FP16 inputs.
The common runner records maximum absolute/relative error and NRMSE, with the
predefined criterion |error| <= 0.003 + 0.003*|reference|. Smaller compiler tests
also use the unchanged tighter 1e-4 criterion. Zeros, structured, constant and
two random seeds are tested on key cases. Attention's maximum relative error
can be large near zero; the CSV preserves it alongside absolute error and NRMSE.

GEMM work is 2MNK; attention uses 4BHS²D dense-equivalent FLOPs consistently.
Causal streaming skips some future-key tiles, so this is not its actual retired
operation count. FLOPs/cycle is not converted to TFLOPS. Speedups require matching
shape, inputs, precision class, layout and hardware. Functional steps are never
used as timed cycles. TCU/DXA utilization remains null: collected event counts
do not establish utilization or DMA/compute overlap.

Key GEMM 64 and attention S=64/D=64 runs use one warmup and three measured
fresh-device trials. Cycles are identical across repetitions. Larger cases
generally have one sample; sample counts/ranges are retained. Fresh workers are
required by a SimX device-reopening problem, so warmup prepares host/compiler
caches rather than a persistent device cache. Compiler API time and simulator
wall time are recorded independently; reused compilation hashes are identified.

## 5. Results and bottlenecks

| Square N | Native cycles | T1 cycles | Default T2 cycles |
| ---: | ---: | ---: | ---: |
| 64 | 86043 | 640643 | 205457 |
| 128 | 639597 | 4923463 | 1437398 |
| 256 | 4967929 | 38548415 | 10800014 |
| 512 | 39007926 | TIMEOUT | 83137767 |
| 1024 | TIMEOUT | TIMEOUT | TIMEOUT |
| 2048 | TIMEOUT | TIMEOUT | TIMEOUT |

Default T2 improves over T1 by 3.12–3.57× on completed square pairs, but reaches
only about 0.42–0.47× native performance. The generated program retains local
SSA/carry traffic and lacks the native kernel's multicast organization. These
source-level differences explain plausible remaining overhead; the collected
counts do not measure a corresponding DRAM-byte reduction.

At 64³, T1/T2 retire 88832/41856 LSU instructions with the same 16384 TCU
micro-ops. Increasing BK from 8 to 64 reduces DXA completions from 512 to 64
and cycles from 295856 to 130588, while raising local memory from 1920 to 4608
bytes. Same-BK64 local reuse reduces that to 3584 bytes and 100803 cycles. The
tuned case is shown separately and is not substituted into default T2 curves.

| S | D | Triton T2 cycles | Native cycles | Native/T2 |
| ---: | ---: | ---: | ---: | ---: |
| 64 | 64 | 9150347 | 17377722 | 1.899× |
| 64 | 128 | 14848064 | 18727407 | 1.261× |
| 128 | 64 | 31353407 | 62941018 | 2.007× |
| 128 | 128 | 50449465 | 68218267 | 1.352× |
| 256 | 64 | 114850593 | 243929836 | 2.124× |
| 256 | 128 | 183747129 | TIMEOUT | — |

S=512/1024 at both dimensions remains unverified after bounded timed probes.
The completed attention results benefit from fusion, causal work elimination,
reused local state and the explicit FP32 exp option; they do not isolate a
compiler-only advantage over an equally fused handwritten kernel.

![GEMM cycles](figures/fig1_gemm_cycles.png)
![Matched GEMM speedups](figures/fig2_gemm_speedup.png)
![GEMM ablation](figures/fig3_gemm_ablation.png)
![Attention cycles](figures/fig4_attention_cycles.png)
![Matched attention speedups](figures/fig5_attention_speedup.png)
![Measured counts and local resources; utilization is unavailable](figures/fig6_counters_resources.png)
![Compiler API time and binary size, including cache reuse](figures/fig7_compilation.png)
![All sixteen primary T2 statuses](figures/fig8_coverage.png)

## 6. Failures, limits and reproduction

The first native attention measurement incorrectly summed cumulative MPM
snapshots. This was corrected to per-launch deltas; original rows remain and
explicit correction records supersede them. Analysis uses the correction-aware
reader. Other retained failures include signed TTIR comparisons, local lvalue
casts, tensor macro/uop interpretation, duplicated exp and a SimX topology
failure during device reopening. The latter produced 10.66 GB of padding;
the stopped raw log was losslessly compressed and checksum-verified.

Three low-priority extended jobs were preempted. Scheduler logs and partial
artifacts are retained as PREEMPTED, and complete reruns supply final results.
All timeouts retain their configured deadline and compiled artifacts. Missing
cycles are not plotted at zero. The independent native D=128/S=256 run exhausted
its 1800-second budget; no speedup is inferred for that pair.

RTL crosschecking did not reach execution. Build-only overrides supplied the
omitted TLB package and corrected tool assumptions, retaining 37 existing RTL
warnings. Verilator 5.028 generated an out-of-bounds LSU mux padding read; a
pin-specific zero-extension repair passed 4100 independent bit-selection checks.
Generated FPU DPI code then exposed further array-bounds errors. C++ bounds
checks were retained and the build was recorded as failed. No RTL numerical,
RTL timing or FPGA board validation is claimed.

Run the checked Slurm scripts from the project root. scripts/compute_env.sh
selects the prepared node-local environment; scripts/p6_plot.slurm regenerates
all tables and figures from experiments/results.jsonl without rerunning kernels.
See [reproduction instructions](reproduction.md), [selected-run coverage](results_tables.md),
[evaluation manifest](evaluation_manifest.json) and the P0–P6 phase reports for
commands, exact configurations, raw evidence and remaining limits. The original
proposal and implementation plan remain byte-for-byte copies of the supplied files.
