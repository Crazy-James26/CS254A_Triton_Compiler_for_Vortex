# Triton Compiler for Vortex — Implementation & Evaluation Plan

项目成员：Jiahao Zhang、Qiangsheng Yin · 研究目标：Triton-to-Vortex Compiler Backend + GEMM/Attention Evaluation

这份计划按可由 AI Coding Agent 逐阶段执行的工程规范设计。每个阶段都必须具备明确的输入、代码任务、Benchmark、验收条件和交付文件，而不是只写“实现某功能”。

最终希望得到三类成果：

1. Compiler：将 Triton Kernel 编译成可在 Vortex v3.0 上执行的程序，支持 WGMMA、DXA 和必要的同步机制。
2. Evaluation：公平比较 Triton 自动生成 Kernel 与 Vortex 手写 Kernel 的正确性、执行周期、性能及硬件利用率。
3. Research Record：完整保留设计决策、代码修改、失败实验、性能瓶颈和优化结果，为课程报告及后续论文提供可复现的证据。

## 1. 固定项目范围与 Benchmark

先锁定测试定义，后续任何优化都不得随意改变 Benchmark、数值精度或硬件配置来制造性能提升。

### GEMM Benchmark

默认计算：

\\[ C\_{N\times N}=A\_{N\times N}B\_{N\times N} \\]

六组主要测试规模

### 64×64

Small

### 128×128

Small

### 256×256

Small

### 512×512

Medium

### 1024×1024

Large

### 2048×2048

Large

这里明确采用 \\(M=N=K\\)，即最大测试为 \\(2048\times2048\\) 乘 \\(2048\times2048\\)。同时保留少量非方阵测试，用于检验边界 Masking 和编译器的通用性。

### Attention Benchmark

默认计算：

\\[ O=\operatorname{softmax}\left(\frac{QK^T}{\sqrt d}+M\right)V \\]

其中 \\(Q,K,V\\) 的 Shape 为 \\([B,H,S,D]\\)。

| 参数              | 默认设置                       |
| --------------- | -------------------------- |
| Batch size      | 1                          |
| Number of heads | 8                          |
| Head dimension  | 64、128                     |
| Sequence length | 64、128、256、512、1024        |
| Attention type  | Causal self-attention      |
| Output          | 与 CPU/PyTorch Reference 比较 |

总共 10 个主要 Attention 测试配置。首要实现 Fused/Streaming Attention，避免默认生成完整 \\(S\times S\\) Attention Score Matrix；Unfused Attention 可以作为功能验证和性能对比。

### 数据精度和评估原则

- 主实验优先采用 Vortex WGMMA 实际支持的 FP16 或 BF16 输入，FP32 累加；具体编码和输出精度以锁定版本的 Tensor Unit 实现为准。
- 另设 FP32 Reference 用于正确性验证。
- 采用固定随机种子，增加 Zero、Constant、Identity 和边界输入。
- 性能以同一 Vortex 配置下的 Device Execution Cycles 为主要依据，Host 侧 Simulator Wall Time 单独报告。
- 所有 Full-size 测试必须记录 Pass、Fail、Timeout 或 Unsupported，不得只展示成功样例。

## 2. 开始之前必须明确的工程边界

Vortex v3.0 已包含 WGMMA、DXA、异步 Barrier、LLVM 20 工具链，以及 SimX 的周期级模拟基础设施。官方实现位置包括 `sw/kernel/include/vx_tensor.h`、`sw/kernel/include/vx_dxa.h`、`sim/simx/tcu/` 和 `sim/simx/dxa/`。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



但是，这不意味着现成的 Triton Backend 已经存在，也不意味着所有现有手写测试天然支持 2048 矩阵或完整 Attention。这些都需要先审查源码。

整个项目遵守四条规则：

- 不默认修改 GPU RTL：主线只修改 Triton Backend、必要的设备端运行时适配和 Benchmark Driver。
- 不让 CUDA 或 PyTorch GPU 偷跑结果：PyTorch 仅作为 CPU Reference 或明确标记的外部性能参考。
- 不跳过中间正确性测试：先跑通 `vecadd`/`copy`，再 GEMM，最后 Attention。
- 不将 SimX Functional Mode 的 Cycle Count 用于性能比较：Vortex 明确规定该模式的周期不是物理性能指标。

  [image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

  GitHub



下面是各阶段的具体实施规范。

## 3. 必须准备的 Baseline 源码与参考文件

### 3.1 Vortex 官方 Baseline

我核对了官方仓库，以下是可以明确定位的文件，而不是假设存在的测试程序。

| 源码 / 文件                                                                                                                                                    | 用途                                                |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------- |
| [WGMMA + DXA GEMM kernel.cpp](https://github.com/vortexgpgpu/vortex/blob/master/tests/regression/sgemm_tcu_wg_dxa_mcast/kernel.cpp?utm_source=chatgpt.com) | 最重要的手写 GEMM Kernel，研究 Tensor Tile、Warpgroup 和数据搬运 |
| [WGMMA + DXA GEMM main.cpp](https://github.com/vortexgpgpu/vortex/blob/master/tests/regression/sgemm_tcu_wg_dxa_mcast/main.cpp?utm_source=chatgpt.com)     | Host Driver、数据初始化、Kernel Launch、正确性检查和性能计数        |
| [GEMM Makefile](https://github.com/vortexgpgpu/vortex/blob/master/tests/regression/sgemm_tcu_wg_dxa_mcast/Makefile?utm_source=chatgpt.com)                 | 编译参数、TCU/DXA 扩展配置与设备库链接                           |
| [DXA GEMM Baseline](https://github.com/vortexgpgpu/vortex/blob/master/tests/regression/sgemm2_dxa_mcast/main.cpp?utm_source=chatgpt.com)                   | 研究普通 GEMM 与 DXA 数据传输结合的参考实现                       |
| [vx_tensor.h](https://github.com/vortexgpgpu/vortex/blob/master/sw/kernel/include/vx_tensor.h?utm_source=chatgpt.com)                                      | 研究 WGMMA 的设备端接口                                   |
| [vx_dxa.h](https://github.com/vortexgpgpu/vortex/blob/master/sw/kernel/include/vx_dxa.h?utm_source=chatgpt.com)                                            | 研究 DXA 和异步数据搬运接口                                  |
| [vortex2.h](https://github.com/vortexgpgpu/vortex/blob/master/sw/runtime/include/vortex2.h?utm_source=chatgpt.com)                                         | Vortex v3 异步 Runtime、Buffer 和 Kernel Launch       |

这些路径已在官方代码或架构文档中确认。特别是 `sgemm_tcu_wg_dxa_mcast`，其 Makefile 明确配置了 TCU、DXA、WGMMA，并使用了 16 Warps、Issue Width 4 的测试环境。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+2



需要额外阅读：

- [Vortex WGMMA Design](https://github.com/vortexgpgpu/vortex/blob/master/docs/designs/tensor_core_wgmma_engine.md?utm_source=chatgpt.com)
- [Vortex DXA Design](https://github.com/vortexgpgpu/vortex/blob/master/docs/designs/dxa_async_copy_multicast.md?utm_source=chatgpt.com)
- [Vortex 官方 Agent 开发规范](https://github.com/vortexgpgpu/vortex/blob/master/AGENTS.md?utm_source=chatgpt.com)
- [Triton Compiler](https://github.com/triton-lang/triton?utm_source=chatgpt.com)
- [NVIDIA Triton Backend 参考实现](https://github.com/triton-lang/triton/blob/main/third_party/nvidia/backend/compiler.py?utm_source=chatgpt.com)
- [Triton Out-of-tree Plugin 机制](https://github.com/triton-lang/triton/blob/main/examples/plugins/README.md?utm_source=chatgpt.com)

### 3.2 必须建立三种可比较的实现

| 实现 ID    | 实现                             | 主要作用        |
| -------- | ------------------------------ | ----------- |
| `REF`    | CPU/PyTorch Reference          | 高精度正确性标准    |
| `NATIVE` | 手写 Vortex Kernel               | 性能 Baseline |
| `TRITON` | 自己实现的 Triton-to-Vortex Backend | 待评估方案       |

`TRITON` 在开发过程中进一步区分：

| 版本   | 实现能力                         | 对比价值           |
| ---- | ---------------------------- | -------------- |
| `T0` | Basic scalar/SIMT operations | Compiler 正确性   |
| `T1` | WGMMA                        | Tensor Core 加速 |
| `T2` | WGMMA + DXA                  | 异步数据搬运价值       |
| `T3` | WGMMA + DXA + Pipelining     | 计算/访存重叠的贡献     |

非常重要： 官方的 `sgemm_tcu_wg_dxa_mcast` 是 GEMM 参考实现，但不能直接假设它的数值格式、Tile Layout 和 Tensor 精度与你的 Triton Kernel 一致。必须先检查，并使双方的计算语义、数据类型和硬件配置一致。

Attention 方面，尚未确认官方存在可直接用于你指定 Shape 的完整手写 Attention Benchmark。因此必须把构建或适配 Native Attention Baseline 作为正式任务，而不能假设它已经提供。

## 4. 项目代码结构和文件规范

建议建立一个独立的 `triton-vortex` 仓库，保留 Vortex 和 Triton 上游代码，自己开发独立 Backend。

建议的项目结构（需要 AI Agent 创建，不是已经存在的仓库）

```
triton-vortex/
├── README.md
├── AGENTS.md
├── PROJECT_PLAN.md
├── environment.lock
│
├── external/
│   ├── vortex/                 # pinned upstream Vortex
│   └── triton/                 # pinned upstream Triton
│
├── backend/
│   └── vortex/
│       ├── backend/
│       │   ├── name.conf
│       │   ├── compiler.py
│       │   └── driver.py
│       ├── include/
│       ├── lib/
│       │   ├── Conversion/
│       │   ├── Transforms/
│       │   └── Target/
│       └── runtime/
│
├── kernels/
│   ├── vector_add.py
│   ├── copy.py
│   ├── gemm.py
│   └── attention.py
│
├── baselines/
│   ├── cpu/
│   │   ├── reference.py
│   │   └── correctness.py
│   └── vortex_native/
│       ├── gemm/
│       └── attention/
│
├── benchmarks/
│   ├── cases/
│   │   ├── gemm.json
│   │   └── attention.json
│   ├── run.py
│   ├── parse_perf.py
│   ├── compare.py
│   └── plot.py
│
├── tests/
│   ├── compiler/
│   ├── runtime/
│   ├── gemm/
│   └── attention/
│
├── experiments/
│   ├── configs/
│   ├── runs/
│   ├── results.jsonl
│   └── summaries/
│
├── docs/
│   ├── implementation_log.md
│   ├── design_decisions.md
│   ├── known_issues.md
│   └── phases/
│       ├── P0_environment.md
│       ├── P1_baselines.md
│       ├── P2_backend.md
│       ├── P3_wgmma.md
│       ├── P4_dxa.md
│       ├── P5_attention.md
│       └── P6_evaluation.md
│
└── reports/
    ├── figures/
    ├── tables/
    └── final_report.md
```

`backend/vortex/backend/compiler.py`、`driver.py`、`name.conf` 是参考 Triton 外部 Backend 机制设计的目录结构；具体编译接口以你锁定的 Triton Commit 为准。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



以下每个阶段都以该目录结构为基础。

# 5. 各阶段执行计划

## Phase 0 — Environment Setup & Architecture Audit

目标：建立确定、可重复的 Vortex/Triton 开发环境，并确认整个 Compiler 路线技术上可行。

### 需要做什么

1. 下载 Vortex v3.0，并锁定具体 Git Commit。禁止直接长期依赖不断变化的 `master`。
2. 根据官方安装文档构建 Vortex v3.0，安装 LLVM/RISC-V 工具链和 SimX。
3. 运行 Vortex 官方 `sgemm`、WGMMA 和 DXA 测试。
4. 下载并锁定 Triton Compiler 的具体版本，确定其 MLIR/LLVM 接口与 Vortex LLVM 20 工具链的兼容方案。
5. 完成一个架构调查表，说明 Kernel Launch、Thread/Warp/CTA Mapping、Tensor Layout、WGMMA、DXA Descriptor、Barrier 机制及设备可执行文件格式。

官方测试框架支持通过 `blackbox.sh` 运行 SimX Benchmark。下面是初始测试命令范例，实际运行前需要匹配锁定版本中的构建配置。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



```
# 从配置好的 Vortex build 目录运行
./ci/blackbox.sh --driver=simx \
  --app=sgemm --args="-n64"

./ci/blackbox.sh --driver=simx \
  --app=sgemm_tcu_wg_dxa_mcast \
  --args="-m64 -n64 -k64"
```

第二个程序的 Host 接口支持 `-m/-n/-k`；其设备功能需要正确启用 TCU、DXA 和 WGMMA。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



### 必须回答的架构问题

| 问题                               | 需要形成的结论                                |
| -------------------------------- | -------------------------------------- |
| Triton Program 如何映射到 Vortex CTA？ | Grid、Warp、Lane、Program ID 的对应关系        |
| 如何生成可运行的设备二进制？                   | RISC-V ABI、链接与 Kernel Entry            |
| `tl.dot` 使用什么 WGMMA Tile？        | 支持的 Shape、精度、布局和操作数位置                  |
| DXA 如何配置？                        | Host Descriptor 与 Device 指令职责          |
| Barrier 如何使用？                    | Arrive / Wait / Transaction 完成条件       |
| SimX 能报告什么性能？                    | Cycle、Instruction、TCU/DXA Counter 的可用性 |

特别需要注意，Vortex WGMMA 的 B Operand 来自 Shared Memory，而 A 可以采用寄存器或 Shared Memory 来源。DXA 主要负责 Global→Local Memory 的异步搬运，不是通用的 `tl.load` 或 `tl.store` 替代品。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



### 交付与验收

| 交付文件                              | 内容                             |
| --------------------------------- | ------------------------------ |
| `environment.lock`                | Vortex/Triton Commit、工具版本及构建参数 |
| `docs/phases/P0_environment.md`   | 安装步骤、架构调查、成功和失败记录              |
| `experiments/configs/vortex.json` | 完整硬件配置及其 Hash                  |
| `experiments/runs/P0/`            | 原始编译、运行及性能日志                   |

Phase Gate： 必须至少跑通一个普通 Kernel 和一个启用 TCU/DXA 的原生测试，能够重复构建和执行，并确认目标 ISA 和 ABI 路径。

如果官方原生 Tensor Test 尚不能通过，不能进入 Triton WGMMA 实现。

## Phase 1 — Native Baselines & Benchmark Infrastructure

目标：在实现 Compiler 之前建立完整、可信的功能验证和性能测量基准。

### 需要做什么

任务 A：CPU Reference

实现 `baselines/cpu/reference.py`，提供：

- GEMM 的高精度 Reference。
- Causal Attention 的高精度 Reference。
- 可复现的随机数据生成。
- 输出误差计算以及失败样例保存。

例如 Attention Reference 的核心逻辑：

```
import mathimport torchdef attention_reference(q, k, v):    # Shape: [B, H, S, D]    d = q.shape[-1]    s = q.shape[-2]    scores = (        q.float() @ k.float().transpose(-1, -2)    ) / math.sqrt(d)    causal_mask = torch.ones(        (s, s), dtype=torch.bool, device=q.device    ).triu(diagonal=1)    scores = scores.masked_fill(causal_mask, float("-inf"))    prob = torch.softmax(scores, dim=-1)    return prob @ v.float()
```

该函数是逻辑 Reference，不包含 Vortex 设备侧编译，也不负责 Kernel 性能测试。

任务 B：Native Vortex GEMM

从现有 `sgemm_tcu_wg_dxa_mcast` 开始：

- 先运行 64、128、256。
- 确认 Tile 分块和边界处理。
- 扩展到 512、1024、2048。
- 如果上游实现不能支持某个规模，应记录原因并在自己的 Native Baseline 中做必要适配。
- 保留原版未经修改的性能数据。

任务 C：Native Vortex Attention

先搜索锁定版本是否已有合适的 Attention Kernel。如果没有：

1. 实现标准 QKᵀ + Softmax + PV 的功能版本。
2. 复用 Vortex 原生 GEMM/Tensor 接口。
3. 测试 8 Heads、D=64/128。
4. 逐步支持 S=64–1024。
5. 如有时间，再实现可作为性能基线的 Fused/Streaming Attention。

要区分 `native_unfused` 和 `native_fused`，不能把性能差异完全不同的算法混为一谈。

任务 D：Benchmark Driver

编写 `benchmarks/run.py`、`parse_perf.py` 和 `compare.py`。

要求支持指定 Kernel、Shape、实现版本、硬件配置、精度、随机种子、Timeout 和重复次数。

### Benchmark

完整运行本计划最前面定义的：

- 六组 GEMM 主测试。
- 十组 Attention 主测试。
- 至少三类输入数据：Random、Zeros、Structured。
- 多个固定 Seed，用于检查正确性稳定性。

### 验收与交付

| 文件                             | 要求                               |
| ------------------------------ | -------------------------------- |
| `gemm.json` / `attention.json` | 固定全部测试 Case                      |
| `reference.py`                 | 独立 CPU Reference                 |
| `baselines/vortex_native/`     | 可执行的 Native Kernel 与 Host Driver |
| `results.jsonl`                | 每个 Case 的原始正确性、性能和状态             |
| `P1_baselines.md`              | Baseline 运行结果及不能支持的 Case         |

Phase Gate： 至少完成小规模 Native GEMM 和 Attention 的正确性验证，所有 Benchmark Case 都能由统一 Runner 调用或明确报告不支持的原因。

大规模 Case 的性能数据应尽可能完成，但不能为了等待最慢的 SimX 测试阻塞后续全部编译器开发。

## Phase 2 — Minimal Triton-to-Vortex Backend

目标：建立从 Triton Python Kernel 到 Vortex SimX 执行结果的完整路径。

这是最基础但可能也是工程难度最高的阶段。

### 编译路径

Triton Python Kernel

TTIR / TritonGPU IR

Vortex-specific Lowering

LLVM IR / RISC-V Codegen

Vortex Device Binary

Vortex Runtime + SimX

### 需要实现的功能

| 子任务                  | 具体实现                                        |
| -------------------- | ------------------------------------------- |
| Backend registration | 让 Triton 识别 Vortex Target                   |
| Compiler stages      | 从 Triton IR 进入自定义 Lowering 和 RISC-V Codegen |
| Kernel ABI           | 定义参数传递、Entry Point、指针和 Grid 维度              |
| SIMT Mapping         | 映射 `program_id`、Threads、Warps 和 Lane        |
| Basic operations     | Arithmetic、Pointer Math、Load/Store、Mask     |
| Runtime driver       | Buffer 传输、Module 加载、Kernel Launch、同步        |
| Binary validation    | 检查生成 ELF/设备程序可以在 SimX 正确执行                  |

### 测试顺序

先测试最小运算：

`copy → vector_add → elementwise → masked_load_store → simple tiled GEMM`

这一阶段允许先通过普通标量或 SIMT 指令实现小 GEMM，目的是证明 Backend 的基础路径正确，而不是追求性能。

### 关键验收

- `copy` 和 `vector_add` 可以从真正的 Triton Source 编译。
- Vortex 正确执行生成的程序。
- Kernel 的 Grid、Indexing、Masking 和 Memory Access 正确。
- 小 GEMM 与 CPU Reference 一致。
- 保存每一阶段的 TTIR、TTGIR、LLVM IR、Assembly 和 Binary。

Phase Gate： 必须实现真正的 Triton-to-Vortex End-to-end Execution。不能以手写 C++ Kernel 替代自动编译后声称已经完成 Backend。

## Phase 3 — WGMMA Lowering & GEMM Support

目标：让 Triton 的 `tl.dot` 真正利用 Vortex Tensor Compute Unit，而不是退化成普通标量乘加。

### 核心实现任务

1. 解析 `tl.dot` 的输入、输出、Tile Dimension 和数据类型。
2. 设计 Triton Layout 到 Vortex Warpgroup 的映射。
3. 支持 WGMMA 所需的 Operand 和 Accumulator Layout。
4. 将大 GEMM 分割成硬件支持的 Tile。
5. 实现 WGMMA 指令生成、Accumulation 和 Store。
6. 处理多个 K-Tile 的循环累加，以及边界和对齐问题。

### 必须完成的实验

按 `64 → 128 → 256 → 512 → 1024 → 2048` 的顺序扩大规模。

每次运行不仅要看结果是否正确，还要检查：

- Device Binary 中是否实际存在 WGMMA 指令。
- Tensor Compute Unit 是否真的被调用。
- WGMMA 数量及相关执行计数是否合理。
- Accumulator、Shared Memory 和寄存器使用是否符合预期。
- 大规模 GEMM 是否产生不合理的重复数据搬运。

### 交付结果

| 文件                                  | 内容                      |
| ----------------------------------- | ----------------------- |
| `backend/vortex/lib/Conversion/`    | WGMMA Lowering 的实现      |
| `kernels/gemm.py`                   | 真正的 Triton GEMM         |
| `tests/gemm/`                       | GEMM 编译与正确性测试           |
| `experiments/summaries/gemm_t1.csv` | T1 版本各 Shape 的结果        |
| `P3_wgmma.md`                       | Layout 设计、指令映射、正确性与性能分析 |

Phase Gate： `tl.dot` 能在 Vortex 上通过 WGMMA 正确运行。64–256 的测试应全部通过；较大规模不得因错误而被悄悄排除。

## Phase 4 — DXA Data Movement & Synchronization

目标：让 Triton 自动生成的 GEMM 支持 DXA 异步 Tile Staging，并正确协调 Data Movement 与 WGMMA Compute。

### 核心实现任务

Vortex DXA 使用 Host 侧 Descriptor 描述 Global→Local Memory 的异步拷贝，并通过 Barrier Transaction 表示完成状态。

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



需要实现：

1. 识别适合 DMA 的 Global Memory Tile Access。
2. 根据 Tensor Layout 生成 DXA Descriptor。
3. 分配 Local Memory Buffer。
4. 生成 DXA Issue 指令。
5. 正确处理 `expect_tx`、Arrive 和 Wait。
6. 确保 WGMMA 只读取已经完成搬运的数据。
7. 确保 Buffer 重用前不存在尚未完成的使用。

不要直接把所有 `tl.load` 改成 DXA：仅在拷贝方向、Descriptor、对齐、数据布局及同步语义满足要求时使用。

### 核心消融实验

| 版本 | WGMMA | DXA | Pipeline |
| -- | ----- | --- | -------- |
| T1 | 是     | 否   | 否        |
| T2 | 是     | 是   | 否        |
| T3 | 是     | 是   | 是        |

T3 的 Double Buffer / Pipeline 可以在本阶段作为增强实现，不应以此阻塞基础 T2。

### 必须分析的问题

- DXA 是否减少了普通 LSU 访存指令？
- 数据搬运是否仍然处于关键执行路径？
- 小矩阵是否因为 Descriptor/Barrier 开销反而变慢？
- 哪些 Tile Size 更容易利用 DXA？
- WGMMA 与 DXA 是否有真实的执行重叠？

注意，一些指标可能需要从现有 SimX Trace 或新增软件计数器导出；必须区分已测得数据与估算值。

### 交付与验收

`P4_dxa.md` 必须包含 DXA Descriptor 的生成机制、同步设计、至少一个失败案例的修复过程，以及 T1/T2 对比。

Phase Gate： DXA 数据正确、Barrier 无死锁，WGMMA 能正确消费 DXA 搬运的数据；至少在多个 GEMM Shape 上完成 T1/T2 性能对比。

## Phase 5 — Triton Attention Kernel

目标：编译并运行你指定范围内的 Multi-Head Attention Forward Kernel。

### 5.1 功能分解

先实现：

\\[ S=QK^T/\sqrt d \\]

再实现 Causal Mask、Softmax 和：

\\[ O=PV \\]

初始版本允许使用多个 Kernel 完成，以独立检查数值正确性。

但最终性能版本应优先实现 Tiled Fused/Streaming Attention，避免物化完整 Attention Matrix。

### 5.2 Streaming Attention 的重要数学要求

为保证数值稳定性，分块 Softmax 需要维护 Running Maximum、Normalization Sum 和输出累加器。

对当前分块：

\\[ m\_{\rm new}=\max(m\_{\rm old},\max S\_{\rm tile}) \\]

\\[ \alpha=e^{m\_{\rm old}-m\_{\rm new}},\qquad P\_{\rm tile}=e^{S\_{\rm tile}-m\_{\rm new}} \\]

\\[ l\_{\rm new}=\alpha l\_{\rm old}+\sum P\_{\rm tile} \\]

\\[ A\_{\rm new}=\alpha A\_{\rm old}+P\_{\rm tile}V\_{\rm tile} \\]

最终：

\\[ O=A/l \\]

需要特别处理 Causal Mask、Head Indexing、归一化、精度转换，以及尾部 Tile。

### 5.3 固定考核矩阵

Attention 核心测试配置（B=1、H=8）

| Sequence Length | D=64 | D=128 |
| --------------- | ---- | ----- |
| 64              | 必测   | 必测    |
| 128             | 必测   | 必测    |
| 256             | 必测   | 必测    |
| 512             | 必测   | 必测    |
| 1024            | 必测   | 必测    |

输入 Layout 统一为 `[B,H,S,D]`。如果实际使用 `[B,S,H,D]`，必须明确说明并确保 Baseline 与 Triton 一致。

### 交付与验收

| 交付文件                   | 内容                      |
| ---------------------- | ----------------------- |
| `kernels/attention.py` | Triton Attention Kernel |
| `tests/attention/`     | 所有 Shape 的正确性验证         |
| `attention_t0.csv`     | 初始 Attention 实现结果       |
| `attention_t2.csv`     | Tensor/DXA 优化后的结果       |
| `P5_attention.md`      | 算法、布局、精度和性能分析           |

Phase Gate： 全部十种 Attention 配置必须能够自动运行并有明确状态；对于标记为 Supported 的配置，必须通过精度验证。目标是十种配置全部正确，不允许静默排除 S=1024 或 D=128。

## Phase 6 — Full Benchmark & Performance Analysis

目标：完成系统性的正确性和性能评估，形成课程报告中能够直接使用的表格、曲线与分析结论。

### 6.1 Benchmark 执行要求

每个 Case 使用统一的数据生成方式和硬件配置，至少记录：

| 指标                  | 定义                            |
| ------------------- | ----------------------------- |
| Correctness         | Pass/Fail、最大绝对误差、相对误差、NRMSE   |
| Device Cycles       | Vortex 设备执行周期                 |
| Speedup             | Native Cycles / Triton Cycles |
| FLOPs/Cycle         | 有效浮点运算数 / Device Cycles       |
| TCU Utilization     | TCU 的有效执行利用率，取决于可用 Counter    |
| DXA Utilization     | DXA 的有效执行利用率，取决于可用 Counter    |
| Compilation Time    | Triton 编译耗时                   |
| Simulator Wall Time | Host 实际运行模拟器的耗时               |
| Code Size           | 生成 Device Binary 的大小          |

对于 GEMM：

\\[ \mathrm{FLOPs}=2MNK \\]

\\[ \mathrm{FLOPs/Cycle}=\frac{2MNK}{C\_{\mathrm{device}}} \\]

\\[ \boxed{\mathrm{Speedup}=\frac{C\_{\mathrm{native}}}{C\_{\mathrm{triton}}}} \\]

Attention 可以采用 \\(4BHS^2D\\) 作为 Dense-equivalent FLOPs，并同时注明 Causal Mask 下实际执行运算数量可能不同。所有 Attention 图表必须使用同一种定义。

不要直接把 FLOPs/Cycle 写成 TFLOPS，除非明确指定并证明所用的目标时钟频率。也不要把编译时间或 Host 模拟器耗时混进 Kernel Execution Cycles。

### 6.2 核心实验组

| Experiment | 内容                          | 要回答的问题                               |
| ---------- | --------------------------- | ------------------------------------ |
| E1         | T1 GEMM vs Native           | Compiler 能否有效使用 WGMMA？               |
| E2         | T2 GEMM vs T1               | DXA 带来了多少性能变化？                       |
| E3         | T3 GEMM vs T2               | Pipelining 是否真正隐藏访存延迟？               |
| E4         | Triton Attention vs Native  | Attention 是否能自动映射到 Vortex？           |
| E5         | GEMM Shape Scaling          | 随 N 增大，性能变化的原因是什么？                   |
| E6         | Attention S/D Scaling       | 不同 Sequence 和 Head Dimension 的瓶颈是什么？ |
| E7         | Tile Configuration Ablation | 资源和 Tile Size 如何影响性能？                |
| E8         | Compiler Overhead           | 编译成本是否合理？                            |

### 6.3 实验执行原则

建议先跑 Correctness，再进行完整性能评测。

对于每个 Case，使用固定的输入、Seed、配置和实现版本。性能测试建议执行一次 Warmup 和至少三次测量；如果设备周期完全确定，可以报告确定值及重复验证结果，否则报告中位数及波动。

SimX 较大规模运行可能消耗大量主机时间，所以 Runner 必须支持单个 Case Timeout、断点续跑和保存部分结果。对于超时 Case，记录 `TIMEOUT`，不能记为 `FAIL` 或直接删除。

在小规模关键 Case 上，增加 RTL Simulation 交叉验证。SimX 可以作为主要迭代平台，但重要架构或性能结论应尽可能用 RTL 仿真确认。

### 6.4 必须生成的图表

最终报告至少准备以下六类图：

论文/课程报告图表清单

Figure 1 — GEMM Execution Cycles vs Matrix Size

Figure 2 — GEMM Speedup vs Handwritten Vortex

Figure 3 — GEMM T1/T2/T3 Ablation

Figure 4 — Attention Execution Cycles vs Sequence Length（D=64/128）

Figure 5 — Attention Speedup vs Native

Figure 6 — TCU/DXA Utilization and Performance Bottlenecks

Figure 7 — Compilation Time vs Kernel Complexity（建议）

### 交付与验收

- `experiments/results.jsonl`：所有原始实验结果。
- `experiments/summaries/`：按 GEMM、Attention、Implementation Version 汇总。
- `reports/figures/`：自动生成的图表及其绘图脚本。
- `P6_evaluation.md`：性能变化、瓶颈和失败原因的分析。
- `reports/final_report.md`：课程报告初稿。

Phase Gate： 全部 16 个主要 GEMM/Attention Shape 都有明确结果或失败原因；图表可从原始数据重新生成，并且每个关键结论都有对应实验支持。

## Phase 7 — Research Extension（可选）

目标：在课程 Backend 复现的基础上寻找可以发展成论文的编译器创新。

不建议一开始就开展复杂的 Compiler Scheduling Research。应当先利用 Phase 6 的实验定位实际瓶颈。

优先考虑两个方向：

A. Architecture-aware Async Pipeline Scheduling

研究自动决定 DXA Prefetch 距离、Buffer 深度及 Producer/Consumer Warp 的分配策略，并与简单 Double Buffering 对比。

B. Resource-aware Tile Selection

建立基于 Vortex TCU Shape、Local Memory、Warp 数量与数据搬运成本的 Tile Cost Model，减少无效的配置搜索。

最终是否继续投入取决于 Phase 6 的 Profile：如果性能瓶颈主要是低效 Layout Conversion，那么应优先研究 Layout Optimization，而不是预先假定 Pipelining 一定是正确方向。

交付一个 `research_opportunities.md`，记录每个潜在方向的证据、与已有方法的区别、需要新增的实验和预期研究风险。

# 6. 贯穿整个项目的记录和分析规范

这是我认为这份计划里最不能省略的一部分。你将使用 AI 持续修改 Compiler，而编译器项目非常容易遇到“最后能运行，但不知道哪一次修改带来了性能变化”的问题。

因此需要同时保留三层记录。

## 6.1 第一层：Machine-readable Experiment Records

每次运行都必须自动追加到 `experiments/results.jsonl`，而不是人工维护 Excel 表格。

建议采用以下 Schema：

```

{
  "run_id": "gemm_512_T2_seed0",
  "phase": "P4",
  "workload": "gemm",
  "implementation": "triton_dxa",
  "shape": {
    "M": 512,
    "N": 512,
    "K": 512
  },
  "dtype": "fp16_accfp32",
  "seed": 0,
  "simulator": "simx_timed",
  "vortex_commit": "<git_sha>",
  "triton_commit": "<git_sha>",
  "backend_commit": "<git_sha>",
  "hw_config_hash": "<sha256>",
  "status": "NOT_RUN",
  "correctness": {
    "max_abs_error": null,
    "max_rel_error": null,
    "nrmse": null
  },
  "performance": {
    "device_cycles": null,
    "retired_instructions": null,
    "tcu_utilization": null,
    "dxa_utilization": null,
    "compile_time_ms": null,
    "simulator_wall_time_ms": null
  },
  "artifacts": {
    "log": null,
    "llvm_ir": null,
    "assembly": null,
    "binary": null,
    "trace": null
  }
}

```

这里的 `null` 是尚未测量的值，不能自动替换为 0。

对于 Attention，还需要记录 `B/H/S/D/causal`；对于 GEMM，需要记录 Tile Size、Warp 数量、Pipeline Stages 等编译参数。

每次运行必须生成唯一 ID，保留原始日志和结果，不允许新实验覆盖旧实验。

## 6.2 第二层：Implementation & Design Log

每次有实质性修改，AI 必须追加一条 Implementation Record。

建议采用以下模板：

Implementation Record — IR-XXX

模板：`docs/implementation_log.md`

Objective

本次要解决什么问题？为什么需要这个修改？

Hypothesis

预计修改后会发生什么变化？应该如何验证？

Files Changed

修改了哪些文件、类、函数或 Compiler Pass？

Implementation

核心实现机制与设计决策，包括不变量和潜在副作用。

Validation

运行了哪些命令、测试、Benchmark？对应 Run ID 是什么？

Results

预期和实际结果分别是什么？是否引入 Regression？

Analysis

改进或失败的根本原因是什么？需要什么额外证据？

Conclusion / Next Action

保留、回滚，还是进一步修改？对应 Git Commit 是什么？

不仅成功记录要保存，失败也要保存。

例如：

- 由于 Local Memory Layout 不匹配，WGMMA 输出错误。
- DXA Descriptor 配置错误，导致某个 Tile 越界。
- Barrier 等待条件错误，造成 SimX Deadlock。
- 增加 Buffer Depth 后寄存器使用量上升，性能反而下降。

这些信息对课程报告中的 Implementation Challenges 和论文中的 Design Insights 都很有价值。

## 6.3 第三层：阶段总结报告

每个阶段结束时，AI 必须生成 `docs/phases/Px_*.md`。

必须包含以下五部分：

| 部分                    | 必须回答的问题       |
| --------------------- | ------------- |
| What was implemented? | 实际完成哪些功能？     |
| What was verified?    | 哪些测试证明功能正确？   |
| What are the results? | 关键数据、图表、实验 ID |
| What did we learn?    | 为什么这些设计有效或无效？ |
| What remains?         | 未完成的问题与下一阶段依赖 |

一个特别重要的要求是：不要让 AI 只记录最终最优结果。

如果尝试了四种 Tile Size，应该保存四个实验。如果尝试了两种 Barrier 方案，应该保留两种实现或对应 Git Commit，并记录为什么选择其中一种。

# 7. AI Agent 的执行和验收规则

建议把以下内容放入自己仓库的 `AGENTS.md`，作为所有 Coding Agent 的长期工作规范。

# AI Development Protocol — Triton Compiler for Vortex

## Mission

Implement and evaluate a Triton-to-Vortex compiler backend according to `PROJECT_PLAN.md`. The implementation must be correct, reproducible, and supported by experimental evidence.

## Execution Rules

1. **Work phase by phase.** Complete the current phase's acceptance criteria before starting the next phase. Do not silently skip tasks.
2. **Inspect before changing.** Read the relevant pinned Vortex and Triton source files, documentation, ABI definitions, and existing tests before implementing a feature. Do not invent APIs, instructions, build commands, or file paths.
3. **Make incremental changes.** Each meaningful change must address a clearly stated objective and should be independently testable.
4. **Validate continuously.** Run minimal correctness tests first, followed by regression tests and the relevant benchmarks.
5. **Preserve reproducibility.** Record Git commits, hardware configuration, build flags, environment, benchmark inputs, command lines, and random seeds.
6. **Record failures.** Save compiler errors, runtime errors, failed outputs, timeouts, traces, and unsuccessful optimization attempts. Explain the suspected and confirmed causes.
7. **Never fabricate results.** If a metric is unavailable, mark it as unavailable. If a test was not executed, report `NOT_RUN`. If it fails, report `FAIL` with supporting logs.
8. **Separate correctness and performance.** Do not use functional-mode simulator cycles for hardware performance claims. Do not compare kernels using different precisions, configurations, or computational semantics without explicitly labeling the differences.
9. **Preserve all experimental evidence.** Append machine-readable experiment records and retain raw logs, generated IR, assembly, binaries, and traces when relevant.
10. **Finish with documentation.** After every meaningful implementation step, update `docs/implementation_log.md`. At the end of each phase, write the phase report.

## Required Output After Each Phase

- Implementation summary
- Source files added or modified
- Exact build and test commands
- Acceptance tests and their results
- Benchmark results, if applicable
- Git commit(s)
- Known issues and technical risks
- Recommended next steps

## Final Requirement

Do not claim a phase is complete unless its stated acceptance criteria are satisfied. If a blocking issue prevents completion, report the blocker, supporting evidence, attempted solutions, and a concrete recovery plan.

这个规范可以减少 AI Agent 在复杂 Compiler 项目里常见的几种问题：修改过大、失去原始 Baseline、凭直觉优化、混淆仿真指标，以及只保留最后一次输出。

# 8. 最终验收总表

下面这个表可以作为整个项目的 Master Checklist。

P0 — Environment & Architecture

Vortex SimX、TCU/DXA 跑通，工具链及 ABI 确认

P1 — Native Baselines

建立 GEMM/Attention Reference 和 Benchmark Runner

P2 — Minimal Compiler Backend

Triton vector_add、load/store 能在 Vortex 执行

P3 — WGMMA GEMM

tl.dot 正确使用 TCU，完成 GEMM Shape 测试

P4 — DXA Integration

实现异步搬运及正确同步，完成 T1/T2 对比

P5 — Attention

十组 Attention 配置完成自动执行与验证

P6 — Evaluation & Report

完成系统性 Benchmark、Ablation、图表和分析

P7 — Research Extension

基于瓶颈提出并评估新优化方向（可选）

阶段完成进度

0/8

## 9. 最终交付文件

最终 Project Repository 应当至少可以提供：

| Deliverable                  | 具体内容                             |
| ---------------------------- | -------------------------------- |
| Compiler Backend             | 可复现构建的 Triton-to-Vortex Backend  |
| GEMM Kernel                  | 64×64 到 2048×2048 的正确性与性能结果      |
| Attention Kernel             | H=8、D=64/128、S=64–1024 的结果       |
| Native Baselines             | 可复现的 Vortex 手写 GEMM/Attention 实现 |
| Benchmark Suite              | 统一的输入生成、执行、验证和性能测量               |
| Experiment Dataset           | 原始 JSONL、日志、配置和版本信息              |
| Evaluation Figures           | 性能、消融、利用率和编译开销图表                 |
| Implementation Documentation | 每个阶段的设计、修改、调试和结论                 |
| Final Report                 | 项目实现、评测及潜在论文方向                   |

## 10. 如何判断整个项目成功？

可以分成三个不同层次，不要把课程要求和研究扩展混在一起。

最低可运行成果： 完成 Phase 0–3，让 Triton 生成的 GEMM 真正在 Vortex WGMMA 上正确运行，并具备可重复的 Benchmark。即使其他阶段遇到工程障碍，这也是重要的阶段性成果，但不等同于完成全部课程 Scope。

课程目标： 完成 Phase 0–6，包含 DXA 支持和 Attention，并针对所有要求的 Shape 给出正确性、性能和可复现记录。即使性能不如手写 Kernel，也必须解释瓶颈，而不是只展示成功结果。

论文级延伸： 在 Phase 6 的数据基础上提出可泛化的编译器方法，通过完整 Baseline、消融实验和多硬件配置验证证明它的价值，而不仅仅是将现有功能移植到 Vortex。

最值得坚持的原则是：每个阶段都同时交付可运行的代码、可重复的实验和有证据支撑的分析。

这样即使最终只完成 Compiler Backend，你们仍然有一套可信的工程成果；如果后续发现 DXA Scheduling、Tile Mapping 或 Attention 的重要瓶颈，也能直接利用完整的实验记录继续开展论文研究。