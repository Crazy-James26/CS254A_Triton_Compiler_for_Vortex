import json
from pathlib import Path
import re
import sys

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from baselines.cpu.reference import make_inputs, gemm_reference
from baselines.cpu.correctness import compare
from benchmarks.run import run_process
from benchmarks.parse_perf import parse_measurement
import numpy as np


def main():
    work, logdir = map(Path, sys.argv[1:3])
    work.mkdir(parents=True, exist_ok=True)
    registry = json.loads((PROJECT/'experiments/configs/native_artifacts.json').read_text())
    artifact = registry['native_wgmma_dxa']
    directory = Path(artifact['directory'])
    inputs = make_inputs('gemm', dict(M=64, N=64, K=64))
    for name, array in inputs.items(): array.tofile(work/f'{name}.bin')
    command = [str(directory/artifact['executable']), str(directory/'kernel.vxbin'),
               str(work), str(work/'output.bin'), '64', '64', '64', '--counter-check']
    status, code, _ = run_process(command, work, logdir/'counter_contract.log', 30)
    assert (status, code) == ('OK', 0), (status, code)
    text = (logdir/'counter_contract.log').read_text()
    stages = [tuple(map(int, pair)) for pair in re.findall(r'STAGE main cycles=(\d+) total_cycles=(\d+)', text)]
    assert len(stages) == 2, stages
    first, second = stages
    assert 0.8 < second[0]/first[0] < 1.2, stages
    measurement = parse_measurement(text)
    assert measurement['device_cycles'] == first[0]+second[0] == second[1], (stages, measurement)
    actual = np.fromfile(work/'output.bin', dtype='<f4').reshape(64, 64)
    metrics = compare(actual, gemm_reference(inputs['a'], inputs['b']))
    assert metrics['passed'], metrics
    (logdir/'counter_contract.json').write_text(json.dumps(
        dict(status='PASS', command=command, stages=stages, measurement=measurement,
             correctness=metrics), indent=2)+'\n')


if __name__ == '__main__':
    main()
