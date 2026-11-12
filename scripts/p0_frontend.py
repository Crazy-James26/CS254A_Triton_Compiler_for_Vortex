"""Check Triton's CPU-side frontend without selecting a GPU runtime."""

import json
from pathlib import Path
import sys
from types import SimpleNamespace

import triton
import triton.language as tl
from triton._C.libtriton import ir
from triton.compiler import ASTSource


@triton.jit
def frontend_probe(x, y, count, BLOCK: tl.constexpr):
    offsets = tl.program_id(0) * BLOCK + tl.arange(0, BLOCK)
    values = tl.load(x + offsets, offsets < count, other=0)
    tl.store(y + offsets, values + 1, offsets < count)


def main():
    output = Path(sys.argv[1])
    context = ir.context()
    ir.load_dialects(context)
    options = SimpleNamespace(debug=False, sanitize_overflow=False, enable_fp_fusion=False,
                              allowed_dot_input_precisions=('ieee',),
                              default_dot_input_precision='ieee',
                              max_num_imprecise_acc_default=0,
                              supported_fp8_dtypes=(), enable_fp8e4nv=False)
    source = ASTSource(frontend_probe,
                       signature={'x': '*fp32', 'y': '*fp32', 'count': 'i32',
                                  'BLOCK': 'constexpr'},
                       constexprs={'BLOCK': 32})
    module = source.make_ir(options, {}, {}, context)
    text = str(module)
    (output/'frontend_probe.ttir').write_text(text)
    for operation in ['tt.get_program_id', 'tt.make_range', 'tt.load', 'tt.store']:
        if operation not in text:
            raise RuntimeError(f'missing frontend operation: {operation}')
    (output/'frontend.json').write_text(json.dumps(
        {'triton_version': triton.__version__, 'status': 'PASS',
         'scope': 'Python source to TTIR only; Vortex lowering not implemented',
         'gpu_execution': False}, indent=2)+'\n')
    print('PASS: Triton source → TTIR; no GPU runtime or device execution')


if __name__ == '__main__':
    main()
