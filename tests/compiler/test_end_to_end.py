import json
import os
from pathlib import Path
import shutil
import sys
import time
import traceback
import unittest
import uuid

import numpy as np
import triton
from triton.compiler import ASTSource
from triton.backends.compiler import GPUTarget

PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT))
sys.path.insert(0, str(PROJECT/'scripts'))
from backend.vortex.backend.driver import VortexDriver
from kernels.copy import copy_kernel, copy_grid
from kernels.vector_add import vector_add, affine
from kernels.gemm import gemm_one_k_tile
from baselines.cpu.reference import gemm_reference
from baselines.cpu.correctness import compare
from record_p0 import append


class EndToEnd(unittest.TestCase):
    def compile_and_run(self, function, signature, constants, grid, args, expected, output):
        run_id = f'p2_{function.__name__}_{uuid.uuid4().hex}'
        logs = PROJECT/'experiments/runs/P2'/run_id
        logs.mkdir()
        record = dict(run_id=run_id, phase='P2', workload=function.__name__,
                      implementation='triton_t0', status='NOT_RUN', grid=grid,
                      signature=signature, constants=constants, performance={}, artifacts={})
        try:
            start = time.monotonic()
            compiled = triton.compile(ASTSource(function, signature, constexprs=constants),
                                      target=GPUTarget('vortex', 'rv32', 4))
            record['performance']['compile_time_ms'] = (time.monotonic()-start)*1000
            for extension, data in compiled.asm.items():
                path = logs/f'{function.__name__}.{extension}'
                if isinstance(data, bytes): path.write_bytes(data)
                else: path.write_text(data)
                record['artifacts'][extension] = str(path)
            source = Path(compiled.metadata.artifact_directory)
            for name in ['kernel.elf', 'kernel.dump', 'commands.jsonl', 'tools.log']:
                if (source/name).exists(): shutil.copy2(source/name, logs/name)
            record['metadata'] = compiled.metadata._asdict()
            record['metadata']['target'] = vars(compiled.metadata.target)
            record['performance'].update(VortexDriver().launch(compiled, grid, args))
            metrics = compare(output, expected, atol=0.0001, rtol=0.0001)
            record['correctness'] = metrics
            record['status'] = 'PASS' if metrics['passed'] else 'FAIL'
            self.assertTrue(metrics['passed'], metrics)
            self.assertGreater(record['performance']['device_cycles'], 0)
        except Exception:
            record['status'] = 'FAIL'
            (logs/'error.log').write_text(traceback.format_exc())
            record['artifacts']['error'] = str(logs/'error.log')
            raise
        finally:
            (logs/'result.json').write_text(json.dumps(record, indent=2, default=str)+'\n')
            append([record])

    def test_01_copy_and_tail(self):
        x = np.arange(54, dtype=np.float32)
        y = np.full(54, -999, dtype=np.float32)
        expected = y.copy(); expected[:37] = x[:37]
        self.compile_and_run(copy_kernel, dict(x='*fp32', y='*fp32', count='i32', BLOCK='constexpr'),
                             dict(BLOCK=32), (2,), [x, y, 37], expected, y)
        np.testing.assert_array_equal(x, np.arange(54, dtype=np.float32))

    def test_04_empty_mask(self):
        x, y = np.ones(32, dtype=np.float32), np.full(32, -999, dtype=np.float32)
        self.compile_and_run(copy_kernel, dict(x='*fp32', y='*fp32', count='i32', BLOCK='constexpr'),
                             dict(BLOCK=32), (1,), [x, y, 0], y.copy(), y)

    def test_02_vector_add(self):
        rng = np.random.default_rng(42)
        x, y = (rng.uniform(-1, 1, 73).astype(np.float32) for _ in range(2))
        z = np.full_like(x, np.nan)
        self.compile_and_run(vector_add, dict(x='*fp32', y='*fp32', output='*fp32', count='i32', BLOCK='constexpr'),
                             dict(BLOCK=32), (3,), [x, y, z, 73], x+y, z)

    def test_03_inplace_affine(self):
        x = np.arange(47, dtype=np.float32)/16
        expected = x*1.5+2.0
        self.compile_and_run(affine, dict(x='*fp32', output='*fp32', count='i32', BLOCK='constexpr'),
                             dict(BLOCK=32), (2,), [x, x, 47], expected, x)

    def test_05_three_dimensional_grid(self):
        x, y = np.arange(379, dtype=np.float32), np.full(379, np.nan, dtype=np.float32)
        self.compile_and_run(copy_grid, dict(x='*fp32', y='*fp32', count='i32', BLOCK='constexpr'),
                             dict(BLOCK=32), (3, 2, 2), [x, y, 379], x, y)

    def test_06_masked_gemm(self):
        rng = np.random.default_rng(17)
        a = rng.uniform(-0.5, 0.5, (19, 13)).astype(np.float16)
        b = rng.uniform(-0.5, 0.5, (13, 11)).astype(np.float16)
        c = np.full((19, 11), np.nan, dtype=np.float32)
        signature = dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                         BM='constexpr', BN='constexpr', BK='constexpr')
        self.compile_and_run(gemm_one_k_tile, signature, dict(BM=16, BN=8, BK=16),
                             (2, 2), [a, b, c, 19, 11, 13], gemm_reference(a, b), c)


if __name__ == '__main__':
    unittest.main()
