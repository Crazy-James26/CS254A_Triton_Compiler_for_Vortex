"""Execute the generated binary through the public runtime's RTL plugin."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import socket
import sys
import time
import traceback
import numpy as np
import triton
from triton.compiler import ASTSource
from triton.backends.compiler import GPUTarget

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
sys.path.insert(0, str(PROJECT/'scripts'))
from backend.vortex.backend.driver import VortexDriver
from kernels.gemm import gemm
from baselines.cpu.reference import gemm_reference
from baselines.cpu.correctness import compare
from record_p0 import append

run_id = 'rtl_'+os.environ['SLURM_JOB_ID']
logs = PROJECT/'experiments/runs/P6'/run_id
logs.mkdir(exist_ok=True)
record = dict(run_id=run_id, phase='P6', workload='gemm_rtl_crosscheck',
              implementation='triton_t2', simulator='rtlsim', status='NOT_RUN',
              shape=dict(M=19, N=11, K=31), seed=23, node=socket.gethostname(),
              job_id=os.environ['SLURM_JOB_ID'], performance={}, artifacts={})
try:
    rng = np.random.default_rng(23)
    a = rng.uniform(-0.5, 0.5, (19, 31)).astype(np.float16)
    b = rng.uniform(-0.5, 0.5, (31, 11)).astype(np.float16)
    c = np.full((19, 11), np.nan, dtype=np.float32)
    signature = dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                     BM='constexpr', BN='constexpr', BK='constexpr')
    compiled = triton.compile(ASTSource(gemm, signature, constexprs=dict(BM=16, BN=8, BK=16)),
                              target=GPUTarget('vortex', 'rv32', 4),
                              options=dict(enable_wgmma=True, enable_dxa=True))
    for extension, value in compiled.asm.items():
        path = logs/f'gemm.{extension}'
        if isinstance(value, bytes): path.write_bytes(value)
        else: path.write_text(value)
        record['artifacts'][extension] = str(path)
    for name in ['kernel.elf', 'kernel.dump', 'commands.jsonl', 'tools.log']:
        shutil.copy2(Path(compiled.metadata.artifact_directory)/name, logs/name)
    driver = VortexDriver()
    driver.load()  # Bind the common v2 stub before its first device open.
    os.environ['VORTEX_DRIVER'] = 'rtlsim'
    started = time.monotonic()
    record['performance'] = driver.launch(compiled, (2, 2), [a, b, c, 19, 11, 31])
    record['runtime_wall_time_ms'] = (time.monotonic()-started)*1000
    maps = Path('/proc/self/maps').read_text()
    assert 'libvortex-rtlsim.so' in maps and 'librtlsim.so' in maps
    record['correctness'] = compare(c, gemm_reference(a, b), atol=1e-4, rtol=1e-4)
    record['status'] = 'PASS' if record['correctness']['passed'] else 'FAIL'
    record['binary_sha256'] = hashlib.sha256(compiled.kernel).hexdigest()
except Exception:
    record['status'] = 'FAIL'
    (logs/'error.log').write_text(traceback.format_exc())
    raise
finally:
    (logs/'result.json').write_text(json.dumps(record, indent=2)+'\n')
    append([record])
    print(json.dumps(record), flush=True)
if record['status'] != 'PASS': raise SystemExit(1)
