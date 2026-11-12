#pragma once
#include <stdint.h>
#include <math.h>

static inline float vortex_exp_bits(uint32_t bits) {
  union { uint32_t u; float f; } value;
  value.u = bits;
  return value.f;
}

// Optional FP32 approximation: x = n*ln(2)+r, |r| <= ln(2)/2.
// Splitting ln(2) keeps n*ln2_hi exact throughout the FP32 exp range.
static inline float vortex_exp(float x) {
  if (__builtin_isnan(x)) return x;
  if (x > 88.72283935546875f) return INFINITY;
  if (x < -103.97208404541015625f) return 0.0f;
  float z = x*1.4426950408889634f;
  int32_t n = static_cast<int32_t>(z+(z >= 0 ? 0.5f : -0.5f));
  float r = (x-n*0.693145751953125f)-n*1.428606765330187e-6f;
  // Degree-eight Taylor polynomial on the reduced interval.
  float p = 1.0f/40320.0f;
  p = 1.0f/5040.0f+r*p;
  p = 1.0f/720.0f+r*p;
  p = 1.0f/120.0f+r*p;
  p = 1.0f/24.0f+r*p;
  p = 1.0f/6.0f+r*p;
  p = 0.5f+r*p;
  p = 1.0f+r*p;
  p = 1.0f+r*p;
  if (n > 127) return (p*vortex_exp_bits(254u << 23))*2.0f;
  if (n < -126) return (p*vortex_exp_bits(uint32_t(n+151) << 23))*0x1p-24f;
  return p*vortex_exp_bits(uint32_t(n+127) << 23);
}
