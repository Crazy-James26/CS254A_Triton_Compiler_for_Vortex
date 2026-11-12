from pathlib import Path
import sys

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from triton._C.libtriton import ir
from triton.compiler import ASTSource
from backend.vortex.backend.compiler import VortexBackend, VortexOptions
from kernels.gemm import gemm


output = Path(sys.argv[1])
context = ir.context()
ir.load_dialects(context)
source = ASTSource(gemm, dict(a='*fp16', b='*fp16', c='*fp32', M='i32', N='i32', K='i32',
                             BM='constexpr', BN='constexpr', BK='constexpr'),
                   constexprs=dict(BM=16, BN=8, BK=16))
module = source.make_ir(VortexOptions(), {'min_dot_size': lambda left, right: (1, 1, 1)}, {}, context)
module = VortexBackend.make_ttir(module, {})
output.write_text(str(module))
