"""One isolated Triton compilation/device execution for the common runner."""

import argparse
import json
import math
import os
from pathlib import Path
import shutil
import sys
import time

import numpy as np
import triton
from triton.compiler import ASTSource
from triton.backends.compiler import GPUTarget

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from backend.vortex.backend.driver import VortexDriver
from backend.vortex.binary import wgmma_instructions
from kernels.gemm import gemm


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--case-json', type=Path, required=True)
    parser.add_argument('--work', type=Path, required=True)
    parser.add_argument('--logs', type=Path, required=True)
    parser.add_argument('--implementation', choices=['triton_t0', 'triton_t1', 'triton_t2'], required=True)
    args = parser.parse_args()
    case = json.loads(args.case_json.read_text())
    m, n, k = (case['shape'][key] for key in ['M', 'N', 'K'])
    a = np.fromfile(args.work/'a.bin', dtype='<f2').reshape(m, k)
    b = np.fromfile(args.work/'b.bin', dtype='<f2').reshape(k, n)
    c = np.full((m, n), np.nan, dtype=np.float32)
    signature = dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                     BM='constexpr', BN='constexpr', BK='constexpr')
    options = dict(enable_wgmma=args.implementation != 'triton_t0',
                   enable_dxa=args.implementation == 'triton_t2')
    started = time.monotonic()
    compiled = triton.compile(ASTSource(gemm, signature, constexprs=dict(BM=16, BN=8, BK=16)),
                              target=GPUTarget('vortex', 'rv32', 4), options=options)
    metrics = dict(compile_time_ms=(time.monotonic()-started)*1000,
                   code_size_bytes=len(compiled.kernel), compilation_hash=compiled.hash,
                   shared_bytes=compiled.metadata.shared, tile=dict(BM=16, BN=8, BK=16),
                   warp_count=4, cache_policy='shared_within_slurm_job',
                   cache_directory=os.environ.get('TRITON_CACHE_DIR'))
    for extension, value in compiled.asm.items():
        output = args.logs/f'gemm.{extension}'
        if isinstance(value, bytes): output.write_bytes(value)
        else: output.write_text(value)
    artifacts = Path(compiled.metadata.artifact_directory)
    for name in ['kernel.elf', 'kernel.dump', 'commands.jsonl', 'tools.log']:
        shutil.copy2(artifacts/name, args.logs/name)
    metadata = compiled.metadata._asdict()
    metadata['target'] = vars(metadata['target'])
    (args.logs/'compiled_metadata.json').write_text(json.dumps(metadata, indent=2)+'\n')
    if options['enable_wgmma']:
        encoded = wgmma_instructions((args.logs/'kernel.elf').read_bytes())
        if not encoded: raise RuntimeError('T1 binary has no WGMMA instructions')
        metrics['wgmma_static_instructions'] = len(encoded)
        metrics['expected_tcu_retired_uops'] = math.ceil(m/16)*math.ceil(n/8)*math.ceil(k/16)*2*4*16
    path = args.logs/'worker_metrics.json'
    path.write_text(json.dumps(metrics, indent=2)+'\n')
    # The parent owns the process deadline and kills the whole simulator group.
    os.environ['TRITON_VORTEX_EVENT_TIMEOUT_NS'] = str((1 << 64)-1)
    measured = VortexDriver().launch(compiled, ((m+15)//16, (n+7)//8), [a, b, c, m, n, k])
    metrics.update(measured)
    if options['enable_wgmma'] and measured['tcu_retired_uops'] != metrics['expected_tcu_retired_uops']:
        raise RuntimeError(f'TCU counter disagrees with tile expansion: {metrics}')
    if not options['enable_wgmma'] and measured['tcu_retired_uops'] != 0:
        raise RuntimeError('T0 unexpectedly executed tensor instructions')
    expected_dxa = math.ceil(m/16)*math.ceil(n/8)*math.ceil(k/16)*len(compiled.metadata.dxa_descriptors)
    metrics['expected_dxa_transfers'] = expected_dxa
    if measured['dxa_transfers'] != expected_dxa:
        raise RuntimeError(f'DXA counter disagrees with tile expansion: {metrics}')
    c.tofile(args.work/'output.bin')
    path.write_text(json.dumps(metrics, indent=2)+'\n')
    measurement = {key: metrics[key] for key in ['device_cycles', 'retired_instructions', 'tcu_retired_uops',
                                               'lsu_retired_traces', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes']}
    measurement['simulator_wall_time_ms'] = metrics['driver_wall_time_ms']
    print('MEASUREMENT '+json.dumps(measurement), flush=True)


if __name__ == '__main__':
    main()
