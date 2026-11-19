# Triton Compiler for Vortex：完整实验报告

项目成员：Jiahao Zhang、Qiangsheng Yin

课程：CS254

报告整理日期：2026-11-18（America/Los_Angeles）

最终实验快照：2026-11-13T03:52:18.617983+00:00

本报告汇总 P0–P6 的实现、R1–R10 的优化、补测过程和最终性能。整理报告没有重新运行仿真。文中所有代码格式的路径均相对于**仓库根目录**；可点击链接按本报告在 `reports/` 中的位置解析。旧报告描述的是各自交付时的状态，不能直接当作当前状态。

## 1. 研究目标与完成范围

研究问题是：能否把 Triton 编写的计算内核编译到 Vortex，并通过张量指令、数据搬运和流水调度获得可验证的收益？我们依次建立普通 SIMT、WGMMA、DXA 和预取流水路径，以 GEMM 和 causal attention 检查正确性、性能及资源代价。

实际编译路径为：

```text
Triton Python → canonical TTIR → cooperative C++
              → Vortex LLVM → RV32 LLVM IR / assembly / ELF / vxbin
              → timed SimX → 全输出 CPU 对照与硬件计数检查
```

后端按 TTIR 操作、形状、内存访问和循环结构执行 lowering，不按 GEMM/attention 函数名选择手写内核。已测试 masked load/store、pointwise、循环、部分 reduction 和 FP16 输入/FP32 累加的 dot。未支持的结构显式报错。

这是固定版本、固定硬件上验证的 TTIR 子集原型。它尚未实现完整 TritonGPU/MLIR lowering，也没有接入通用 `kernel[grid]` 启动接口；不同 warp 宽度、硬件接口和多核心运行尚未验证。

最终结果为：

- T1/T2/T3 共 **45/45** 项完成 timed SimX 和完整输出检查，包括所有 1024 测试。
- 加上 Naive/T0、Native 后，75 项比较中 **66 PASS、9 TIMEOUT**；超时项没有 cycles。
- T2 在全部 15 个工作负载尺寸组合中都是 T1/T2/T3 中最快的方案。
- GEMM1024 的 T2 为 **224,117,717 cycles**，相对官方 Native 为 **1.58×** 加速。
- R6–R10 五轮均达到各自冻结的验收目标；R11 仅有提案，尚未执行。

原始研究材料：[proposal](../doc/Triton_Compiler_for_Vortex_Proposal.pdf)、[执行计划](../doc/Triton%20Compiler%20for%20Vortex%20Implementation%20Plan.md)。对应路径为 `doc/Triton_Compiler_for_Vortex_Proposal.pdf` 和 `doc/Triton Compiler for Vortex Implementation Plan.md`；文件字节及 SHA-256 保持原样，见 `doc/source_manifest.json`。

## 2. 实验配置

### 2.1 固定的 Vortex 硬件

| 项目 | 最终比较使用的配置 |
| --- | --- |
| ISA / ABI | RV32，`riscv32-unknown-elf`，`ilp32f` |
| 模拟器 | timed SimX |
| 核心数 | 1 |
| 每 warp 线程数 | 4 |
| 每核心驻留 warp 上限 | 16，即 64 个线程上下文 |
| Issue width | 4 |
| 每 CTA 的 warp 数 | 4，即 16 个线程 |
| Local memory | 16 KiB，每核心 |
| I-cache / D-cache | 各 16 KiB；L2/L3 未启用 |
| 张量与搬运扩展 | TCU、WGMMA、DXA 启用，FP16 张量操作 |

配置采用固定版本中官方 `tests/regression/sgemm_tcu_wg_dxa_mcast/Makefile` 的设置，并非未修改的 Vortex 全局默认值。全局默认驻留 warp 为 4、issue width 为 1，张量/DXA 扩展关闭。本项目保留 RV32、每 warp 4 线程和 16 KiB local memory，使用上述官方测试的增强设置。最终 Naive、T1、T2、T3、Native 均使用相同的增强硬件模型。

配置原始宏和哈希：`experiments/configs/vortex.json` 中的 `variants.tensor_dxa`；`variants.ordinary` 是早期环境检查保留的普通核心配置，不是最终性能表的硬件。来源分析：`reports/compiler_scope.md`。

### 2.2 软件版本与运行资源

| 项目 | 固定版本或策略 |
| --- | --- |
| Vortex | v3.0，`942e381aadd9660128470dc5c0d18ad27d7e0a4b` |
| Triton | v3.3.1，`d654e0f2d91f07496454e0fcbec2a9b97df37d47` |
| Vortex LLVM | 20.1.8 |
| Triton LLVM | 21；不与 Vortex LLVM 的 C++ 对象混合链接 |
| Python / NumPy | 3.10.10 / 2.2.6 |
| 绘图环境 | Matplotlib 3.10.3 |
| 计算节点 | 仅 c00–c05；最终批次在 c02/c03/c04 |
| 最终每个仿真任务 | 8 个主机 CPU、1 GiB 内存 |
| 进程时限 | 新小测试 1200 秒；未成功或大尺寸重试 3600 秒 |
| 大尺寸 Slurm 时限 | 65 分钟，为归档和检查留出时间 |

软件和子模块版本见 `environment.lock`。8 个主机 CPU 用于运行模拟器，不改变被模拟的单核心 GPU。早期 R1–R5 使用过 1 个主机 CPU 和更长的大尺寸时限，因此不能把不同节点/批次的主机耗时比当作设备加速比。

代码、报告和持久记录存放在 home；编译、缓存和仿真使用所属节点的项目 scratch。归档校验完成后才清理已结束的工作目录；不删除活跃任务、可复用环境或原始结果日志。配置与调度记录在 `experiments/configs/`，清理记录在 `experiments/cleanup.jsonl`，最终存储检查在 `reports/optimization_next/`。

### 2.3 工作负载、精度与基线

| 工作负载 | 尺寸与精度 |
| --- | --- |
| GEMM | M=N=K=64/128/256/512/1024；FP16 输入、FP32 累加 |
| Causal attention | B=1、H=8；S=64/128/256/512/1024；D=64/128 |
| Attention 中间值 | FP32 scores/online softmax state；用于 PV 的概率为 FP16 |
| 边界验证 | 非整齐矩形、尾块、零/负/奇/偶循环次数、别名和 live observer 等 |

2048 GEMM 仅保留历史状态，已按要求排除在后续优化及最终验收之外。

| 名称 | 定义及比较意义 |
| --- | --- |
| Naive/T0 | Triton 经本后端生成的普通 SIMT，禁用 WGMMA/DXA lowering；是编译器消融，不是独立手写优化基线 |
| T1 | WGMMA + 普通内存加载；包含布局、直接片段读取和成对 FP16 加载优化 |
| T2 | WGMMA + 串行 DXA 搬运，包含 local storage 复用 |
| T3 | 实际的两阶段 DXA 预取；具体 K/V 或 A/B 选择随工作负载变化 |
| Native GEMM | 直接编译固定版本官方 `sgemm_tcu_wg_dxa_mcast/kernel.cpp`；本项目提供公共输入、driver 和检查 |
| Native attention | 项目实现的未融合 transpose K → QK → causal softmax → PV；两次 GEMM 复用官方内核，显式写出 S×S 中间值 |

Native attention 在归一化后把概率转 FP16，融合内核在分块未归一化概率处转 FP16。因此 attention 对 Native 的加速同时包含融合、causal 无效工作消除、数据流和舍入位置差异，不能作为优于最佳等价手写融合内核的证据。基线实现位于 `baselines/vortex_native/`，来源和二进制哈希见 `reports/compiler_scope.md`、`experiments/configs/native_artifacts.json`。

## 3. 测量与正确性方法

CPU reference 从与设备相同、已经量化为 FP16 的输入计算 float64 参考值。最终每一个输出元素均检查：

```text
abs(device − reference) <= 0.003 + 0.003 * abs(reference)
```

不通过放宽阈值接受优化。小型编译器探针还包含更严格的检查。每条已完成记录保留输出形状、元素数、输入/输出/reference 哈希、最大误差、NRMSE、实际 cycles、计数器和编译产物。基于 tile/grid/causal 边界独立计算 TCU/DXA 工作量，并与动态计数比较。

设备性能统一使用每次启动的 **timed SimX cycles**；编译 API 时间、Native build 时间、主机仿真耗时单独记录。没有假定目标频率，不换算实测毫秒或 TFLOPS。GEMM 的 FLOPs 使用 2MNK；attention 的曲线统一使用 4BHS²D 的 dense-equivalent 工作量，它不等于实际 causal/padding 张量操作数。

每次尝试使用独立 worker/device 生命周期。最终 45 项每项有一个主要样本；GEMM64 和 S64D64 的 T1/T2/T3 共六组还进行了 1 次 warmup、3 次测量，cycles 完全复现。Warmup 预热主机/编译缓存，不代表保留设备 cache。大尺寸单样本不提供统计误差条。

最终独立审计确认 45 个完整结果、15 组重新生成的输入哈希、五轮目标、二进制指令编码和计数公式。152 条是 R6–R10 累计通过的每轮正确性记录，不能解释成 152 个互不重复的测试方法。审计文件：`reports/optimization_next/delivery_verification.json`。

## 4. P0–P6：建立可运行的编译与评估路径

| 阶段 | 目标与完成内容 | 当时的验收及限制 | 文档记录位置（根目录相对路径） |
| --- | --- | --- | --- |
| P0 | 固定源码、工具链、ISA/ABI、WGMMA layout、DXA/barrier 和 counter 接口 | 复现普通及张量/DXA native 内核和 frontend；固定版本与配置 | `docs/phases/P0_environment.md`；`environment.lock` |
| P1 | CPU reference、统一 runner、Native GEMM/attention | 小尺寸数值通过，16 个原始 shape 均有状态；大尺寸短探针超时不算正确性通过 | `docs/phases/P1_baselines.md`；`benchmarks/`；`baselines/` |
| P2 | 真正从 Triton 编译到 Vortex 执行 | 7 项检查，包括 masked GEMM、3D launch、整数 wrap；保留 TTIR 到 binary 的各阶段 | `docs/phases/P2_backend.md`；`backend/vortex/` |
| P3 | 将 dot 降为 WGMMA，建立布局与累加映射 | 小 GEMM/矩形通过，并用 binary/counter 证明张量执行；大尺寸有显式超时 | `docs/phases/P3_wgmma.md`；`experiments/summaries/gemm_t1.csv` |
| P4 | eligible load 的 DXA staging 与正确同步 | 12 项隔离检查、9 次 timed 运行；保留 T1/T2 对照及同步修复 | `docs/phases/P4_dxa.md` |
| P5 | causal、多头、融合 streaming attention | 10 种 attention shape 全部可调用且有状态；当时仅小尺寸通过，未完成所有大尺寸数值检查 | `docs/phases/P5_attention.md` |
| P6 | 汇总正确性、性能、消融、复现与报告 | 16 个原始主 shape 有状态，T2 为 10 PASS/6 TIMEOUT；8 类图各有 3 种格式；RTL build 未成功 | `docs/phases/P6_evaluation.md`；`reports/P6_report_snapshot.md` |

完整阶段目标在 `doc/goals.md`，实现日志在 `docs/implementation_log.md`。阶段完成表示达到当时记录的 gate，不表示最终所有大尺寸或 RTL 均已通过；后续优化和补测才完成当前的 45 项张量方案矩阵。

## 5. R1–R5：布局、搬运与流水的第一轮迭代

这一组优化建立 T3，并完成 40 个选定性能点。当时完整 75 项基线矩阵只有 47 PASS、14 未测和 14 历史超时，尤其没有 T1 attention 的 timed 结果。记录位置：`doc/optimization_goals.md`、`reports/optimization/summary.md`、`reports/optimization/coverage.md`。

### R1：T1 布局与循环状态存储

目标是降低普通加载到 WGMMA 的软件整理开销。复用已证明可复用的 loop-carried local storage，并把只有 dot-B 消费的 FP16 数据直接放入 BlockMajor 布局，避免逐 K 块重新打包和 staging barrier。

在相同 BK16、硬件和输入下，GEMM64/128/256 从 640,643/4,923,463/38,548,415 降至 500,747/3,823,222/30,189,413 cycles，减少 **21.8%–22.4%**。Local storage 从 2432 降至 1280 bytes；GEMM64 LSU traces 从 88,832 降至 64,128。12 个配对运行及 old-carry observer 通过，但仅对满足条件的 N8 布局使用该路径。

剩余问题是普通加载仍贵、K tile 较小。下一轮改为联合考察搬运深度与存储复用。记录：`reports/optimization/R1.md`、`reports/optimization/R1_table.md`。

### R2：T2 搬运深度与 local storage 复用

在 BK16/32/64/128/256 上比较小尺寸、256 和 masked shape，共 15 次数值通过。仅根据 GEMM256 的结果选 BK64，再验证 1024。相对原始 BK16、不复用存储的 T2，64 和 256 分别加速 **2.04×、2.60×**。GEMM1024 完成于 **232,457,396 cycles**，全部输出通过。

BK 并非越大越好：BK128/256 增加 local memory 和 padding；masked shape 更偏好 BK32。没有把占用率下降当作已测事实。剩余成本是串行 DMA 等待和同步。记录：`reports/optimization/R2.md`、`reports/optimization/R2_selection.json`。

### R3：实现真正的 T3 双缓冲

把满足条件的 affine TTIR loop 降为 prologue、交替双 bank 的 steady state 和 drain。DMA transaction barrier 保护当前读，reader fence 防止过早覆盖，最后一轮不再预取。嵌套 loop 或循环内 global write 等未支持结构显式拒绝。

7 项循环/尾块同步检查和 9 个 timed GEMM 通过，但性能没有获益：BK64 的 GEMM256，T2 为 **4,146,457**，T3 为 **4,954,213 cycles**，T3 多用约 **19.5%**。Local storage 从 3584 增至 6656 bytes。这个负结果说明双缓冲实现正确并不保证有效隐藏延迟。

下一轮针对可证明多余的同步和 attention 布局处理。记录：`reports/optimization/R3.md`、`reports/optimization/R3_table.md`。

### R4：同步消除与 attention operand view

对只读 BlockMajor operand 选择性消除 barrier，并让 attention 的 K 转置保留 KMajor view，避免显式布局复制。宽 V 使用 KMajor destination。初次消除 KMajor 的微块同步引发 SimX TCU buffer miss；检查固定版本 refill key 后恢复该路径同步，保留 reader fence。没有修改模拟器来制造收益。

GEMM256 T3 从 **4,954,213 降至 4,695,319 cycles，减少约 5.2%**。Attention S128D64 的 T2 从 31,353,407 降至 15,396,085；S128D128 从 50,449,465 降至 21,781,040 cycles。T2 GEMM 在部分设置反而变慢，因此保留更优的旧设置。

T3 D128 为适应 16 KiB 只能用 BO64，重复 QK/softmax，张量工作量为完整输出的 1.5 倍，成为下一阶段的主要问题。记录：`reports/optimization/R4.md`、`reports/optimization/R4_table.md`。

### R5：NRC 宽度选择与 1024 验证

在相同布局/张量工作下比较 NRC8 和 NRC16，并只用 S128 选择策略。T2 D64 从 15,396,085 降至 14,967,291 cycles，D128 从 21,781,040 降至 21,360,602，约 **2%–3%** 收益；T3 D64 保留较快的 NRC8，不能假定所有内核都受益于更宽指令。

最终第一组 40 个选定测量全部通过，含 GEMM1024 的 Native/T1/T2/T3 和全部选定大 attention T2/T3。GEMM1024 的 T1/T2/T3 为 1,839,374,799 / 232,457,396 / 253,874,273 cycles。T1 保守同步对照主机仿真用时约 10,158 秒，暴露普通加载路径的巨大成本。T3 S1024D128 为 1,829,749,183 cycles，仍受重复计算限制。

转置源的 live observer 还发现提前复用错误：仅允许 single-use source 转移所有权，其余保留 copy；反例修复后通过。记录：`reports/optimization/R5.md`、`reports/optimization/R5_selection.json`、`reports/optimization/verification.json`。

## 6. CPU 验证与基线补测

### 6.1 单个 SimX 增加主机 CPU 的效果

在相同节点、相同设备 binary、相同模拟硬件下控制 CPU affinity。当前运行时每点 3 次重复，GEMM128 从 1 CPU 的中位数 15.344 秒降至 8 CPU 的 13.619 秒，约 **1.127×**；S64D64 从 11.688 降至 10.679 秒，约 **1.094×**。实际 CPU seconds/wall 接近 1，不能声称近线性多核加速。

独立 `SIMX_MT=8` 实验确认只有 2 个 active worker domains，未显示优于当前运行时分配 8 CPU 的稳定收益，故未采用。后续按要求每任务分配 8 CPU，并让独立尺寸并发运行。记录：`reports/baseline20/cpu_scaling.md`、`reports/baseline20/cpu_scaling.json`；原始证据在 `experiments/runs/cpu-scaling-655144/`。

### 6.2 20 分钟与 1 小时补测

| 批次 | 重试范围 | 新通过 / 仍超时 | 当时完整矩阵 |
| --- | --- | --- | --- |
| BASELINE20 | 28 项未完成结果，1200 秒/项 | 12 / 16 | 59/75 PASS，无未尝试项 |
| BASELINE60 | 上轮剩余 16 项，3600 秒/项 | 6 / 10 | 65/75 PASS |
| R10 最终集成 | 新源码的全部 T1/T2/T3 共 45 项 | 45 / 0 | 合并保留基线后 66/75 PASS |

BASELINE60 结束时 T1 S1024D128 仍超时；R10 才通过实际优化解决。历史长时限成功点并没有重新统一成 20 分钟或 1 小时测量。TIMEOUT 表示进程预算内未完成，PREEMPTED 表示调度器抢占，二者均保留 null cycles；编译失败和数值 FAIL 也单独记录。

长任务中 runtime 的十秒 “nothing is executing” 提示本身不是死锁证明：固定版本按未退休命令时间打印警告，同样会出现在最终成功的运行中。真正终止由 runner 的进程期限或 Slurm 控制。记录：`reports/baseline20/findings.md`、`reports/baseline60/findings.md`、`reports/baseline60/coverage.csv`、`experiments/snapshots/BASELINE60_results.jsonl`。

## 7. R6–R10：第二组五轮优化

本组在 BASELINE60 冻结后启动，每轮先重现控制组，再变更编译器，并保留未达标尝试。硬件、输入和精度固定；除明确改变算法工作的 R9 外，要求张量/DXA 工作一致。非目标配对结果的 cycles 回退不得超过 5%。目标文件为 `doc/optimization_goals_R6_R10.md` 和 `doc/R7_goal.md` 至 `doc/R10_goal.md`。

### R6：启动参数、线程数与普通 copy loop

目标：T1 GEMM128/256 cycles 几何均值至少下降 15%。入口保存 launch ABI 值及 program/grid ID，用编译元数据中的 `4*num_warps`，并对 eligible 普通 global-load copy 做 4 倍展开；不把输入指针内容假定为不变或无别名。

只保存参数的 V1 降低 2.42%，加已知线程数的 V2 降低 11.04%，均未达标。V3 接受：128 从 **3,801,836 → 2,487,937**，256 从 **29,116,204 → 18,856,509 cycles**，几何均值下降 **34.90%**；18 项检查、8 个配对比较通过。

指令数下降但 LSU traces 增加，静态 spill/reload 位置也更多。这只能提示寄存器压力，不能量化动态 spill 代价。A 仍经 local staging，形成 R7 目标。记录：`reports/optimization_next/R6/findings.md`、`reports/optimization_next/R6/acceptance.json`；接受源码 `experiments/snapshots/R6_v3/`。

### R7：只读 A 直接生成 WGMMA fragment

目标：相对 R6，T1 GEMM128/256 几何均值至少再降 20%。只对 single-consumer FP16、已证明只读且非嵌套的循环延迟 A materialization，直接生成 packed fragment；完整 tile 使用统一边界证明，尾块保留 masked fallback，intervening write 保留原路径。

V1 重复计算 mask/alignment，尽管节约 2 KiB local memory，cycles 反而增加 2.80%，被拒绝。V2 把完整 tile guard 移出 fragment loop 后，128 从 **2,487,937 → 1,395,460**，256 从 **18,856,509 → 10,454,988**，几何均值下降 **44.23%**。Local storage 从 3584 降至 1536 bytes；21 项检查、8 个配对通过，六个 T2/T3 控制 cycles 不变。

下一个瓶颈转为 attention 的 row-state、copy 和数学辅助操作。记录：`reports/optimization_next/R7/findings.md`、`reports/optimization_next/R7/acceptance.json`；接受源码 `experiments/snapshots/R7_v2/`。

### R8：attention row-state、FP16 conversion 与 exp 范围特化

目标：T2 S128D128 至少减少 10%。复用 dead intermediate 中的 row 值，消除稳定且非 carried 的 loop-yield copy；实现保留原设备行为的 FP32→FP16 RNE 转换，并对 [-87,0] 内 exp 使用同一个八阶 FP32 多项式及原运算顺序，范围外保留原 fallback。这不是改用数学精确 exp，也没有降低概率精度。

仅存储复用/loop-yield 降低 1.23%；三种 in-place B layout 虽数值通过，却分别回退 21.89%、10.87%、9.77%，未被采用。最终组合使 **20,016,857 → 14,982,325 cycles，下降 25.15%**，local memory 从 16064 降至 16000 bytes；40 项检查、8 个配对通过。

转换检查覆盖 245,760 个 normal 边界、8192 个 subnormal 边界及 2094 个特殊值；34,845 个 exp 输入与原设备 FP32 位一致。有限样本补充代数范围证明，不代表穷举全部 FP32 输入。T3 D128 仍因 BO64 重复工作，成为 R9 的目标。记录：`reports/optimization_next/R8/findings.md`、`reports/optimization_next/R8/acceptance.json`；接受源码 `experiments/snapshots/R8_v7/`。

### R9：T3 D128 完整输出与 first-load K pipeline

目标：T3 S128D128 至少减少 25%，并消除 BO64 引起的重复 QK/softmax。在已证明的 terminal-store epilogue 条件下直接读取外层 Q；K 使用两个 bank、barrier1 做下一轮预取；V 用 barrier2 串行搬运。完整 BO128 在 **16000 bytes** 内运行，没有扩大硬件 local memory。

结果为 **22,592,029 → 15,563,543 cycles，下降 31.11%**。TCU uops 从 **1,769,472 → 1,179,648**，与完整输出 T2 相同；DXA transfers 从 **2432 → 1152**。这轮收益包含消除重复工作，不能归因于纯流水重叠。30 项检查、8 个配对通过，其余七个配对 cycles 不变。

别名/live observer/intervening write 和 S23D128 尾块验证保留；未引入指针 no-alias 假设。剩余问题是 T1 的半字逐元素 B 加载及 Q staging，交给 R10。记录：`reports/optimization_next/R9/findings.md`、`reports/optimization_next/R9/acceptance.json`；源码 `experiments/snapshots/R9_v1/`。

### R10：T1 成对读取、直接 B 布局与最终矩阵

目标：T1 GEMM128/256 几何均值至少降低 10%，T1 S128D128 至少降低 15%，并使所有选定 1024 项真实完成。对满足对齐、偶数 stride 和边界证明的 FP16 B 使用 32-bit paired reads；未满足条件时保留独立 scalar masks。Attention 直接形成 KMajor B，复用外层 Q 证明释放 local storage，D128 改用 BN16/BO128。

首个 attention 尝试仅降 10.62%，未达 15% 目标；V2 达 27.37%，V3 加 paired FP16 copy 后达到 **40,187,937 → 16,253,293 cycles，下降 59.56%**。GEMM128/256 从 **1,395,460/10,454,988 → 987,085/6,946,261**，几何均值下降 **31.45%**。43 项检查、9 个配对通过；全部 65,536 个 FP16 位模式的 copy 检查通过，其余六个 T2/T3 控制 cycles 不变。

最终 45 项全部通过。此前一小时超时的 T1 S1024D128 实测 **763,656,182 cycles**，worker 约 **1883.3 秒**，检查全部 **1,048,576** 个输出，max abs error **6.2312585e-5**、NRMSE **1.4549745e-4**。旧超时记录保留，不能为旧实现反推出 cycles 或声称某个精确超时加速比。

记录：`doc/R10_goal.md`、`reports/optimization_next/R10/findings.md`、`reports/optimization_next/R10/acceptance.json`、`reports/optimization_next/R10/final_matrix.csv`；接受小探针源码在 `experiments/snapshots/R10_v3/`，最终源码归档 `experiments/snapshots/R6_R10_delivery_source.tar.gz`。

### R6–R10 验收汇总

| 轮次 | 冻结目标 | 实测目标点收益 | 正确性记录 / 配对比较 |
| --- | --- | --- | --- |
| R6 | T1 GEMM128/256 几何均值至少降 15% | 降 34.90% | 18 / 8 |
| R7 | 同目标至少再降 20% | 降 44.23% | 21 / 8 |
| R8 | T2 S128D128 至少降 10% | 降 25.15% | 40 / 8 |
| R9 | T3 S128D128 至少降 25%，完整输出工作量 | 降 31.11% | 30 / 8 |
| R10 | T1 GEMM 至少降 10%、attention 至少降 15%，完整 1024 | 降 31.45% / 59.56%；45/45 最终项通过 | 43 / 9 |

各轮目标点不同，百分比不能相加，也不能用小尺寸的改善直接外推 1024。若某轮优化也改变其他内核，后轮以重新冻结、实际测得的控制组为准。

## 8. 最终选定配置与完整性能比较

### 8.1 分块及加载策略

| 工作负载 | T1 | T2 | T3 |
| --- | --- | --- | --- |
| GEMM | BM16/BN8/BK64，NRC8；direct A、paired packed B | 相同 tile；串行 DXA、local reuse | 相同 tile；A/B 两阶段 DXA |
| Attention D64 | BM16/BN32/BO64/NRC16；direct Q/B、paired loads | BM16/BN32/BO64/NRC16；串行 DXA | BM16/BN8/BO64/NRC8；K/V pipeline |
| Attention D128 | BM16/BN16/BO128/NRC16；direct Q/B、paired loads | BM16/BN8/BO128；PV 用 NRC16，窄 QK 用 NRC8；串行 DXA | BM16/BN8/BO128；direct Q、K pipeline、串行 V；宽/窄 dot 分别用 NRC16/8 |

BM/BN/BK/BO 分别表示对应的计算块维度，NRC 为张量累加布局宽度策略。T2/T3 attention 的 tile 可能不同，因此下面是各自选定方案的端到端对比，不是纯 pipeline 开关消融。每项实际参数和启动命令见 `experiments/configs/R10_final.json`，调度及重试选择见 `experiments/configs/R10_final_submission.json`。

### 8.2 各尺寸 cycles

以下表格单位为 **百万 cycles（M=10⁶），越小越好**。超时均为保留的一小时超时记录；“—”表示缺少可比的 Native cycles。精确整数和所有误差、编译/主机时间、资源及计数在 `experiments/summaries/R6_R10_final.csv` 和 `.json` 中。

**GEMM：M=N=K**

| 尺寸 | Naive/T0 | T1 | T2 | T3 | Native | Native/T2 加速比 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 4.122 | 0.154 | 0.089 | 0.111 | 0.086 | 0.97× |
| 128 | 32.134 | 0.987 | 0.560 | 0.697 | 0.640 | 1.14× |
| 256 | 254.728 | 6.946 | 3.924 | 4.687 | 4.968 | 1.27× |
| 512 | TIMEOUT (1 h) | 51.719 | 29.070 | 33.533 | 39.008 | 1.34× |
| 1024 | TIMEOUT (1 h) | 404.874 | 224.118 | 262.263 | 354.166 | 1.58× |

**Causal attention：D=64，B=1/H=8**

| 尺寸 | Naive/T0 | T1 | T2 | T3 | Native | Native/T2 加速比 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 148.340 | 3.929 | 3.333 | 3.372 | 17.378 | 5.21× |
| 128 | 527.032 | 11.699 | 9.696 | 10.606 | 62.941 | 6.49× |
| 256 | 1979.801 | 39.043 | 31.513 | 36.658 | 243.930 | 7.74× |
| 512 | TIMEOUT (1 h) | 140.997 | 111.513 | 135.110 | 956.886 | 8.58× |
| 1024 | TIMEOUT (1 h) | 532.480 | 416.964 | 517.408 | TIMEOUT (1 h) | — |

**Causal attention：D=128，B=1/H=8**

| 尺寸 | Naive/T0 | T1 | T2 | T3 | Native | Native/T2 加速比 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 64 | 294.676 | 5.289 | 4.936 | 5.083 | 18.727 | 3.79× |
| 128 | 1047.142 | 16.253 | 14.982 | 15.564 | 68.218 | 4.55× |
| 256 | TIMEOUT (1 h) | 56.121 | 50.407 | 52.971 | 262.177 | 5.20× |
| 512 | TIMEOUT (1 h) | 200.731 | 182.592 | 192.270 | 1034.683 | 5.67× |
| 1024 | TIMEOUT (1 h) | 763.656 | 692.296 | 726.238 | TIMEOUT (1 h) | — |

### 8.3 最佳方案与跨阶段改善

T2 在全部 15 个 shape 上均优于 T1/T3。GEMM64 的 Native 仍最快；其余 4 个 GEMM 尺寸的 T2 均优于 Native。Attention 有效 Native 配对上的 T2 加速为 D64 的 5.21×–8.58×、D128 的 3.79×–5.67×，须同时考虑前述融合与舍入差异。

最终 1024 的编译方案差距如下：

| 工作负载 | T1/T2 cycles 比 | T3 比 T2 多用 cycles |
| --- | ---: | ---: |
| gemm_1024 | 1.807× | 17.0% |
| attention_s1024_d64 | 1.277× | 24.1% |
| attention_s1024_d128 | 1.103× | 4.9% |

从 R5 的选定大尺寸到最终版本，改进如下。这是集成结果，包含多轮编译器变更和策略差异，不是单项优化的隔离收益。

| 工作负载 / 方案 | R5 cycles | 最终 cycles | cycles 减少 |
| --- | ---: | ---: | ---: |
| gemm_1024 / T1 | 1,839,374,799 | 404,874,013 | 77.99% |
| gemm_1024 / T2 | 232,457,396 | 224,117,717 | 3.59% |
| gemm_1024 / T3 | 253,874,273 | 262,262,507 | -3.30% |
| attention_s1024_d64 / T2 | 710,554,747 | 416,964,137 | 41.32% |
| attention_s1024_d64 / T3 | 854,481,247 | 517,407,598 | 39.45% |
| attention_s1024_d128 / T2 | 1,040,594,288 | 692,296,489 | 33.47% |
| attention_s1024_d128 / T3 | 1,829,749,183 | 726,237,901 | 60.31% |

注意 GEMM1024 T3 最终比 R5 **增加约 3.30% cycles**。虽然 R10 非目标小探针满足回退门槛，跨版本的大尺寸 T3 并未持续变快；这一退步应保留在结论中。T2 则从 R5 到最终进一步改善。

![最终 GEMM cycles](figures/final_gemm_cycles.png)

![最终 attention cycles](figures/final_attention_cycles.png)

![每轮目标点改善](figures/final_rounds.png)

完整图集位于 `reports/figures/final_*.png`，并提供 PDF/SVG。旧 `fig1_*` 至 `fig8_*` 反映 P6 历史结果，不能替代最终数据。

## 9. 未解决问题与结论边界

1. **T3 尚未超过 T2。** 已生成真实预取，但预取开销、同步、local memory 及 tile 差异可能抵消收益。下一步先在相同 tile/工作量下做消融，并补足可验证的 overlap/动态 stall 信息。没有测到 occupancy 或重叠率，不能把推测当成硬件结论。
2. **小 GEMM 仍有固定成本。** GEMM64 T2 比 Native 多约 3.2% cycles；大尺寸获益不能掩盖小尺寸劣势。
3. **基线仍有缺口。** 7 个 Naive/T0 和 2 个 Native attention 的一小时超时仍未解决，尤其没有 Native S1024 attention 的有限 cycles；不能给这些项计算精确加速比。
4. **通用性有限。** 只验证 RV32、warp4、16 KiB local memory、当前 WGMMA/DXA ABI；driver 读取 core0 counters。多核心、其他 warp 宽度和配置需要额外实现及测试。
5. **没有 RTL/FPGA 性能证据。** 固定 Verilator 生成的 FPU DPI bounds 错误使 RTL build 未进入内核运行；没有关闭 bounds check，也没有把 SimX 数值/时序通过写成 RTL 通过。
6. **计数器信息有限。** LSU traces、TCU uops、DXA event counts 不等于 DRAM 字节、动态 spill、利用率或 stall breakdown；未测 utilization 保持 null。
7. **attention 比较包含算法差异。** 当前 Native 未融合，舍入位置不同。今后要评估编译质量，还需同精度、同融合策略、同工作量的强手写基线。

R11 的相同 tile T3 研究仅记录在 `doc/R11_proposed_goal.md`，没有完成的新性能结果。当前结论是：在固定 Vortex 模型上，本后端能从 Triton 的受支持子集产生实际执行的内核；通过减少普通加载、布局与状态处理开销显著改善性能，串行 DXA 的 T2 是当前最优方案。双缓冲的正确实现已经完成，但流水收益仍需进一步实测证明。

## 10. 文档、数据与复现索引

| 内容 | 仓库根目录相对路径 |
| --- | --- |
| 原始 proposal / 原封不动的计划 | `doc/Triton_Compiler_for_Vortex_Proposal.pdf`；`doc/Triton Compiler for Vortex Implementation Plan.md` |
| 原始文档 SHA-256 | `doc/source_manifest.json` |
| 阶段 / 两组优化目标 | `doc/goals.md`；`doc/optimization_goals.md`；`doc/optimization_goals_R6_R10.md` |
| 实现的持续记录 | `docs/implementation_log.md` |
| 编译器源代码及 runtime helper | `backend/vortex/` |
| Triton 内核 / runner / CPU 参考 / Native | `kernels/`；`benchmarks/`；`baselines/` |
| 回归检查 | `tests/compiler/`；`scripts/optimization_checks.py` |
| 环境与硬件 | `environment.lock`；`experiments/configs/vortex.json`；`reports/compiler_scope.md` |
| R1–R5 报告及接受证据 | `reports/optimization/R1.md` 至 `R5.md`；`reports/optimization/verification.json` |
| R6–R10 每轮报告 | `reports/optimization_next/R6/findings.md` 至 `R10/findings.md` |
| R6–R10 每轮验收 / 配对 / 机器证据 | 各 `reports/optimization_next/R6/` 至 `R10/` 下的 `acceptance.json`、`machine_evidence.json`；R6–R9 的 `results.json` 和 R10 的 `probe_results.json` |
| CPU scaling / 补测 | `reports/baseline20/`；`reports/baseline60/` |
| 最终 45 项精确策略 | `experiments/configs/R10_final.json` |
| 最终提交、重试及输入哈希 | `experiments/configs/R10_final_submission.json` |
| 最终 75 项数据表 | `experiments/summaries/R6_R10_final.csv`；`experiments/summaries/R6_R10_final.json` |
| 不可变原始测量快照 | `experiments/snapshots/R6_R10_delivery_results.jsonl` |
| 被接受和拒绝的源码快照 | `experiments/snapshots/R6_v*` 至 `R10_v*` |
| 最终源码归档 | `experiments/snapshots/R6_R10_delivery_source.tar.gz` |
| 最终证据哈希 / 独立审计 | `reports/optimization_next/final_manifest.json`；`reports/optimization_next/delivery_verification.json` |
| 最终英文报告 / 历史 P6 报告 | `reports/final_report.md`；`reports/P6_report_snapshot.md` |
| 最终复现步骤 | `reports/optimization_next/reproduction.md` |
| 打包范围、依赖与可移植限制 | `docs/repository_delivery.md` |

复现时先读 `README.md` 和 `environment.lock`。外部源码可通过 `scripts/bootstrap_sources.py` 拉取固定 commit；工具链、Slurm 分区、账号和节点 scratch 路径需要按运行环境准备。当前 Slurm 脚本保留原实验的集群路径，不是任意机器开箱即用的安装器。

在已经准备的集群节点中，单独重跑最终第 42 项（T1 S1024D128）可提交：

```bash
sbatch --qos=normal --nodelist=c04 --array=42 --time=01:05:00 \
  scripts/optimization_round.slurm \
  --manifest "$PWD/experiments/configs/R10_final.json" --timeout 3600
```

这会产生新的运行记录，不自动替换冻结的最终结果。具体环境准备、隔离 device 生命周期、回归启动和图表再生成请以 `reports/optimization_next/reproduction.md` 为准。报告、提交和打包不重新触发仿真。
