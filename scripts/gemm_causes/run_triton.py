#!/usr/bin/env python3
"""Compile kernels/gemm.py with the final T2 options, optionally rewrite the generated
C++, run it on timed SimX and append one record.

The rewrites are what-if edits of the generated text, not compiler features. Each
one removes one difference from the hand-written kernel so its cost can be measured.

usage: run_triton.py <edits joined by +, or 'base'> <N> <BK>
"""
import hashlib, json, os, re, sys, time
from pathlib import Path
import numpy as np
PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT))
FINAL_GEMM = dict(enable_wgmma=True, enable_dxa=True, reuse_local_buffers=True, promote_launch_args=True,
                  direct_dot_a=True, reuse_pointwise_state=True, inline_fp16_casts=True,
                  specialize_exp_range=True)
ISSUE = (r'  auto (?P<{n}>v_\d+) = (?P<{n}decl>[^\n]+);\n  \{{\n  vortex::barrier ready\(1\);\n'
         r'  if \(get_sub_group_id\(\)==0\) \{{\n    ready\.expect_tx\(1\);\n'
         r'    vx_dxa_issue_2d_wg\((?P<{n}slot>\d),ready\.id\(\),(?P<{n}args>[^\n]+)\);\n  \}}\n'
         r'  ready\.arrive_and_wait\(\);\n  \}}\n')


def once(pattern, replacement, text, flags=0):
    result, count = re.subn(pattern, replacement, text, flags=flags)
    assert count == 1, (pattern, count)
    return result


def join(text):
    """Issue the A and B transfers together, then wait for both (as the hand-written kernel does)."""
    match = re.search(ISSUE.format(n='a')+ISSUE.format(n='b'), text)
    assert match and len(re.findall(r'vx_dxa_issue_2d_wg', text)) == 2
    g = match.groupdict()
    new = (f"  auto {g['a']} = {g['adecl']};\n  auto {g['b']} = {g['bdecl']};\n  {{\n"
           "  vortex::barrier ready_a(1); vortex::barrier ready_b(2);\n"
           "  if (get_sub_group_id()==0) {\n    ready_a.expect_tx(1); ready_b.expect_tx(1);\n"
           f"    vx_dxa_issue_2d_wg({g['aslot']},ready_a.id(),{g['aargs']});\n"
           f"    vx_dxa_issue_2d_wg({g['bslot']},ready_b.id(),{g['bargs']});\n  }}\n"
           "  ready_a.arrive_and_wait();\n  ready_b.arrive_and_wait();\n  }\n")
    return text[:match.start()]+new+text[match.end():]


def regacc(text):
    """Keep the accumulator in registers across the K loop instead of local memory."""
    context = 'vortex::tensor::wgmma_context<4, vortex::tensor::fp16, vortex::tensor::fp32, false, 8>'
    assert text.count(f'using Tcu = {context};') == 1
    text = once(r'(  for \(int32_t v_\d+_index=)',
                f'  using Tcu0 = {context};\n  Tcu0::fragment_acc accumulator;\n'
                r'  Tcu0::fill_fragment(accumulator, 0);\n\1', text)
    text = once(r'  Tcu::fragment_acc accumulator;\n  #pragma unroll\n  for \(uint32_t r=0; r<8; \+\+r\) \{\n'
                r'    accumulator\.data\[r\] = [^\n]+\n  \}\n', '', text)
    store = re.search(r'  Tcu::store_matrix_sync\(&(v_\d+)\[[^\n]+\],accumulator,8\);\n', text)
    assert store and len(re.findall(r'store_matrix_sync', text)) == 1
    text = text[:store.start()]+text[store.end():]
    text = once(r'  const uint32_t lane=vx_thread_id\(\);\n', '', text)
    text = once(r'  auto '+store[1]+r' = reinterpret_cast<float\*>\(smem\+0\);\n', '', text)
    tail = '  }}\n  }\n  __syncthreads();\n  }\n'
    assert text.count(tail) == 1
    carry = re.search(r'  auto (v_\d+_carry0) = ', text)[1]
    return text.replace(tail, tail+f'  Tcu0::store_matrix_sync(&{carry}[(tid/4*4)*8],accumulator,8);\n'
                        '  __syncthreads();\n')


def nostepsync(text):
    """Drop the barrier after each WGMMA step; the one after the whole tile stays."""
    return once(r'(  Tcu::wgmma_sync\([^\n]+\);\n)  __syncthreads\(\);\n', r'\1', text)


EDITS = dict(join=join, regacc=regacc, nostepsync=nostepsync)


def main():
    edits, n, bk = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    names = [] if edits == 'base' else edits.split('+')
    evidence = PROJECT/'experiments/local/gemm_causes'
    (evidence/'logs').mkdir(parents=True, exist_ok=True)
    tag = f'triton_{edits}_bk{bk}_{n}'
    work = PROJECT/'build/local/scratch/gemm_causes'/tag
    for part in ['compile', 'triton-cache', 'tmp']: (work/part).mkdir(parents=True, exist_ok=True)
    os.environ.update(TRITON_VORTEX_WORK=str(work/'compile'), TRITON_CACHE_DIR=str(work/'triton-cache'),
                      TMPDIR=str(work/'tmp'), TRITON_VORTEX_EVENT_TIMEOUT_NS=str((1 << 64)-1))
    os.chdir(work)
    import triton
    from triton.compiler import ASTSource
    from triton.backends import backends
    from triton.backends.compiler import GPUTarget
    from backend.vortex.backend.driver import VortexDriver
    from baselines.cpu.reference import make_inputs, gemm_reference
    from baselines.cpu.correctness import compare
    from kernels.gemm import gemm
    backend = backends['vortex'].compiler
    original = backend.make_cpp

    def make_cpp(module, metadata, options):
        source = original(module, metadata, options)
        (evidence/'logs'/f'{tag}.generated.vxcpp').write_text(source)
        for name in names: source = EDITS[name](source)
        (evidence/'logs'/f'{tag}.vxcpp').write_text(source)
        return source
    backend.make_cpp = staticmethod(make_cpp)
    inputs = make_inputs('gemm', dict(M=n, N=n, K=n), 0, 'random')
    a, b = inputs['a'], inputs['b']
    output = np.full((n, n), np.nan, dtype=np.float32)
    signature = dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                     BM='constexpr', BN='constexpr', BK='constexpr')
    compiled = triton.compile(ASTSource(gemm, signature, constexprs=dict(BM=16, BN=8, BK=bk)),
                              target=GPUTarget('vortex', 'rv32', 4), options=FINAL_GEMM)
    started = time.monotonic()
    performance = VortexDriver().launch(compiled, ((n+15)//16, (n+7)//8), [a, b, output, n, n, n])
    metrics = compare(output, gemm_reference(a, b))
    record = dict(kind='triton', variant=edits, BK=bk, N=n, passed=bool(metrics['passed']),
                                    max_abs_error=float(metrics['max_abs_error']),
                                    output_sha256=hashlib.sha256(output.tobytes()).hexdigest(),
                                    kernel_sha256=hashlib.sha256(compiled.kernel).hexdigest(),
                                    wall_s=round(time.monotonic()-started, 1), **performance)
    with (evidence/'records.jsonl').open('a') as stream: stream.write(json.dumps(record)+'\n')
    print(json.dumps(record), flush=True)


if __name__ == '__main__':
    main()
