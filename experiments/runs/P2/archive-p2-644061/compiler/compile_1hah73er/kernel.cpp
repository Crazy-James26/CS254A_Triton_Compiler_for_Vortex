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
};
static_assert(sizeof(KernelArgs)==32, "kernel argument ABI size");
static_assert(offsetof(KernelArgs,a0)==0, "argument offset");
static_assert(offsetof(KernelArgs,a1)==8, "argument offset");
static_assert(offsetof(KernelArgs,a2)==16, "argument offset");
static_assert(offsetof(KernelArgs,a3)==24, "argument offset");
__kernel void vector_add(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_9 = reinterpret_cast<float*>(smem+0);
  for (uint32_t i=tid; i<32; i+=nt) {
    v_9[((((i)/1%32))*1)] = ((((uint32_t(blockIdx.x) * 32) + (((i)/1%32)+0)) < arg->a3) ? *((reinterpret_cast<float*>(uintptr_t(arg->a0))+((uint32_t(blockIdx.x) * 32) + (((i)/1%32)+0)))) : 0.000000e+00f);
  }
  __syncthreads();
  auto v_12 = reinterpret_cast<float*>(smem+128);
  for (uint32_t i=tid; i<32; i+=nt) {
    v_12[((((i)/1%32))*1)] = ((((uint32_t(blockIdx.x) * 32) + (((i)/1%32)+0)) < arg->a3) ? *((reinterpret_cast<float*>(uintptr_t(arg->a1))+((uint32_t(blockIdx.x) * 32) + (((i)/1%32)+0)))) : 0.000000e+00f);
  }
  __syncthreads();
  for (uint32_t i=tid; i<32; i+=nt) {
    if ((((uint32_t(blockIdx.x) * 32) + (((i)/1%32)+0)) < arg->a3)) *((reinterpret_cast<float*>(uintptr_t(arg->a2))+((uint32_t(blockIdx.x) * 32) + (((i)/1%32)+0)))) = (v_9[((((i)/1%32))*1)] + v_12[((((i)/1%32))*1)]);
  }
  return;
}
