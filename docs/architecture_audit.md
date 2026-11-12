# P0 interface audit

Pinned sources are listed in environment.lock. Findings below are source audits;
native execution evidence is tracked separately in the P0 phase report.

| Interface | Finding | Pinned source |
| --- | --- | --- |
| Target ISA/ABI | RV32, ilp32f, rv32imaf with configured optional extensions; Vortex-specific +xvortex and +zicond; static bare-metal link, startup 0x80000000. | tests/regression/common.mk |
| Kernel entry | `__kernel` adds `annotate("vortex.kernel")`, used, retain; Clang emits `__vx_kentry_*` aliases. Conventional kernel_main is public `main` in vxbin symbols. A plain RISC-V C function is insufficient. | sw/kernel/include/vx_spawn2.h; sw/kernel/scripts/vxbin.py |
| Module format | Kernel ELF plus vxbin conversion; vxbin symbol footer contains named entry addresses. Use upstream converter, linker and startup code. | sw/kernel/scripts/vxbin.py; kernel_startup.sh; link32.ld |
| Argument ABI | Host passes an explicitly packed blob in launch args_host/args_size. Buffer addresses are uint64_t in blob even for RV32. Device-side C layout/alignment must match host layout. Runtime owns device staging. | sw/runtime/include/vortex2.h; tests/regression/sgemm/common.h |
| Launch | device → queue → module → named kernel; enqueue writes/launch/read with events, then wait. Launch specifies ndim, grid_dim[3], block_dim[3], lmem_size, cluster_dim[3]. | vortex2.h; sgemm/main.cpp |
| Triton mapping candidate | One Triton program per CTA; program_id(x/y/z) reads blockIdx axis. Arange elements are striped over block threads. GridDim and block geometry are explicit launch inputs. This is a proposed P2 mapping, not implemented behavior. | vx_spawn2.h CSR wrappers |
| Warpgroup | CTA warp count equals issue width; native dense multicast test uses 4 warps/CTA and 16 resident warps/core. A warp is 4 threads in the pinned default configuration, not CUDA's 32. | VX_config.toml; native main.cpp |
| Tensor arithmetic | Native multicast default is FP16 storage (uint16_t), FP32 output/accumulator. Format IDs: fp16=2, bf16=3, fp32=0. Dense WGMMA uses 8/16/32 accumulator registers; A fixed registers f24–f27 or shared memory; B shared memory. | tensor_cfg.h; vx_tensor.h; native common.h |
| Tile geometry | For NT=4, NRC=8, FP16: tcM=2, tcN=2, xtileM=4, xtileN=8, tileK=8. Four warp CTAs cover 16×8 output, staging 384 bytes for A/B. Confirm emitted/test-reported dimensions before evaluation. | vx_tensor.h wgmma_context; tensor_cfg.h wgmma_config_t |
| Dense B layout | b_blockmajor_idx splits K into packed FEDP blocks and N into tcN groups; within a block, N outer/K inner. Host DXA descriptor sets Layout::BlockMajor and tcN/blk_k. | vx_tensor.h; dxa.h; native main.cpp |
| DXA host responsibility | Program descriptor slots, base physical address, bounds, row stride, tile dimensions, element bytes, destination layout/geometry and multicast stride. DXA bypasses per-core MMU, so backing buffers require VX_MEM_PHYS. | sw/runtime/include/dxa.h; native main.cpp |
| DXA device responsibility | Pre-register expected transaction completions; issue global→local copy with coordinates, descriptor/barrier IDs, destination and optional multicast mask. No global-store replacement. | vx_dxa.h; native kernel.cpp |
| Synchronization | Barrier ID embeds CTA; arrive returns current phase bit and wait blocks while that phase remains. expect_tx must precede async issue. Multicast receiver rendezvous precedes issuer. Post-compute barriers protect staging reuse. | vx_barrier.h; native kernel.cpp |
| Timed simulation | Default SimX is timed. SIMX_FUNCTIONAL disables timing and its cycles cannot support performance claims. Preserve configurations separately per build variant. | docs/install_vortex.md; docs/simulation.md |
| Counters | Perf selector 11: TCU tile-buffer stalls/hits/LMEM reads; 16: DXA transfers, GMEM reads/dedup, LMEM writes, latency/noslot stalls. These are not automatically percentages of engine utilization. Missing utilization remains null until a validated numerator/denominator exists. | sw/runtime/common/perf.cpp; ci/blackbox.sh; VX_types.toml |
| Triton plugin | At this pin, python/setup.py reads TRITON_PLUGIN_DIRS and backend/name.conf; runtime discovers compiler.py and driver.py subclasses under triton.backends. examples/plugins/README.md from the plan does not exist at this pin. | python/setup.py; python/triton/backends/{__init__,compiler,driver}.py |

Remaining evidence: ordinary and tensor/DXA runs, repeatability, actual ELF header
and alias inspection, resolved hardware configuration, and frontend probe.
