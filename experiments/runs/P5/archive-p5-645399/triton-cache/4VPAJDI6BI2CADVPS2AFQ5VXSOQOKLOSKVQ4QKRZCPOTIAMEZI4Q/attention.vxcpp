#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
#include <math.h>
#include <vx_tensor.h>
#include <vx_dxa.h>
#include <vx_barrier.h>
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
    vx_dxa_issue_2d_wg(0,ready.id(),&v_27[((0)*16+(0)*1)],0,(16*uint32_t(blockIdx.x)+9*uint32_t(blockIdx.y)));
  }
  ready.arrive_and_wait();
  }
  auto v_31_3_carry0 = reinterpret_cast<float*>(smem+512);
  for (uint32_t i=tid; i<512; i+=nt) {
    v_31_3_carry0[((((i)/32%16))*32+(((i)/1%32))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  auto v_31_3_carry1 = reinterpret_cast<float*>(smem+2560);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_carry1[((((i)/1%16))*1)] = float_bits(0xFF800000u);
  }
  __syncthreads();
  auto v_31_3_carry2 = reinterpret_cast<float*>(smem+2624);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_carry2[((((i)/1%16))*1)] = 0.000000e+00f;
  }
  __syncthreads();
  for (int32_t v_31_3_index=static_cast<int32_t>(0); v_31_3_index<static_cast<int32_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) < static_cast<int32_t>(9) ? static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) + uint32_t(static_cast<int32_t>(1))))) * uint32_t(static_cast<int32_t>(16)))) : static_cast<int32_t>(9))); v_31_3_index+=8) {
  auto v_65 = reinterpret_cast<_Float16*>(smem+2688);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_65[((((i)/8%16))*8+(((i)/1%8))*1)] = (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(9)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((((i)/8%16)+0))) < static_cast<int32_t>(16)))))) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a1))+static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(9)))))) + uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))))))) * uint32_t(static_cast<int32_t>(16)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((((i)/8%16)+0)))))) : 0.000000e+00);
  }
  __syncthreads();
  auto v_66 = reinterpret_cast<float*>(smem+2944);
  auto v_66_bstage = reinterpret_cast<_Float16*>(smem+3456);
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
  for (uint32_t ki=0; ki<16; ki+=8) {
  for (uint32_t j=tid; j<64; j+=nt) {
    bp[Tcu::b_blockmajor_idx(j/8,j%8)] = *reinterpret_cast<const uint16_t*>(&v_65[(((ki+j/8))*8+((ni+j%8))*1)]);
  }
  __syncthreads();
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_27[(((mi+warp*4))*16+(ki)*1)], 16);
  auto descriptor = vortex::tensor::vx_make_smem_desc(bp,0);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_66[(((mi+warp*4))*8+(ni)*1)],accumulator,8);
  }}
  }
  __syncthreads();
  auto v_74 = reinterpret_cast<float*>(smem+3584);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = (static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(0)*1)] * 2.500000e-01f) : float_bits(0xFF800000u));
    for (uint32_t j=1; j<8; ++j) {
      reduced = fmaxf(reduced,(static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(j)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)));
    }
    v_74[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_83 = reinterpret_cast<float*>(smem+3648);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = expf(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(0)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)])));
    for (uint32_t j=1; j<8; ++j) {
      reduced = reduced+expf(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(j)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)])));
    }
    v_83[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_100 = reinterpret_cast<_Float16*>(smem+3712);
  {
  vortex::barrier ready(1);
  if (get_sub_group_id()==0) {
    ready.expect_tx(1);
    vx_dxa_issue_2d_wg(1,ready.id(),&v_100[((0)*32+(0)*1)],(32*uint32_t(blockIdx.z)),(1*uint32_t(v_31_3_index)+9*uint32_t(blockIdx.y)));
  }
  ready.arrive_and_wait();
  }
  auto v_105_a = reinterpret_cast<_Float16*>(smem+4224);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_105_a[((((i)/8%16))*8+(((i)/1%8))*1)] = static_cast<_Float16>(expf(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/8%16))*8+(((i)/1%8))*1)] * 2.500000e-01f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[((((i)/8%16))*1)],v_74[((((i)/8%16))*1)]))));
  }
  __syncthreads();
  auto v_105 = reinterpret_cast<float*>(smem+4480);
  auto v_105_bstage = reinterpret_cast<_Float16*>(smem+6528);
  {
  using Tcu = vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>;
  const uint32_t warp=tid/4;
  const uint32_t lane=vx_thread_id();
  auto bp = reinterpret_cast<uint16_t*>(&v_105_bstage[((0)*8+(0)*1)]);
  for (uint32_t mi=0; mi<16; mi+=16) {
  for (uint32_t ni=0; ni<32; ni+=8) {
  Tcu::fragment_acc accumulator;
  #pragma unroll
  for (uint32_t r=0; r<8; ++r) {
    accumulator.data[r] = (v_31_3_carry0[(((mi+warp*4+lane/2+(r%2)*2))*32+((ni+lane%2+(r/2)*2))*1)] * expf((v_31_3_carry1[(((mi+warp*4+lane/2+(r%2)*2))*1)] - fmaxf(v_31_3_carry1[(((mi+warp*4+lane/2+(r%2)*2))*1)],v_74[(((mi+warp*4+lane/2+(r%2)*2))*1)]))));
  }
  for (uint32_t ki=0; ki<8; ki+=8) {
  for (uint32_t j=tid; j<64; j+=nt) {
    bp[Tcu::b_blockmajor_idx(j/8,j%8)] = *reinterpret_cast<const uint16_t*>(&v_100[(((ki+j/8))*32+((ni+j%8))*1)]);
  }
  __syncthreads();
  Tcu::fragment_a fragment;
  Tcu::load_matrix_sync(fragment, &v_105_a[(((mi+warp*4))*8+(ki)*1)], 8);
  auto descriptor = vortex::tensor::vx_make_smem_desc(bp,0);
  Tcu::wgmma_sync(accumulator,fragment,descriptor,accumulator);
  __syncthreads();
  }
  Tcu::store_matrix_sync(&v_105[(((mi+warp*4))*32+(ni)*1)],accumulator,32);
  }}
  }
  __syncthreads();
  auto v_31_3_yield0 = reinterpret_cast<float*>(smem+6656);
  for (uint32_t i=tid; i<512; i+=nt) {
    v_31_3_yield0[((((i)/32%16))*32+(((i)/1%32))*1)] = v_105[((((i)/32%16))*32+(((i)/1%32))*1)];
  }
  __syncthreads();
  auto v_31_3_yield1 = reinterpret_cast<float*>(smem+8704);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_yield1[((((i)/1%16))*1)] = fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)]);
  }
  __syncthreads();
  auto v_31_3_yield2 = reinterpret_cast<float*>(smem+8768);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_yield2[((((i)/1%16))*1)] = ((expf((v_31_3_carry1[((((i)/1%16))*1)] - fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)]))) * v_31_3_carry2[((((i)/1%16))*1)]) + v_83[((((i)/1%16))*1)]);
  }
  __syncthreads();
  for (uint32_t i=tid; i<512; i+=nt) {
    v_31_3_carry0[((((i)/32%16))*32+(((i)/1%32))*1)] = v_31_3_yield0[((((i)/32%16))*32+(((i)/1%32))*1)];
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
  for (uint32_t i=tid; i<512; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/32%16)+0)))))) < static_cast<int32_t>(9)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0)))))) < static_cast<int32_t>(16))))))) *(((reinterpret_cast<float*>(uintptr_t(arg->a3))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(9)))))) + uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/32%16)+0)))))))))) * uint32_t(static_cast<int32_t>(16)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))))))) = (v_31_3_carry0[((((i)/32%16))*32+(((i)/1%32))*1)] / v_31_3_carry2[((((i)/32%16))*1)]);
  }
  return;
}
