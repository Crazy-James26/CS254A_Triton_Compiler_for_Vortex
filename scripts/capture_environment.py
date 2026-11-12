"""Record actual node tools and binaries without dumping the process environment."""
import hashlib
import json
import os
from pathlib import Path
import platform
import socket
import subprocess
import sys
import numpy
import triton

ROOT = Path(__file__).resolve().parents[1]
build = Path(os.environ['TRITON_VORTEX_BUILD'])
tools = Path('/home/jameszhang23/CS254/vortex-tools')
paths = [build/'sw/VX_config.h', build/'sw/VX_types.h', build/'sw/runtime/libsimx.so',
         build/'sw/runtime/libvortex-simx.so', tools/'llvm-vortex/bin/clang']
record = dict(node=socket.gethostname(), python=sys.version, numpy=numpy.__version__, triton=triton.__version__,
              platform=platform.platform(), build=str(build),
              cpu_model=next(line.split(':', 1)[1].strip() for line in Path('/proc/cpuinfo').read_text().splitlines()
                             if line.startswith('model name')),
              packages=subprocess.check_output([sys.executable, '-m', 'pip', 'freeze'], text=True).splitlines(),
              clang_version=subprocess.check_output([str(tools/'llvm-vortex/bin/clang'), '--version'], text=True),
              sha256={str(path): hashlib.sha256(path.read_bytes()).hexdigest() for path in paths})
destination = ROOT/'experiments/configs'/f'node-{socket.gethostname().split(".")[0]}.json'
destination.write_text(json.dumps(record, indent=2)+'\n')
print(destination)
