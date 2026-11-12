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
__kernel void observed_carry(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_12_carry0 = reinterpret_cast<float*>(smem+0);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_12_carry0[((((i)/8%16))*8+(((i)/1%8))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  for (int32_t v_12_index=static_cast<int32_t>(0); v_12_index<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>(arg->a5)) + uint32_t(static_cast<int32_t>(15)))) / static_cast<int32_t>(16))); v_12_index+=1) {
  auto v_48 = reinterpret_cast<_Float16*>(smem+512);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(0,ready.id(),&v_48[((0)*16+(0)*1)],(16*uint32_t(v_12_index)),(16*uint32_t(blockIdx.x)));
  }
  ready.arrive_and_wait();
  }
  auto v_64 = reinterpret_cast<_Float16*>(smem+1024);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(1,ready.id(),&v_64[((0)*8+(0)*1)],(8*uint32_t(blockIdx.y)),(16*uint32_t(v_12_index)));
  }
  ready.arrive_and_wait();
  }
  auto v_65 = reinterpret_cast<float*>(smem+1280);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;
  const uint32_t warp=tid/4;
  const uint32_t lane=vx_thread_id();
  auto bp = reinterpret_cast<uint16_t*>(&v_64[((0)*8+(0)*1)]);
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<8; ni+=8) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<8; ++r) {
    accumulator.data[r] = v_12_carry0[(((mi+warp*4+lane/2+(r%2)*2))*8+((ni+lane%2+(r/2)*2))*1)];
  }
  for (uint32_t ki=0; ki<16; ki+=8) {
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_48[(((mi+warp*4))*16+(ki)*1)], 16);
  auto descriptor = vortex::tensor::vx_make_smem_desc(bp+ki*8,0);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_65[(((mi+warp*4))*8+(ni)*1)],accumulator,8);
  }}
  }
  __syncthreads();
  for (uint32_t i=tid; i<128; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a4)))))))) *((((reinterpret_cast<float*>(uintptr_t(arg->a2))+static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(v_12_index) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(arg->a3))))) * uint32_t(static_cast<int32_t>(arg->a4)))))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))) * uint32_t(static_cast<int32_t>(static_cast<int32_t>(arg->a4))))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))))) = v_12_carry0[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  auto v_12_yield0 = reinterpret_cast<float*>(smem+512);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_12_yield0[((((i)/8%16))*8+(((i)/1%8))*1)] = v_65[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  __syncthreads();
  for (uint32_t i=tid; i<128; i+=nt) {
    v_12_carry0[((((i)/8%16))*8+(((i)/1%8))*1)] = v_12_yield0[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  __syncthreads();
  }
  for (uint32_t i=tid; i<128; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a4)))))))) *(((reinterpret_cast<float*>(uintptr_t(arg->a2))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))) * uint32_t(static_cast<int32_t>(static_cast<int32_t>(arg->a4))))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))))) = v_12_carry0[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  return;
}
