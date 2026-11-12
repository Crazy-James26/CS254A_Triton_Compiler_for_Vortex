"""Run each device test in a fresh process: SimX teardown is not re-entrant."""
import argparse
import os
from pathlib import Path
import subprocess
import sys

parser = argparse.ArgumentParser()
parser.add_argument('phase', choices=['P2', 'P3', 'P4'])
args = parser.parse_args()
project = Path(__file__).resolve().parents[1]
module, cls, count = {'P2': ('test_end_to_end', 'EndToEnd', 7),
                      'P3': ('test_wgmma', 'Wgmma', 10),
                      'P4': ('test_dxa', 'Dxa', 12)}[args.phase]
sys.path.insert(0, str(project/'tests/compiler'))
tests = __import__(module).__dict__[cls]
names = sorted(name for name in dir(tests) if name.startswith('test_'))
assert len(names) == count
for name in names:
    print(f'Running {cls}.{name} in an isolated device process', flush=True)
    work = Path(os.environ['TRITON_VORTEX_WORK']).parent/'device-tests'/name
    work.mkdir(parents=True, exist_ok=True)
    completed = subprocess.run([sys.executable, str(project/'tests/compiler'/f'{module}.py'),
                                f'{cls}.{name}', '-v', '-f'], cwd=work, timeout=120)
    if completed.returncode:
        raise SystemExit(completed.returncode)
print(f'{len(names)} isolated device checks passed', flush=True)
