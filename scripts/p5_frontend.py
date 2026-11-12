from pathlib import Path
import sys

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from triton._C.libtriton import ir
from triton.compiler import ASTSource
from backend.vortex.backend.compiler import VortexBackend, VortexOptions
from kernels.attention import attention

output = Path(sys.argv[1])
output.mkdir(parents=True, exist_ok=True)
for dimension in [64, 128]:
    context = ir.context()
    ir.load_dialects(context)
    signature = dict(q='*fp16', k='*fp16', v='*fp16', output='*fp32',
                     S='constexpr', D='constexpr', HEADS='constexpr',
                     BM='constexpr', BN='constexpr', BO='constexpr')
    constants = dict(S=64, D=dimension, HEADS=8, BM=16, BN=8, BO=32)
    source = ASTSource(attention, signature, constexprs=constants)
    module = source.make_ir(VortexOptions(), {'min_dot_size': lambda left, right: (1, 1, 1)}, {}, context)
    module = VortexBackend.make_ttir(module, {})
    (output/f'attention_d{dimension}.ttir').write_text(str(module))
print(output, flush=True)
