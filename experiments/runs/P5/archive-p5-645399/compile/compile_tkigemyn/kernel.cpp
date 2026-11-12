#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
#include <math.h>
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
  for (uint32_t i=tid; i<256; i+=nt) {
    v_27[((((i)/16%16))*16+(((i)/1%16))*1)] = (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(9)))))) + uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/16%16)+0))))))))) < static_cast<int32_t>(9)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((((i)/1%16)+0))) < static_cast<int32_t>(16)))))) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a0))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(9)))))) + uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/16%16)+0)))))))))) * uint32_t(static_cast<int32_t>(16)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((((i)/1%16)+0)))))) : 0.000000e+00);
  }
  __syncthreads();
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
  for (uint32_t i=tid; i<128; i+=nt) {
    float acc = 0.000000e+00f;
    for (uint32_t k=0; k<16; ++k)
      acc += float(v_27[(((i/8))*16+(k)*1)]) * float(v_65[((k)*8+((i%8))*1)]);
    v_66[(((i/8))*8+((i%8))*1)] = acc;
  }
  __syncthreads();
  auto v_74 = reinterpret_cast<float*>(smem+3456);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = (static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(0)*1)] * 2.500000e-01f) : float_bits(0xFF800000u));
    for (uint32_t j=1; j<8; ++j) {
      reduced = fmaxf(reduced,(static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(j)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)));
    }
    v_74[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_83 = reinterpret_cast<float*>(smem+3520);
  for (uint32_t i=tid; i<16; i+=nt) {
    float reduced = expf(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((0+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(0)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)])));
    for (uint32_t j=1; j<8; ++j) {
      reduced = reduced+expf(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/1%16)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((j+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[((((i)/1%16))*8+(j)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)])));
    }
    v_83[((((i)/1%16))*1)] = reduced;
  }
  __syncthreads();
  auto v_100 = reinterpret_cast<_Float16*>(smem+3584);
  for (uint32_t i=tid; i<256; i+=nt) {
    v_100[((((i)/32%8))*32+(((i)/1%32))*1)] = (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(9)))))) + uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/32%8)+0))))))))) < static_cast<int32_t>(9)))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0)))))) < static_cast<int32_t>(16)))))) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a2))+static_cast<int32_t>((uint32_t(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(9)))))) + uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((((i)/32%8)+0)))))))))) * uint32_t(static_cast<int32_t>(16)))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.z))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))))))) : 0.000000e+00);
  }
  __syncthreads();
  auto v_105 = reinterpret_cast<float*>(smem+4096);
  for (uint32_t i=tid; i<512; i+=nt) {
    float acc = (v_31_3_carry0[(((i/32))*32+((i%32))*1)] * expf((v_31_3_carry1[(((i/32))*1)] - fmaxf(v_31_3_carry1[(((i/32))*1)],v_74[(((i/32))*1)]))));
    for (uint32_t k=0; k<8; ++k)
      acc += float(static_cast<_Float16>(expf(((static_cast<uint8_t>((static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((k+0))))))) <= static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>(((i/32)+0))))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_31_3_index)) + uint32_t(static_cast<int32_t>((k+0)))))) < static_cast<int32_t>(9)))))) ? (v_66[(((i/32))*8+(k)*1)] * 2.500000e-01f) : float_bits(0xFF800000u)) - fmaxf(v_31_3_carry1[(((i/32))*1)],v_74[(((i/32))*1)]))))) * float(v_100[((k)*32+((i%32))*1)]);
    v_105[(((i/32))*32+((i%32))*1)] = acc;
  }
  __syncthreads();
  auto v_31_3_yield0 = reinterpret_cast<float*>(smem+6144);
  for (uint32_t i=tid; i<512; i+=nt) {
    v_31_3_yield0[((((i)/32%16))*32+(((i)/1%32))*1)] = v_105[((((i)/32%16))*32+(((i)/1%32))*1)];
  }
  __syncthreads();
  auto v_31_3_yield1 = reinterpret_cast<float*>(smem+8192);
  for (uint32_t i=tid; i<16; i+=nt) {
    v_31_3_yield1[((((i)/1%16))*1)] = fmaxf(v_31_3_carry1[((((i)/1%16))*1)],v_74[((((i)/1%16))*1)]);
  }
  __syncthreads();
  auto v_31_3_yield2 = reinterpret_cast<float*>(smem+8256);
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
