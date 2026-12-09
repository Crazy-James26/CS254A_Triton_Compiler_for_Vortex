// Variants of the hand-written WGMMA+DXA GEMM for the scaling study
// (scripts/scaling_causes/run.sh). Same options as scripts/gemm_causes/kernel.cpp,
// plus two more:
//   SYNC_ONLY : 1 = the four CTAs of a cluster still meet at the group barrier in
//               every K step, but each CTA fetches its own B tile. This separates
//               the cost of the rendezvous from the multicast transfer itself.
//   PROFILE   : 1 = the first warp of each CTA reads the device cycle counter at the
//               phase boundaries; thread 0 of each CTA writes the totals behind C.
//               Words per CTA: start-up, fetch wait, tensor steps, end-of-step
//               barriers, C store, first cycle, last cycle, K steps.
#include "common.h"
#include <vx_spawn2.h>
#include <vx_tensor.h>
#include <vx_intrinsics.h>
#include <vx_dxa.h>
#include <vx_barrier.h>
#include <VX_types.h>

#ifndef TILE_KD
#define TILE_KD 64
#endif
#ifndef A_REG
#define A_REG 0
#endif
#ifndef NO_MCAST
#define NO_MCAST 0
#endif
#ifndef SYNC_ONLY
#define SYNC_ONLY 0
#endif
#ifndef PROFILE
#define PROFILE 0
#endif

#if PROFILE
#define PROF_WORDS 8
#define PROF_DECL const bool __UNIFORM__ prof_on = (get_sub_group_id() == 0); uint32_t prof[5] = {0, 0, 0, 0, 0}; \
                  uint32_t prof_last = prof_on ? csr_read(VX_CSR_MCYCLE) : 0; const uint32_t prof_first = prof_last; \
                  uint32_t prof_steps = 0;
#define PROF(i) if (prof_on) { const uint32_t now = csr_read(VX_CSR_MCYCLE); prof[i] += now - prof_last; prof_last = now; }
#else
#define PROF_DECL
#define PROF(i)
#endif

namespace vt = vortex::tensor;
using ctx = vt::wgmma_context<VX_CFG_NUM_THREADS, vt::ITYPE, vt::OTYPE, false, WGMMA_NRC>;
static_assert(TILE_KD % ctx::tileK == 0, "tile depth must be a whole number of WGMMA steps");

constexpr uint32_t kDescA = 0;
constexpr uint32_t kDescB = 1;

__kernel void kernel_main(kernel_arg_t* __UNIFORM__ arg) {
  PROF_DECL
  auto pC = reinterpret_cast<ctx::output_t *>(arg->C_addr);

  const uint32_t N = arg->N;
  const uint32_t K = arg->K;
  [[maybe_unused]] const uint32_t mc_group_size = arg->mc_group_size;

  const uint32_t tid          = threadIdx.x;
  const uint32_t num_threads  = blockDim.x;
  const uint32_t warp_rank    = tid / VX_CFG_NUM_THREADS;
  const uint32_t num_warps    = num_threads / VX_CFG_NUM_THREADS;

  const uint32_t cta_M    = num_warps * ctx::xtileM;
  const uint32_t tile_row = blockIdx.y * cta_M;
  const uint32_t tile_col = blockIdx.x * ctx::xtileN;

  auto smem   = reinterpret_cast<ctx::input_t *>(__local_mem());
  auto A_smem = smem;
  auto B_smem = smem + cta_M * TILE_KD;

  ctx::fragment_acc fragC;
  ctx::fill_fragment(fragC, 0);

  vortex::barrier       local_A(0);
  vortex::barrier       local_B(1);
#if !NO_MCAST
  vortex::group_barrier group_B(2, mc_group_size);
#endif
  const bool is_loader_warp = (get_sub_group_id() == 0);
  PROF(0)

  for (uint32_t k = 0; k < K; k += TILE_KD) {
    if (is_loader_warp) {
      local_A.expect_tx(1);
#if NO_MCAST
      local_B.expect_tx(1);
      vx_dxa_issue_2d_wg(kDescA, local_A.id(), A_smem, k, tile_row);
      vx_dxa_issue_2d_wg(kDescB, local_B.id(), B_smem, tile_col, k);
#elif SYNC_ONLY
      local_B.expect_tx(1);
      vx_dxa_issue_2d_wg(kDescA, local_A.id(), A_smem, k, tile_row);
      group_B.arrive_and_wait();
      vx_dxa_issue_2d_wg(kDescB, local_B.id(), B_smem, tile_col, k);
#else
      vortex::dxa_multicast_2d mc_B(kDescB, mc_group_size, local_B, group_B);
      vx_dxa_issue_2d_wg(kDescA, local_A.id(), A_smem, k, tile_row);
      mc_B.sync_and_issue(B_smem, /*coord0=*/tile_col, /*coord1=*/k);
#endif
    }

    local_A.arrive_and_wait();
    local_B.arrive_and_wait();
    PROF(1)

    auto A_warp = A_smem + warp_rank * ctx::xtileM * TILE_KD;
    for (uint32_t ki = 0; ki < TILE_KD; ki += ctx::tileK) {
#if A_REG
      auto desc_b = vt::vx_make_smem_desc(B_smem + ki * ctx::xtileN, 0);
      ctx::fragment_a fragA;
      ctx::load_matrix_sync(fragA, A_warp + ki, TILE_KD);
      ctx::wgmma_sync(fragC, fragA, desc_b, fragC);
#else
      auto desc_a = vt::vx_make_smem_desc(A_warp + ki, TILE_KD * sizeof(ctx::input_t));
      auto desc_b = vt::vx_make_smem_desc(B_smem + ki * ctx::xtileN, 0);
      ctx::wgmma_sync(fragC, desc_a, desc_b, fragC);
#endif
    }
    PROF(2)

    local_A.arrive_and_wait();
    local_B.arrive_and_wait();
    PROF(3)
#if PROFILE
    ++prof_steps;
#endif
  }

  auto pTileC = pC + (tile_row + warp_rank * ctx::xtileM) * N + tile_col;
  ctx::store_matrix_sync(pTileC, fragC, N);
  PROF(4)
#if PROFILE
  if (tid == 0) {
    auto out = reinterpret_cast<uint32_t*>(pC) + arg->M * N
             + (blockIdx.y * (N / ctx::xtileN) + blockIdx.x) * PROF_WORDS;
    for (uint32_t i = 0; i < 5; ++i) out[i] = prof[i];
    out[5] = prof_first; out[6] = prof_last; out[7] = prof_steps;
  }
#endif
}
