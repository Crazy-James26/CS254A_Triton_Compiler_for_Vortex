#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
#include <math.h>
#include <vx_tensor.h>
#include <vx_dxa.h>
#include <vx_barrier.h>
struct KernelArgs {
  uint64_t a0;
  uint64_t a1;
  uint64_t a2;
  int32_t a3;
  int32_t a4;
  int32_t a5;
};
static_assert(sizeof(KernelArgs)==40, "kernel argument ABI size");
static_assert(offsetof(KernelArgs,a0)==0, "argument offset");
static_assert(offsetof(KernelArgs,a1)==8, "argument offset");
static_assert(offsetof(KernelArgs,a2)==16, "argument offset");
static_assert(offsetof(KernelArgs,a3)==24, "argument offset");
static_assert(offsetof(KernelArgs,a4)==28, "argument offset");
static_assert(offsetof(KernelArgs,a5)==32, "argument offset");
__kernel void gemm(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_13_carry0 = reinterpret_cast<float*>(smem+0);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_13_carry0[((((i)/8%16))*8+(((i)/1%8))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  for (int32_t v_13_index=static_cast<int32_t>(0); v_13_index<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>(arg->a5)) + uint32_t(static_cast<int32_t>(31)))) / static_cast<int32_t>(32))); v_13_index+=1) {
  auto v_49 = reinterpret_cast<_Float16*>(smem+512);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(0,ready.id(),&v_49[((0)*32+(0)*1)],(32*uint32_t(v_13_index)),(16*uint32_t(blockIdx.x)));
  }
  ready.arrive_and_wait();
  }
  auto v_66 = reinterpret_cast<_Float16*>(smem+1536);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(1,ready.id(),&v_66[((0)*8+(0)*1)],(8*uint32_t(blockIdx.y)),(32*uint32_t(v_13_index)));
  }
  ready.arrive_and_wait();
  }
  auto v_67 = reinterpret_cast<float*>(smem+2048);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;
  const uint32_t warp=tid/4;
  const uint32_t lane=vx_thread_id();
  auto bp = reinterpret_cast<uint16_t*>(&v_66[((0)*8+(0)*1)]);
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<8; ni+=8) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<8; ++r) {
    accumulator.data[r] = v_13_carry0[(((mi+warp*4+lane/2+(r%2)*2))*8+((ni+lane%2+(r/2)*2))*1)];
  }
  for (uint32_t ki=0; ki<32; ki+=8) {
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_49[(((mi+warp*4))*32+(ki)*1)], 32);
  auto descriptor = vortex::tensor::vx_make_smem_desc(bp+ki*8,0);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_67[(((mi+warp*4))*8+(ni)*1)],accumulator,8);
  }}
  }
  __syncthreads();
  auto v_13_yield0 = reinterpret_cast<float*>(smem+2560);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_13_yield0[((((i)/8%16))*8+(((i)/1%8))*1)] = v_67[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  __syncthreads();
  for (uint32_t i=tid; i<128; i+=nt) {
    v_13_carry0[((((i)/8%16))*8+(((i)/1%8))*1)] = v_13_yield0[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  __syncthreads();
  }
  for (uint32_t i=tid; i<128; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a4)))))))) *(((reinterpret_cast<float*>(uintptr_t(arg->a2))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))) * uint32_t(static_cast<int32_t>(static_cast<int32_t>(arg->a4))))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))))) = v_13_carry0[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  return;
}
