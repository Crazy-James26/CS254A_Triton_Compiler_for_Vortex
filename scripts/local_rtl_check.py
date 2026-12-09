#!/usr/bin/env python3
"""Run the same Triton-generated binary on timed SimX and on the Verilator RTL model.

Each (case, simulator) pair runs in its own process. The parent compares the two
outputs bit for bit, checks both against the float64 CPU reference and records
both cycle counts. RTL cycles are reported next to SimX cycles, not merged with them.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time

import numpy as np

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
BUILDS = dict(simx=PROJECT/'build/local/build', rtlsim=PROJECT/'build/local/build_rtl')
FINAL_GEMM = dict(enable_wgmma=True, enable_dxa=True, reuse_local_buffers=True, promote_launch_args=True,
                  direct_dot_a=True, reuse_pointwise_state=True, inline_fp16_casts=True,
                  specialize_exp_range=True)
FINAL_ATTENTION = dict(FINAL_GEMM, direct_b_views=True, relax_readonly_sync=True, wgmma_nrc=16,
                       enable_fast_math=True)
CASES = {
    # The shape and options of the original, never-completed scripts/rtl_crosscheck.py.
    'gemm_masked_19x11x31': dict(workload='gemm', M=19, N=11, K=31, BK=16, seed=23,
                                 options=dict(enable_wgmma=True, enable_dxa=True)),
    'gemm_32_final_t2': dict(workload='gemm', M=32, N=32, K=64, BK=64, seed=0, options=FINAL_GEMM),
    'gemm_64_final_t2': dict(workload='gemm', M=64, N=64, K=64, BK=64, seed=0, options=FINAL_GEMM),
    'attention_s32_d64_h1_t2': dict(workload='attention', S=32, D=64, H=1, BN=32, seed=0,
                                    options=FINAL_ATTENTION),
}


def child(args):
    import triton
    from triton.compiler import ASTSource
    from triton.backends.compiler import GPUTarget
    from backend.vortex.backend.driver import VortexDriver
    from kernels.gemm import gemm
    from kernels.attention import attention_transposed
    case = CASES[args.case]
    rng = np.random.default_rng(case['seed'])
    if case['workload'] == 'gemm':
        m, n, k = case['M'], case['N'], case['K']
        a = rng.uniform(-0.5, 0.5, (m, k)).astype(np.float16)
        b = rng.uniform(-0.5, 0.5, (k, n)).astype(np.float16)
        output = np.full((m, n), np.nan, dtype=np.float32)
        signature = dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                         BM='constexpr', BN='constexpr', BK='constexpr')
        source = ASTSource(gemm, signature, constexprs=dict(BM=16, BN=8, BK=case['BK']))
        grid, arguments = ((m+15)//16, (n+7)//8), [a, b, output, m, n, k]
        inputs = dict(a=a, b=b)
    else:
        s, d, h = case['S'], case['D'], case['H']
        q, k, v = (rng.uniform(-0.5, 0.5, (1, h, s, d)).astype(np.float16) for _ in range(3))
        output = np.full((1, h, s, d), np.nan, dtype=np.float32)
        signature = dict(q='*fp16', k='*fp16', v='*fp16', output='*fp32', S='constexpr', D='constexpr',
                         HEADS='constexpr', BM='constexpr', BN='constexpr', BO='constexpr')
        source = ASTSource(attention_transposed, signature,
                           constexprs=dict(S=s, D=d, HEADS=h, BM=16, BN=case['BN'], BO=d))
        grid, arguments = ((s+15)//16, h, 1), [q, k, v, output]
        inputs = dict(q=q, k=k, v=v)
    compiled = triton.compile(source, target=GPUTarget('vortex', 'rv32', 4), options=case['options'])
    started = time.monotonic()
    performance = VortexDriver().launch(compiled, grid, arguments)
    maps = Path('/proc/self/maps').read_text()
    loaded = 'libvortex-rtlsim.so' if args.driver == 'rtlsim' else 'libvortex-simx.so'
    assert loaded in maps, f'{loaded} was not the runtime plugin in use'
    np.savez(args.output, output=output, **inputs)
    print('RESULT '+json.dumps(dict(performance, wall_seconds=time.monotonic()-started,
                                    binary_sha256=hashlib.sha256(compiled.kernel).hexdigest())), flush=True)


def parent(args):
    from baselines.cpu.reference import gemm_reference, attention_reference
    from baselines.cpu.correctness import compare
    evidence = Path(os.environ['TRITON_VORTEX_EVIDENCE'])/'rtl'
    evidence.mkdir(parents=True, exist_ok=True)
    report = {}
    for name in args.case or list(CASES):
        entry = dict(case=CASES[name])
        for driver in ['simx', 'rtlsim']:
            work = PROJECT/'build/local/scratch'/f'rtl-{name}-{driver}'
            for part in ['compile', 'triton-cache', 'tmp']:
                (work/part).mkdir(parents=True, exist_ok=True)
            build = BUILDS[driver]
            environment = dict(os.environ, TRITON_VORTEX_BUILD=str(build), TRITON_VORTEX_DRIVER=driver,
                               TRITON_VORTEX_WORK=str(work/'compile'), TRITON_CACHE_DIR=str(work/'triton-cache'),
                               TMPDIR=str(work/'tmp'), TRITON_VORTEX_EVENT_TIMEOUT_NS=str((1 << 64)-1),
                               LD_LIBRARY_PATH=f'{build}/sw/runtime:'+os.environ.get('LD_LIBRARY_PATH', ''))
            log = evidence/f'{name}.{driver}.log'
            with log.open('w') as stream:
                try:
                    code = subprocess.run([sys.executable, __file__, '--child', '--case', name, '--driver', driver,
                                           '--output', str(work/'result.npz')], cwd=work, env=environment,
                                          stdout=stream, stderr=subprocess.STDOUT, timeout=args.timeout).returncode
                except subprocess.TimeoutExpired:
                    code = 'TIMEOUT'
            entry[driver] = dict(returncode=code, log=str(log.relative_to(PROJECT)))
            if code == 0:
                line = [l for l in log.read_text().splitlines() if l.startswith('RESULT ')][-1]
                entry[driver].update(json.loads(line[7:]))
                data = np.load(work/'result.npz')
                reference = (gemm_reference(data['a'], data['b']) if CASES[name]['workload'] == 'gemm'
                             else attention_reference(data['q'], data['k'], data['v']))
                entry[driver]['correctness'] = compare(data['output'], reference, atol=1e-4, rtol=1e-4)
                entry[driver]['output_sha256'] = hashlib.sha256(data['output'].tobytes()).hexdigest()
        both = all(entry[d]['returncode'] == 0 for d in ['simx', 'rtlsim'])
        entry['same_binary'] = both and entry['simx']['binary_sha256'] == entry['rtlsim']['binary_sha256']
        entry['outputs_bit_identical'] = both and entry['simx']['output_sha256'] == entry['rtlsim']['output_sha256']
        report[name] = entry
        print(name, {d: (entry[d]['returncode'], entry[d].get('device_cycles'),
                         entry[d].get('correctness', {}).get('max_abs_error'),
                         round(entry[d].get('wall_seconds', 0), 1)) for d in ['simx', 'rtlsim']},
              'bit_identical', entry['outputs_bit_identical'], flush=True)
        (evidence/'crosscheck.json').write_text(json.dumps(report, indent=1)+'\n')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--child', action='store_true')
    parser.add_argument('--case', action='append' if '--child' not in sys.argv else None)
    parser.add_argument('--driver')
    parser.add_argument('--output')
    parser.add_argument('--timeout', type=int, default=7200)
    args = parser.parse_args()
    (child if args.child else parent)(args)


if __name__ == '__main__':
    main()
