#!/usr/bin/env python3
"""Compile kernels/gemm.py or kernels/attention.py with the reported T2 options,
optionally rewrite the generated C++, run it on timed SimX and append one record.

The rewrites are what-if edits of the generated text, not compiler features.
  profile : the first warp of each block reads the device cycle counter at the phase boundaries;
            thread 0 of each block writes the totals behind the output array.
  noloop  : the K loop (GEMM) or key loop (attention) never runs, so the run
            costs only what a block does once. Its output is not checked.
Three more names change the compile or the launch, not the text:
  t3       : compile with the two-stage pipeline (num_stages=2), as tier T3
  relax    : add relax_readonly_sync
  lmemNNNN : launch as if a block needed NNNN bytes of local memory, which only
             changes how many blocks the dispatcher runs at once

usage: run_triton.py gemm <edits|base> <M> <N> <K> <BK>
       run_triton.py attention <edits|base> <S> <D>      (B=1, H=8, causal)
"""
import hashlib, json, os, re, shutil, sys, time, types
from pathlib import Path
import numpy as np
PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT))
FINAL = dict(enable_wgmma=True, enable_dxa=True, reuse_local_buffers=True, promote_launch_args=True,
             direct_dot_a=True, reuse_pointwise_state=True, inline_fp16_casts=True, specialize_exp_range=True)
ATTENTION = dict(FINAL, num_stages=1, direct_b_views=True, relax_readonly_sync=True, wgmma_nrc=16,
                 enable_fast_math=True)
EXTRA = dict(issued_thread_cycles=(0xB07, 1), stall_fetch=(0xB08, 1), stall_ibuf=(0xB09, 1), stall_scrb=(0xB0A, 1),
             stall_opds=(0xB0B, 1), stall_alu=(0xB0C, 1), stall_fpu=(0xB0D, 1), stall_lsu=(0xB0E, 1),
             stall_sfu=(0xB0F, 1), branches=(0xB11, 1), instr_alu=(0xB13, 1), instr_fpu=(0xB14, 1),
             instr_sfu=(0xB16, 1), loads=(0xB1C, 1), load_latency=(0xB1D, 1), stores=(0xB1E, 1))
MACROS = '''#include <vx_intrinsics.h>
#define PROF_DECL const bool __UNIFORM__ prof_on = (get_sub_group_id() == 0); uint32_t prof[{phases}] = {{}}; \\
                  uint32_t prof_last = prof_on ? csr_read(0xB00) : 0; const uint32_t prof_first = prof_last; \\
                  uint32_t prof_steps = 0;
#define PROF(i) if (prof_on) {{ const uint32_t now = csr_read(0xB00); prof[i] += now - prof_last; prof_last = now; }}
'''
DXA = (r'  auto v_\d+ = [^\n]+;\n  \{\n  vortex::barrier ready\(1\);\n  if \(get_sub_group_id\(\)==0\) \{\n'
       r'    ready\.expect_tx\(1\);\n    vx_dxa_issue_2d_wg\([^\n]+\);\n  \}\n  ready\.arrive_and_wait\(\);\n  \}\n')
DOT = r'  auto v_\d+(?:_a)? = [^\n]+;\n  \{\n  using Tcu = [^\n]+\n(?:(?!  __syncthreads\(\);\n  auto |  \}\}\n  \}\n).*\n)*?  \}\}\n  \}\n  __syncthreads\(\);\n'
LOOP = r'  for \(int32_t v_\w+_index=[^\n]+\{\n'


def spans(pattern, text, count):
    found = [match.span() for match in re.finditer(pattern, text)]
    assert len(found) == count, (pattern[:40], len(found), count)
    return found


def insert(text, marks):
    """marks: (position, text to insert). Applied from the end so positions stay valid."""
    for position, addition in sorted(marks, reverse=True):
        text = text[:position]+addition+text[position:]
    return text


def write_profile(pointer, base, block, phases):
    return (f'  if (tid == 0) {{\n    auto out = reinterpret_cast<uint32_t*>({pointer}) + ({base}) + ({block})*{phases+3};\n'
            f'    for (uint32_t p = 0; p < {phases}; ++p) out[p] = prof[p];\n'
            f'    out[{phases}] = prof_first; out[{phases+1}] = prof_last; out[{phases+2}] = prof_steps;\n  }}\n')


def common_marks(text, phases):
    smem = re.search(r'  \[\[maybe_unused\]\] auto smem = [^\n]+\n', text)
    kernel = re.search(r'__kernel void ', text)
    loop = spans(LOOP, text, 1)[0]
    final = re.search(r'  \}\n(  for \(uint32_t i=tid; [^\n]+\n    if \([^\n]+\n  \}\n)  return;\n', text)
    assert smem and kernel and final
    return smem, kernel, loop, final


def profile_gemm(text):
    """Phases: 0 start-up, 1 A fetch, 2 B fetch, 3 tensor steps, 4 barrier after the tile, 5 C store."""
    phases = 6
    smem, kernel, loop, final = common_marks(text, phases)
    fetch = spans(DXA, text, 2)
    dot = spans(DOT, text, 1)[0]
    marks = [(kernel.start(), MACROS.format(phases=phases)), (smem.end(), '  PROF_DECL\n'), (loop[0], '  PROF(0)\n'),
             (fetch[0][1], '  PROF(1)\n'), (fetch[1][1], '  PROF(2)\n'),
             (dot[1]-len('  __syncthreads();\n'), '  PROF(3)\n'), (dot[1], '  PROF(4)\n  ++prof_steps;\n'),
             (final.end(1), '  PROF(5)\n'+write_profile(
                 'launch_a2', 'uint32_t(launch_a3)*uint32_t(launch_a4)',
                 'launch_blockIdx_x*((uint32_t(launch_a4)+7)/8)+launch_blockIdx_y', phases))]
    return insert(text, marks)


def profile_attention(text, shape):
    """Phases: 0 start-up (Q fetch, three state buffers), 1 K fetch, 2 QK dot, 3 softmax loops,
    4 V fetch, 5 FP16 conversion, 6 PV dot, 7 state updates, 8 normalize and store."""
    phases = 9
    smem, kernel, loop, final = common_marks(text, phases)
    fetch = spans(DXA, text, 3)
    dots = spans(DOT, text, 2)
    convert = re.search(r'  auto v_\d+_a = [^\n]+;\n  for \(uint32_t i=tid', text)
    assert convert and fetch[2][1] == convert.start() and dots[0][0] == fetch[1][1]
    second = re.search(r'  auto v_\d+ = [^\n]+;\n  \{\n  using Tcu', text[dots[0][1]:])
    start_second = dots[0][1]+second.start()
    assert dots[1][0] == start_second
    heads, sequence, dimension = shape
    marks = [(kernel.start(), MACROS.format(phases=phases)), (smem.end(), '  PROF_DECL\n'), (loop[0], '  PROF(0)\n'),
             (fetch[1][1], '  PROF(1)\n'), (dots[0][1], '  PROF(2)\n'), (fetch[2][0], '  PROF(3)\n'),
             (fetch[2][1], '  PROF(4)\n'), (start_second, '  PROF(5)\n'), (dots[1][1], '  PROF(6)\n'),
             (final.start(), '  PROF(7)\n  ++prof_steps;\n'),
             (final.end(1), '  PROF(8)\n'+write_profile(
                 'launch_a3', str(heads*sequence*dimension),
                 f'launch_blockIdx_y*{(sequence+15)//16}+launch_blockIdx_x', phases))]
    return insert(text, marks)


def profile_gemm_t3(text):
    """Phases: 0 start-up and first fetch issue, 1 wait for this step's tiles, 2 issue of the next fetch,
    3 tensor steps, 4 barriers at the end of the step, 5 C store."""
    phases = 6
    smem, kernel, loop, final = common_marks(text, phases)
    wait = spans(r'  ready_v_\w+\.arrive_and_wait\(\);\n', text, 1)[0]
    dot = spans(DOT, text, 1)[0]
    marks = [(kernel.start(), MACROS.format(phases=phases)), (smem.end(), '  PROF_DECL\n'), (loop[0], '  PROF(0)\n'),
             (wait[1], '  PROF(1)\n'), (dot[0], '  PROF(2)\n'), (dot[1]-len('  __syncthreads();\n'), '  PROF(3)\n'),
             (final.start(), '  PROF(4)\n  ++prof_steps;\n'),
             (final.end(1), '  PROF(5)\n'+write_profile(
                 'launch_a2', 'uint32_t(launch_a3)*uint32_t(launch_a4)',
                 'launch_blockIdx_x*((uint32_t(launch_a4)+7)/8)+launch_blockIdx_y', phases))]
    return insert(text, marks)


def noloop(text):
    start = spans(LOOP, text, 1)[0][0]
    return text[:start]+'  if (false)\n'+text[start:]


def main():
    workload, edits = sys.argv[1:3]
    names = [] if edits == 'base' else edits.split('+')
    claimed = next((int(name[4:]) for name in names if name.startswith('lmem')), None)
    extra_options = dict(num_stages=2) if 't3' in names else {}
    if 'relax' in names: extra_options['relax_readonly_sync'] = True
    names = [name for name in names if name in {'profile', 'noloop'}]
    dims = list(map(int, sys.argv[3:]))
    evidence = PROJECT/'experiments/local/scaling_causes'
    (evidence/'logs').mkdir(parents=True, exist_ok=True)
    tag = f'triton_{workload}_{edits}_'+'x'.join(map(str, dims))
    work = PROJECT/'build/local/scratch/scaling_causes'/tag
    shutil.rmtree(work, ignore_errors=True)      # a cached binary would hide a changed rewrite
    for part in ['compile', 'triton-cache', 'tmp']: (work/part).mkdir(parents=True, exist_ok=True)
    os.environ.update(TRITON_VORTEX_WORK=str(work/'compile'), TRITON_CACHE_DIR=str(work/'triton-cache'),
                      TMPDIR=str(work/'tmp'), TRITON_VORTEX_EVENT_TIMEOUT_NS=str((1 << 64)-1))
    os.chdir(work)
    import triton
    from triton.compiler import ASTSource
    from triton.backends import backends
    from triton.backends.compiler import GPUTarget
    from backend.vortex.backend.driver import VortexDriver
    from baselines.cpu.reference import make_inputs, gemm_reference, attention_reference
    from baselines.cpu.correctness import compare
    from kernels.gemm import gemm
    from kernels.attention import attention_transposed

    if workload == 'gemm':
        m, n, k, bk = dims
        inputs = make_inputs('gemm', dict(M=m, N=n, K=k), 0, 'random')
        blocks, words = ((m+15)//16)*((n+7)//8), 9
        output = np.full(m*n+blocks*words, np.nan, dtype=np.float32)
        result, reference = output[:m*n].reshape(m, n), gemm_reference(inputs['a'], inputs['b'])
        signature = dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                         BM='constexpr', BN='constexpr', BK='constexpr')
        function, constants, options = gemm, dict(BM=16, BN=8, BK=bk), dict(FINAL, **extra_options)
        grid, arguments = ((m+15)//16, (n+7)//8), [inputs['a'], inputs['b'], output, m, n, k]
        shape = dict(M=m, N=n, K=k, BK=bk)
        rewrite = profile_gemm_t3 if 'num_stages' in extra_options else profile_gemm
    else:
        sequence, dimension = dims
        heads, key_width = 8, 32 if dimension == 64 else 8
        inputs = make_inputs('attention', dict(B=1, H=heads, S=sequence, D=dimension), 0, 'random')
        arrays = [inputs[name] for name in ['q', 'k', 'v']]
        blocks, words = heads*((sequence+15)//16), 12
        output = np.full(heads*sequence*dimension+blocks*words, np.nan, dtype=np.float32)
        result = output[:heads*sequence*dimension].reshape(1, heads, sequence, dimension)
        reference = attention_reference(*arrays)
        signature = dict(q='*fp16', k='*fp16', v='*fp16', output='*fp32', S='constexpr', D='constexpr',
                         HEADS='constexpr', BM='constexpr', BN='constexpr', BO='constexpr')
        function, options = attention_transposed, ATTENTION
        constants = dict(S=sequence, D=dimension, HEADS=heads, BM=16, BN=key_width, BO=dimension)
        grid, arguments = ((sequence+15)//16, heads, 1), [*arrays, output]
        shape = dict(S=sequence, D=dimension, H=heads, BN=key_width)
        rewrite = lambda text: profile_attention(text, (heads, sequence, dimension))
    backend = backends['vortex'].compiler
    original = backend.make_cpp

    def make_cpp(module, metadata, compile_options):
        source = original(module, metadata, compile_options)
        (evidence/'logs'/f'{tag}.generated.vxcpp').write_text(source)
        for name in names: source = dict(profile=rewrite, noloop=noloop)[name](source)
        (evidence/'logs'/f'{tag}.vxcpp').write_text(source)
        return source
    backend.make_cpp = staticmethod(make_cpp)
    compiled = triton.compile(ASTSource(function, signature, constexprs=constants),
                              target=GPUTarget('vortex', 'rv32', 4), options=options)

    class Driver(VortexDriver):
        """Reads more Vortex counters at the two moments the base driver reads the cycle counter."""
        snapshots = []

        def counter(self, device, address, counter_class=0):
            if (address, counter_class) == (0xB00, 0):
                self.snapshots.append({key: super(Driver, self).counter(device, *spec) for key, spec in EXTRA.items()})
            return super().counter(device, address, counter_class)
    driver = Driver()
    started = time.monotonic()
    launched = compiled
    if claimed is not None:
        assert claimed >= compiled.metadata.shared
        launched = types.SimpleNamespace(kernel=compiled.kernel, metadata=compiled.metadata._replace(shared=claimed))
    performance = driver.launch(launched, grid, arguments)
    before, after = driver.snapshots
    performance.update({key: after[key]-before[key] for key in EXTRA})
    record = dict(kind='triton', workload=workload, variant=edits, **shape,
                  kernel_sha256=hashlib.sha256(compiled.kernel).hexdigest(),
                  generated_sha256=hashlib.sha256((evidence/'logs'/f'{tag}.generated.vxcpp').read_bytes()).hexdigest(),
                  wall_s=round(time.monotonic()-started, 1), shared_bytes=compiled.metadata.shared,
                  launched_local_bytes=launched.metadata.shared, **performance)
    if 'noloop' in names:
        record.update(passed=None, note='the loop was removed; the output is not a result')
    else:
        metrics = compare(result, reference)
        record.update(passed=bool(metrics['passed']), max_abs_error=float(metrics['max_abs_error']),
                      output_sha256=hashlib.sha256(result.tobytes()).hexdigest())
    if 'profile' in names:
        record['profile'] = output[result.size:].view('<u4').reshape(blocks, words).tolist()
    with (evidence/'records.jsonl').open('a') as stream: stream.write(json.dumps(record)+'\n')
    record.pop('profile', None)
    print(json.dumps(record), flush=True)


if __name__ == '__main__':
    main()
