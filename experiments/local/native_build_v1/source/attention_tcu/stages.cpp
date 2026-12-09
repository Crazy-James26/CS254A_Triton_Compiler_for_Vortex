#include <vx_spawn2.h>
#include <math.h>
#include "abi.h"

__kernel void transpose_k(attention_tcu_args* __UNIFORM__ arg) {
  uint32_t id = blockIdx.x * blockDim.x + threadIdx.x;
  uint32_t S = arg->S, D = arg->D;
  if (id >= arg->B * arg->H * S * D) return;
  uint32_t d = id % D, row = (id / D) % S, head = id / (S * D);
  auto k = reinterpret_cast<const uint16_t*>(arg->K);
  auto kt = reinterpret_cast<uint16_t*>(arg->K_transposed);
  kt[(head * D + d) * S + row] = k[id];
}

__kernel void softmax_tcu(attention_tcu_args* __UNIFORM__ arg) {
  uint32_t id = blockIdx.x * blockDim.x + threadIdx.x;
  uint32_t S = arg->S;
  if (id >= arg->B * arg->H * S) return;
  auto scores = reinterpret_cast<const float*>(arg->scores) + id * S;
  auto p = reinterpret_cast<_Float16*>(arg->P_half) + id * S;
  uint32_t row = id % S;
  float scale = 1.0f / sqrtf(float(arg->D));
  float maximum = -INFINITY, denominator = 0;
  for (uint32_t j = 0; j <= row; ++j) maximum = fmaxf(maximum, scores[j] * scale);
  // Keep FP32 exponentials until normalization, then round P for the tensor unit.
  auto temporary = reinterpret_cast<float*>(arg->probabilities) + id * S;
  for (uint32_t j = 0; j <= row; ++j) {
    float value = expf(scores[j] * scale - maximum);
    temporary[j] = value;
    denominator += value;
  }
  for (uint32_t j = 0; j <= row; ++j) p[j] = _Float16(temporary[j] / denominator);
  for (uint32_t j = row + 1; j < S; ++j) p[j] = _Float16(0);
}
