#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
#include <math.h>
#include <vx_tensor.h>
#include <vx_dxa.h>
#include <vx_barrier.h>
#include "fp32_math.h"
static inline float float_bits(uint32_t x) { union { uint32_t u; float f; } v; v.u=x; return v.f; }
struct KernelArgs {
  uint64_t a0;
  uint64_t a1;
  uint64_t a2;
  uint64_t a3;
};
static_assert(sizeof(KernelArgs)==32, "kernel argument ABI size");
static_assert(offsetof(KernelArgs,a0)==0, "argument offset");
static_assert(offsetof(KernelArgs,a1)==8, "argument offset");
static_assert(offsetof(KernelArgs,a2)==16, "argument offset");
static_assert(offsetof(KernelArgs,a3)==24, "argument offset");
__kernel void attention_transposed(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_28 = reinterpret_cast<_Float16*>(smem+0);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(0,ready.id(),&v_28[((0)*128+(0)*1)],0,(16*uint32_t(blockIdx.x)+1024*uint32_t(blockIdx.y)));
  }
  ready.arrive_and_wait();
  }
  auto v_32_3_carry0 = reinterpret_cast<float*>(smem+4096);
  for (uint32_t i=tid; i<1024; i+=nt) {
    v_32_3_carry0[((((i)/64%16))*64+(((i)/1%64))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  auto v_32_3_carry1 = reinterpret_cast<float*>(smem+8192);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_32_3_carry1[((((i)/1%16))*1)] = float_bits(0xFF800000u);
  }
  __syncthreads();
  auto v_32_3_carry2 = reinterpret_cast<float*>(smem+8256);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_32_3_carry2[((((i)/1%16))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  vortex::barrier ready_v_32_3_index(1);
  if (static_cast<int32_t>(0)<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) < static_cast<int32_t>(1024) ? static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) : static_cast<int32_t>(1024)))) {
  if (get_sub_group_id()==0) {
    ready_v_32_3_index.expect_tx(2);
    vx_dxa_issue_2d_wg(1,ready_v_32_3_index.id(),reinterpret_cast<_Float16*>(smem+8320)+(0)*1024,0,(1*uint32_t((static_cast<int32_t>(0)))+1024*uint32_t(blockIdx.y)));
    vx_dxa_issue_2d_wg(2,ready_v_32_3_index.id(),reinterpret_cast<_Float16*>(smem+13632)+(0)*512,(64*uint32_t(blockIdx.z)),(1*uint32_t((static_cast<int32_t>(0)))+1024*uint32_t(blockIdx.y)));
  }
  }
  for (int32_t v_32_3_index=static_cast<int32_t>(0); v_32_3_index<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) < static_cast<int32_t>(1024) ? static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) : static_cast<int32_t>(1024))); v_32_3_index+=8) {
  ready_v_32_3_index.arrive_and_wait();
  if (int64_t(v_32_3_index)+8<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) < static_cast<int32_t>(1024) ? static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) : static_cast<int32_t>(1024)))) {
  if (get_sub_group_id()==0) {
    ready_v_32_3_index.expect_tx(2);
    vx_dxa_issue_2d_wg(1,ready_v_32_3_index.id(),reinterpret_cast<_Float16*>(smem+8320)+((((v_32_3_index-static_cast<int32_t>(0))/8+1)&1))*1024,0,(1*uint32_t((v_32_3_index+8))+1024*uint32_t(blockIdx.y)));
    vx_dxa_issue_2d_wg(2,ready_v_32_3_index.id(),reinterpret_cast<_Float16*>(smem+13632)+((((v_32_3_index-static_cast<int32_t>(0))/8+1)&1))*512,(64*uint32_t(blockIdx.z)),(1*uint32_t((v_32_3_index+8))+1024*uint32_t(blockIdx.y)));
  }
  }
  auto v_64 = reinterpret_cast<_Float16*>(smem+8320);
  auto v_66 = reinterpret_cast<float*>(smem+12416);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;
  const uint32_t warp=tid/4;
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<8; ni+=8) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<8; ++r) {
    accumulator.data[r] = 0.000000e+00f;
  }
  for (uint32_t ki=0; ki<128; ki+=8) {
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_28[(((mi+warp*4))*128+(ki)*1)], 128);
  auto descriptor = vortex::tensor::vx_make_smem_desc(&v_64[(((v_32_3_index-static_cast<int32_t>(0))/8)&1)*1024+((ni)*128+(ki)*1)],256);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_66[(((mi+warp*4))*8+(ni)*1)],accumulator,8);
  }}
  }
  __syncthreads();
  auto v_77 = reinterpret_cast<float*>(smem+12928);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = (static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_32_3_index)) + uint32_t(static_cast<int32_t>((0+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_32_3_index)) + uint32_t(static_cast<int32_t>((0+0)))))) < static_cast<int32_t>(1024)))))) ? (v_66[((((i)/1%16))*8+(0)*1)] * 0.0883883461f) : float_bits(0xFF800000u));
    for (uint32_t j=1; j<8; ++j) {
      reduced = fmaxf(reduced,(static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_32_3_index)) + uint32_t(static_cast<int32_t>((j+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_32_3_index)) + uint32_t(static_cast<int32_t>((j+0)))))) < static_cast<int32_t>(1024)))))) ? (v_66[((((i)/1%16))*8+(j)*1)] * 0.0883883461f) : float_bits(0xFF800000u)));
    }
    v_77[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_80 = reinterpret_cast<float*>(smem+12992);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_80[((((i)/1%16))*1)] = vortex_exp((v_32_3_carry1[((((i)/1%16))*1)] - fmaxf(v_32_3_carry1[((((i)/1%16))*1)],v_77[((((i)/1%16))*1)])));
  }
  __syncthreads();
  auto v_84 = reinterpret_cast<float*>(smem+13056);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_84[((((i)/8%16))*8+(((i)/1%8))*1)] = vortex_exp(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_32_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_32_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(1024)))))) ? (v_66[((((i)/8%16))*8+(((i)/1%8))*1)] * 0.0883883461f) : float_bits(0xFF800000u)) - fmaxf(v_32_3_carry1[((((i)/8%16))*1)],v_77[((((i)/8%16))*1)])));
  }
  __syncthreads();
  auto v_86 = reinterpret_cast<float*>(smem+13568);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = v_84[((((i)/1%16))*8+(0)*1)];
    for (uint32_t j=1; j<8; ++j) {
      reduced = reduced+v_84[((((i)/1%16))*8+(j)*1)];
    }
    v_86[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_98 = reinterpret_cast<_Float16*>(smem+13632);
  auto v_103_a = reinterpret_cast<_Float16*>(smem+15680);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_103_a[((((i)/8%16))*8+(((i)/1%8))*1)] = static_cast<_Float16>(v_84[((((i)/8%16))*8+(((i)/1%8))*1)]);
  }
  __syncthreads();
  auto v_103 = reinterpret_cast<float*>(smem+4096);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 16>;
  const uint32_t warp=tid/4;
  const uint32_t lane=vx_thread_id();
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<64; ni+=16) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<16; ++r) {
    accumulator.data[r] = (v_32_3_carry0[(((mi+warp*4+lane/2+(r%2)*2))*64+((ni+lane%2+(r/2)*2))*1)] * v_80[(((mi+warp*4+lane/2+(r%2)*2))*1)]);
  }
  for (uint32_t ki=0; ki<8; ki+=8) {
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_103_a[(((mi+warp*4))*8+(ki)*1)], 8);
  auto descriptor = vortex::tensor::vx_make_smem_desc(&v_98[(((v_32_3_index-static_cast<int32_t>(0))/8)&1)*512+((ni)*8+(ki)*1)],16);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_103[(((mi+warp*4))*64+(ni)*1)],accumulator,64);
  }}
  }
  __syncthreads();
  auto v_32_3_yield1 = reinterpret_cast<float*>(smem+15936);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_32_3_yield1[((((i)/1%16))*1)] = fmaxf(v_32_3_carry1[((((i)/1%16))*1)],v_77[((((i)/1%16))*1)]);
  }
  __syncthreads();
  auto v_32_3_yield2 = reinterpret_cast<float*>(smem+16000);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_32_3_yield2[((((i)/1%16))*1)] = ((v_80[((((i)/1%16))*1)] * v_32_3_carry2[((((i)/1%16))*1)]) + v_86[((((i)/1%16))*1)]);
  }
  __syncthreads();
  for (uint32_t i=tid; i<16; i+=nt) {
    v_32_3_carry1[((((i)/1%16))*1)] = v_32_3_yield1[((((i)/1%16))*1)];
  }
  __syncthreads();
  for (uint32_t i=tid; i<16; i+=nt) {
    v_32_3_carry2[((((i)/1%16))*1)] = v_32_3_yield2[((((i)/1%16))*1)];
  }
  __syncthreads();
  }
  for (uint32_t i=tid; i<1024; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/64%16)+0)))))) < static_cast<int32_t>(1024)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(64)))))) + uint32_t(static_cast<int32_t>((((i)/1%64)+0)))))) < static_cast<int32_t>(128))))))) *(((reinterpret_cast<float*>(uintptr_t(arg->a3))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(1024)))))) + uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/64%16)+0)))))))))) * uint32_t(static_cast<int32_t>(128)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(64)))))) + uint32_t(static_cast<int32_t>((((i)/1%64)+0))))))))) = (v_32_3_carry0[((((i)/64%16))*64+(((i)/1%64))*1)] / v_32_3_carry2[((((i)/64%16))*1)]);
  }
  return;
}
