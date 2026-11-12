"""Pin-specific fix for a generated shift reading one discarded padding word."""
import hashlib
import json
from pathlib import Path
import random

ROOT = Path(__file__).resolve().parents[1]
evidence = ROOT/'experiments/runs/P6/rtl-failure-evidence'
filename = 'Vrtlsim_shim_VX_lmem_switch__pi34__DepSet_h6901553d__0.cpp'
generated = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/build_rtl/sw/runtime/librtlsim.so.obj_dir')/filename
original = (evidence/filename).read_bytes()
text = original.decode()
before = 'VlWide<9>/*287:0*/ __Vtemp_4;'
after = 'VlWide<10>/*zero-extended padding*/ __Vtemp_4{};'
assert text.count(before) == 4
padded = text.replace(before, after).encode()
assert generated.read_bytes() in {original, padded}, 'generated source differs from the reviewed diagnostic'

# The 2x138-bit response mux extracts five output words. For selector 1,
# its final carry reads source word 9; those bits lie above output bit 137.
# Supply an explicit zero word instead of allowing a C++ out-of-bounds read.
rng = random.Random(17)
samples = [0, (1 << 276)-1]+[rng.getrandbits(276) for _ in range(2048)]
for packed in samples:
    words = [(packed >> (32*i)) & 0xffffffff for i in range(9)]+[0]
    for selector in [0, 1]:
        offset = 138*selector
        base, shift = divmod(offset, 32)
        result = 0
        for i in range(5):
            value = words[base+i] >> shift
            if shift: value |= (words[base+i+1] << (32-shift)) & 0xffffffff
            result |= value << (32*i)
        assert result & ((1 << 138)-1) == (packed >> offset) & ((1 << 138)-1)
generated.write_bytes(padded)
(evidence/('padded_'+filename)).write_bytes(padded)
record = dict(original_sha256=hashlib.sha256(original).hexdigest(),
              padded_sha256=hashlib.sha256(padded).hexdigest(), replacements=4,
              mux_input_bits=276, selected_bits=138, samples=len(samples)*2,
              padding_reference_checks_passed=True,
              note='Generated C++ only; no RTL, compiler kernel or expected output changed')
(evidence/'padding_proof.json').write_text(json.dumps(record, indent=2)+'\n')
print(json.dumps(record), flush=True)
