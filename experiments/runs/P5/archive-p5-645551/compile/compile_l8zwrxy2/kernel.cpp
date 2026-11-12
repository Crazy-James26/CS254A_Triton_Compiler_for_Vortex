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
__kernel void attention(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_27 = reinterpret_cast<_Float16*>(smem+0);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(0,ready.id(),&v_27[((0)*128+(0)*1)],0,(16*uint32_t(blockIdx.x)+1024*uint32_t(blockIdx.y)));
  }
  ready.arrive_and_wait();
  }
  auto v_31_3_carry0 = reinterpret_cast<float*>(smem+4096);
  for (uint32_t i=tid; i<2048; i+=nt) {
    v_31_3_carry0[((((i)/128%16))*128+(((i)/1%128))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  auto v_31_3_carry1 = reinterpret_cast<float*>(smem+12288);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_carry1[((((i)/1%16))*1)] = float_bits(0xFF800000u);
  }
  __syncthreads();
  auto v_31_3_carry2 = reinterpret_cast<float*>(smem+12352);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_carry2[((((i)/1%16))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  for (int32_t v_31_3_index=static_cast<int32_t>(0); v_31_3_index<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) < static_cast<int32_t>(1024) ? static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) : static_cast<int32_t>(1024))); v_31_3_index+=8) {
  auto v_65 = reinterpret_cast<_Float16*>(smem+12416);
  for (uint32_t i=tid; i<1024; i+=nt) {
    v_65[((((i)/8%128))*8+(((i)/1%8))*1)] = (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(1024)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((((i)/8%128)+0))) < static_cast<int32_t>(128)))))) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a1))+static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(1024)))))) + uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))))))) * uint32_t(static_cast<int32_t>(128)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((((i)/8%128)+0)))))) : 0.000000e+00);
  }
  __syncthreads();
  auto v_66 = reinterpret_cast<float*>(smem+14464);
  auto v_66_bstage = reinterpret_cast<_Float16*>(smem+14976);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;
  const uint32_t warp=tid/4;
  auto bp = reinterpret_cast<uint16_t*>(&v_66_bstage[((0)*8+(0)*1)]);
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<8; ni+=8) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<8; ++r) {
    accumulator.data[r] = 0.000000e+00f;
  }
  for (uint32_t ki=0; ki<128; ki+=8) {
  for (uint32_t j=tid; j<64; j+=nt) {
    bp[Tcu::b_blockmajor_idx(j/8,j%8)] = *reinterpret_cast<const uint16_t*>(&v_65[(((ki+j/8))*8+((ni+j%8))*1)]);
  }
  __syncthreads();
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_27[(((mi+warp*4))*128+(ki)*1)], 128);
  auto descriptor = vortex::tensor::vx_make_smem_desc(bp,0);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_66[(((mi+warp*4))*8+(ni)*1)],accumulator,8);
  }}
  }
  __syncthreads();
  auto v_75 = reinterpret_cast<float*>(smem+15104);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = (static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0)))))) < static_cast<int32_t>(1024)))))) ? (v_66[((((i)/1%16))*8+(0)*1)] * 0.0883883461f) : float_bits(0xFF800000u));
    for (uint32_t j=1; j<8; ++j) {
      reduced = fmaxf(reduced,(static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0)))))) < static_cast<int32_t>(1024)))))) ? (v_66[((((i)/1%16))*8+(j)*1)] * 0.0883883461f) : float_bits(0xFF800000u)));
    }
    v_75[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_78 = reinterpret_cast<float*>(smem+15168);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_78[((((i)/1%16))*1)] = vortex_exp((v_31_3_carry1[((((i)/1%16))*1)] - fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_75[((((i)/1%16))*1)])));
  }
  __syncthreads();
  auto v_82 = reinterpret_cast<float*>(smem+15232);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_82[((((i)/8%16))*8+(((i)/1%8))*1)] = vortex_exp(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(1024)))))) ? (v_66[((((i)/8%16))*8+(((i)/1%8))*1)] * 0.0883883461f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[((((i)/8%16))*1)],v_75[((((i)/8%16))*1)])));
  }
  __syncthreads();
  auto v_84 = reinterpret_cast<float*>(smem+15744);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = v_82[((((i)/1%16))*8+(0)*1)];
    for (uint32_t j=1; j<8; ++j) {
      reduced = reduced+v_82[((((i)/1%16))*8+(j)*1)];
    }
    v_84[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_101 = reinterpret_cast<_Float16*>(smem+12416);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(1,ready.id(),&v_101[((0)*128+(0)*1)],(128*uint32_t(blockIdx.z)),(1*uint32_t(v_31_3_index)+1024*uint32_t(blockIdx.y)));
  }
  ready.arrive_and_wait();
  }
  auto v_106_a = reinterpret_cast<_Float16*>(smem+15808);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_106_a[((((i)/8%16))*8+(((i)/1%8))*1)] = static_cast<_Float16>(v_82[((((i)/8%16))*8+(((i)/1%8))*1)]);
  }
  __syncthreads();
  auto v_106 = reinterpret_cast<float*>(smem+4096);
  auto v_106_bstage = reinterpret_cast<_Float16*>(smem+14976);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;
  const uint32_t warp=tid/4;
  const uint32_t lane=vx_thread_id();
  auto bp = reinterpret_cast<uint16_t*>(&v_106_bstage[((0)*8+(0)*1)]);
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<128; ni+=8) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<8; ++r) {
    accumulator.data[r] = (v_31_3_carry0[(((mi+warp*4+lane/2+(r%2)*2))*128+((ni+lane%2+(r/2)*2))*1)] * v_78[(((mi+warp*4+lane/2+(r%2)*2))*1)]);
  }
  for (uint32_t ki=0; ki<8; ki+=8) {
  for (uint32_t j=tid; j<64; j+=nt) {
    bp[Tcu::b_blockmajor_idx(j/8,j%8)] = *reinterpret_cast<const uint16_t*>(&v_101[(((ki+j/8))*128+((ni+j%8))*1)]);
  }
  __syncthreads();
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_106_a[(((mi+warp*4))*8+(ki)*1)], 8);
  auto descriptor = vortex::tensor::vx_make_smem_desc(bp,0);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_106[(((mi+warp*4))*128+(ni)*1)],accumulator,128);
  }}
  }
  __syncthreads();
  auto v_31_3_yield1 = reinterpret_cast<float*>(smem+16064);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_yield1[((((i)/1%16))*1)] = fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_75[((((i)/1%16))*1)]);
  }
  __syncthreads();
  auto v_31_3_yield2 = reinterpret_cast<float*>(smem+16128);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_yield2[((((i)/1%16))*1)] = ((v_78[((((i)/1%16))*1)] * v_31_3_carry2[((((i)/1%16))*1)]) + v_84[((((i)/1%16))*1)]);
  }
  __syncthreads();
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_carry1[((((i)/1%16))*1)] = v_31_3_yield1[((((i)/1%16))*1)];
  }
  __syncthreads();
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_carry2[((((i)/1%16))*1)] = v_31_3_yield2[((((i)/1%16))*1)];
  }
  __syncthreads();
  }
  for (uint32_t i=tid; i<2048; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/128%16)+0)))))) < static_cast<int32_t>(1024)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(128)))))) + uint32_t(static_cast<int32_t>((((i)/1%128)+0)))))) < static_cast<int32_t>(128))))))) *(((reinterpret_cast<float*>(uintptr_t(arg->a3))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(1024)))))) + uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/128%16)+0)))))))))) * uint32_t(static_cast<int32_t>(128)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(128)))))) + uint32_t(static_cast<int32_t>((((i)/1%128)+0))))))))) = (v_31_3_carry0[((((i)/128%16))*128+(((i)/1%128))*1)] / v_31_3_carry2[((((i)/128%16))*1)]);
  }
  return;
}
