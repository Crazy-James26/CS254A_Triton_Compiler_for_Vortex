from pathlib import Path
import sys
import unittest

import numpy as np
import triton
import triton.language as tl

sys.path.insert(0, str(Path(__file__).resolve().parent))
import test_direct_a as direct
import test_outer_a as outer
from test_outer_a import OuterA, FirstLoadPipeline, FullAttention
from baselines.cpu.reference import gemm_reference, attention_reference
from kernels.attention import attention_transposed


@triton.jit
def offset_b_dot(a, b, output, M, N, K, BM: tl.constexpr, BN: tl.constexpr, BK: tl.constexpr):
    rows, cols, inner = tl.arange(0, BM), tl.arange(0, BN), tl.arange(0, BK)
    av = tl.load(a+rows[:, None]*K+inner[None, :],
                 (rows[:, None] < M) & (inner[None, :] < K), other=0)
    bv = tl.load(b+inner[:, None]*N+cols[None, :]+1,
                 (inner[:, None] < K) & (cols[None, :]+1 < N), other=0)
    result = tl.dot(av, bv, input_precision='ieee')
    tl.store(output+rows[:, None]*BN+cols[None, :], result, rows[:, None] < M)


class PairedB(direct.DirectA):
    phase = 'R10_CHECK'
    options = dict(direct.DirectA.options, pack_dot_b=True, paired_b_loads=True,
                   reuse_pointwise_state=True, inline_fp16_casts=True, specialize_exp_range=True)

    def test_paired_full_tile(self):
        record = self.run_gemm(16, 8, 64, 32)
        self.assertEqual(record['metadata']['paired_b_sites'], 1)

    def test_paired_even_stride_tail(self):
        record = self.run_gemm(19, 10, 31, 64)
        self.assertEqual(record['metadata']['paired_b_sites'], 1)

    def test_paired_unaligned_column(self):
        rng = np.random.default_rng(1021)
        a = rng.uniform(-0.5, 0.5, (16, 32)).astype(np.float16)
        b = rng.uniform(-0.5, 0.5, (32, 10)).astype(np.float16)
        output = np.full((16, 8), np.nan, np.float32)
        record = self.compile_and_run(offset_b_dot,
            dict(a='*fp16', b='*fp16', output='*fp32', M='i32', N='i32', K='i32',
                 BM='constexpr', BN='constexpr', BK='constexpr'), dict(BM=16, BN=8, BK=32),
            (1,), [a, b, output, 16, 10, 32], gemm_reference(a, b[:, 1:9]), output,
            seed=1021, expected_probes=dict(tcu_retired_uops=256, dxa_transfers=0))
        self.assertEqual(record['metadata']['paired_b_sites'], 1)

    def test_paired_read_after_alias_write(self):
        rng = np.random.default_rng(1023)
        a = rng.uniform(-0.5, 0.5, (16, 16)).astype(np.float16)
        original = a.copy()
        output = np.full((16, 8), np.nan, np.float32)
        expected = gemm_reference(original, np.full((16, 8), 3, np.float16))
        record = self.compile_and_run(direct.write_between_load_and_dot,
            dict(a='*fp16', alias='*fp16', b='*fp16', output='*fp32', M='i32', N='i32', K='i32',
                 steps='i32', BM='constexpr', BN='constexpr', BK='constexpr'), dict(BM=16, BN=8, BK=16),
            (1,), [a, a, a, output, 16, 8, 16, 1], expected, output,
            seed=1023, expected_probes=dict(tcu_retired_uops=128, dxa_transfers=0))
        self.assertEqual(record['metadata']['paired_b_sites'], 1)
        self.assertEqual(record['metadata']['direct_a_sites'], 0)
        np.testing.assert_array_equal(a, np.full_like(a, 3))


class T1Attention(unittest.TestCase):
    phase = 'R10_CHECK'
    implementation = 'triton_t1'
    options = dict(outer.OuterA.options, enable_fast_math=True, wgmma_nrc=16)
    compile_and_run = outer.OuterA.compile_and_run

    def test_bn16_full_output_tail(self):
        rng = np.random.default_rng(1025)
        q, k, v = [rng.uniform(-0.5, 0.5, (1, 2, 23, 128)).astype(np.float16) for _ in range(3)]
        output = np.full(q.shape, np.nan, np.float32)
        record = self.compile_and_run(attention_transposed,
            dict(q='*fp16', k='*fp16', v='*fp16', output='*fp32', S='constexpr', D='constexpr',
                 HEADS='constexpr', BM='constexpr', BN='constexpr', BO='constexpr'),
            dict(S=23, D=128, HEADS=2, BM=16, BN=16, BO=128), (2, 2, 1),
            [q, k, v, output], attention_reference(q, k, v), output, seed=1025,
            expected_probes=dict(tcu_retired_uops=24576, dxa_transfers=0))
        self.assertEqual(record['metadata']['streamed_outer_a_sites'], 1)
        self.assertEqual(record['metadata']['dxa_descriptors'], [])
        self.assertLessEqual(record['metadata']['shared'], 16384)


if __name__ == '__main__':
    unittest.main()
