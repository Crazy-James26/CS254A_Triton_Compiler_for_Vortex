#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
static inline float float_bits(uint32_t x) { union { uint32_t u; float f; } v; v.u=x; return v.f; }
static inline _Float16 half_bits(uint16_t x) { union { uint16_t u; _Float16 f; } v; v.u=x; return v.f; }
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
__kernel void gemm_one_k_tile(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_26 = reinterpret_cast<_Float16*>(smem+0);
  for (uint32_t i=tid; i<256; i+=nt) {
    v_26[((((i)/16%16))*16+(((i)/1%16))*1)] = (((((uint32_t(blockIdx.x) * 16) + (((i)/16%16)+0)) < arg->a3) & ((((i)/1%16)+0) < arg->a5)) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a0))+(((uint32_t(blockIdx.x) * 16) + (((i)/16%16)+0)) * arg->a5))+(((i)/1%16)+0))) : 0.000000e+00);
  }
  __syncthreads();
  auto v_42 = reinterpret_cast<_Float16*>(smem+512);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_42[((((i)/8%16))*8+(((i)/1%8))*1)] = ((((((i)/8%16)+0) < arg->a5) & (((uint32_t(blockIdx.y) * 8) + (((i)/1%8)+0)) < arg->a4)) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a1))+((((i)/8%16)+0) * arg->a4))+((uint32_t(blockIdx.y) * 8) + (((i)/1%8)+0)))) : 0.000000e+00);
  }
  __syncthreads();
  auto v_43 = reinterpret_cast<float*>(smem+768);
  for (uint32_t i=tid; i<128; i+=nt) {
    float acc = 0.000000e+00f;
    for (uint32_t k=0; k<16; ++k)
      acc += float(v_26[(((i/8))*16+(k)*1)]) * float(v_42[((k)*8+((i%8))*1)]);
    v_43[(((i/8))*8+((i%8))*1)] = acc;
  }
  __syncthreads();
  for (uint32_t i=tid; i<128; i+=nt) {
    if (((((uint32_t(blockIdx.x) * 16) + (((i)/8%16)+0)) < arg->a3) & (((uint32_t(blockIdx.y) * 8) + (((i)/1%8)+0)) < arg->a4))) *(((reinterpret_cast<float*>(uintptr_t(arg->a2))+(((uint32_t(blockIdx.x) * 16) + (((i)/8%16)+0)) * arg->a4))+((uint32_t(blockIdx.y) * 8) + (((i)/1%8)+0)))) = v_43[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  return;
}
