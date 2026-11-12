#include <vx_spawn2.h>
#include <stdint.h>
#include <stddef.h>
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
__kernel void integer_add(KernelArgs* __UNIFORM__ arg) {
  const uint32_t tid = threadIdx.x, nt = blockDim.x;
  auto smem = reinterpret_cast<uint8_t*>(__local_mem());
  auto v_9 = reinterpret_cast<int32_t*>(smem+0);
  for (uint32_t i=tid; i<32; i+=nt) {
    static_cast<int32_t>(v_9[((((i)/1%32))*1)]) = (static_cast<uint8_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3)))) ? *((reinterpret_cast<int32_t*>(uintptr_t(arg->a0))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))))) : static_cast<int32_t>(0));
  }
  __syncthreads();
  auto v_12 = reinterpret_cast<int32_t*>(smem+128);
  for (uint32_t i=tid; i<32; i+=nt) {
    static_cast<int32_t>(v_12[((((i)/1%32))*1)]) = (static_cast<uint8_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3)))) ? *((reinterpret_cast<int32_t*>(uintptr_t(arg->a1))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))))) : static_cast<int32_t>(0));
  }
  __syncthreads();
  for (uint32_t i=tid; i<32; i+=nt) {
    if (static_cast<uint8_t>((static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))) < static_cast<int32_t>(static_cast<int32_t>(arg->a3))))) *((reinterpret_cast<int32_t*>(uintptr_t(arg->a2))+static_cast<int32_t>((uint32_t(static_cast<int32_t>(static_cast<int32_t>((uint32_t(static_cast<int32_t>(uint32_t(blockIdx.x))) * uint32_t(static_cast<int32_t>(32)))))) + uint32_t(static_cast<int32_t>((((i)/1%32)+0))))))) = static_cast<int32_t>((uint32_t(static_cast<int32_t>(v_9[((((i)/1%32))*1)])) + uint32_t(static_cast<int32_t>(v_12[((((i)/1%32))*1)]))));
  }
  return;
}
