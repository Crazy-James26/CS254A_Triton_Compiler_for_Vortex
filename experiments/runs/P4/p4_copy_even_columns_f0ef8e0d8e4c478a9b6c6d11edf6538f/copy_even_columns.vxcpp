#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
#include <math.h>
struct KernelArgs {
  uint64_t a0;
  uint64_t a1;
  int32_t a2;
  int32_t a3;
};
static_assert(sizeof(KernelArgs)==24, "kernel argument ABI size");
static_assert(offsetof(KernelArgs,a0)==0, "argument offset");
static_assert(offsetof(KernelArgs,a1)==8, "argument offset");
static_assert(offsetof(KernelArgs,a2)==16, "argument offset");
static_assert(offsetof(KernelArgs,a3)==20, "argument offset");
__kernel void copy_even_columns(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_30 = reinterpret_cast<_Float16*>(smem+0);
  for (uint32_t i=tid; i<128; i+=nt) {
    v_30[((((i)/8%16))*8+(((i)/1%8))*1)] = (static_cast<uint8_t>((static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a2))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3))))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) % static_cast<int32_t>(2))) == static_cast<int32_t>(0)))))) ? *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a0))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))) * uint32_t(static_cast<int32_t>(static_cast<int32_t>(arg->a3))))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))))) : 0.000000e+00);
  }
  __syncthreads();
  for (uint32_t i=tid; i<128; i+=nt) {
    if (static_cast<uint8_t>((static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a2))))) & static_cast<uint8_t>(static_cast<uint8_t>((static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0)))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3)))))))) *(((reinterpret_cast<_Float16*>(uintptr_t(arg->a1))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(16)))))) + uint32_t(static_cast<int32_t>((((i)/8%16)+0))))))) * uint32_t(static_cast<int32_t>(static_cast<int32_t>(arg->a3))))))+static_cast<int32_t>(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.y))) * uint32_t(static_cast<int32_t>(8)))))) + uint32_t(static_cast<int32_t>((((i)/1%8)+0))))))))) = v_30[((((i)/8%16))*8+(((i)/1%8))*1)];
  }
  return;
}
