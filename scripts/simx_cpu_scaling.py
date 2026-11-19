#!/usr/bin/env python3
"""Replay fixed device binaries while varying only host affinity and runtime."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import signal
import subprocess
import sys
import time
from types import SimpleNamespace

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
CASES = [
    'experiments/runs/R5/gemm_128_20261112T070112644060Z_ee5ac424',
    'experiments/runs/R5/attention_s64_d64_20261112T065727187149Z_57f607a8',
]


def worker(args):
    import numpy as np
    from backend.vortex.backend.driver import VortexDriver
    from baselines.cpu.reference import make_inputs, gemm_reference, attention_reference
    from baselines.cpu.correctness import compare
    os.sched_setaffinity(0, set(map(int, args.cpus.split(','))))
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'cpu-check-{os.environ["SLURM_JOB_ID"]}'/args.output.stem
    work.mkdir(parents=True, exist_ok=True)
    os.chdir(work)
    os.environ['TRITON_VORTEX_EVENT_TIMEOUT_NS'] = str((1 << 64)-1)
    os.environ['TRITON_VORTEX_BUILD'] = str(args.build)
    os.environ['LD_LIBRARY_PATH'] = str(args.build/'sw/runtime')+':'+os.environ.get('LD_LIBRARY_PATH', '')
    directory = PROJECT/CASES[args.case]
    row = json.loads((directory/'result.json').read_text())
    shape, workload = row['shape'], row['workload']
    inputs = make_inputs(workload, shape)
    if workload == 'gemm':
        a, b = inputs['a'], inputs['b']
        output = np.full((shape['M'], shape['N']), np.nan, dtype='<f4')
        grid = ((shape['M']+15)//16, (shape['N']+7)//8)
        arguments = [a, b, output, shape['M'], shape['N'], shape['K']]
        reference = gemm_reference(a, b)
    else:
        output = np.full(inputs['q'].shape, np.nan, dtype='<f4')
        tile = row['compiler_metrics']['tile']
        grid = ((shape['S']+tile['BM']-1)//tile['BM'], shape['B']*shape['H'],
                (shape['D']+tile['BO']-1)//tile['BO'])
        arguments = [inputs['q'], inputs['k'], inputs['v'], output]
        reference = attention_reference(*arguments[:3])
    binary = directory/f'{workload}.vxbin'
    compiled = SimpleNamespace(kernel=binary.read_bytes(), metadata=SimpleNamespace(
        **json.loads((directory/'compiled_metadata.json').read_text())))
    usage = resource.getrusage(resource.RUSAGE_SELF)
    started = time.monotonic()
    metrics = VortexDriver().launch(compiled, grid, arguments)
    wall = time.monotonic()-started
    after = resource.getrusage(resource.RUSAGE_SELF)
    result = dict(case_id=row['case_id'], affinity=sorted(os.sched_getaffinity(0)),
                  wall_seconds=wall, cpu_seconds=after.ru_utime+after.ru_stime-usage.ru_utime-usage.ru_stime,
                  max_rss_kib=after.ru_maxrss, performance=metrics,
                  loaded_simx_libraries=sorted({line.split()[-1] for line in Path('/proc/self/maps').read_text().splitlines() if 'libsimx.so' in line or 'libvortex-simx.so' in line}),
                  binary_sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),
                  output_sha256=hashlib.sha256(output.tobytes()).hexdigest(),
                  correctness=compare(output, reference))
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    if not result['correctness']['passed']:
        raise RuntimeError('CPU reference mismatch')


def controller(args):
    args.output.mkdir(parents=True, exist_ok=True)
    # Pick separate physical cores, keeping the smallest topology group first.
    topology = {}
    for cpu in sorted(os.sched_getaffinity(0)):
        base = Path(f'/sys/devices/system/cpu/cpu{cpu}/topology')
        key = tuple((base/name).read_text().strip() for name in ['physical_package_id', 'core_id'])
        topology.setdefault(key, cpu)
    cores = list(topology.values())[:8]
    if len(cores) != 8:
        raise RuntimeError(f'need eight physical cores, got {cores}')
    (args.output/'host.json').write_text(json.dumps(dict(
        job_id=os.environ.get('SLURM_JOB_ID'), hostname=os.uname().nodename,
        allowed_cpus=sorted(os.sched_getaffinity(0)), physical_cores=cores,
        cpuinfo=Path('/proc/cpuinfo').read_text(),
        build=str(args.build)), indent=2)+'\n')
    modes = [1, 2, 4, 8] if args.label == 'current' else [2, 4, 8]
    for repeat in range(3):
        order = modes if repeat % 2 == 0 else list(reversed(modes))
        for case in range(len(CASES)):
            for count in order:
                stem = args.output/f'{args.label}-case{case}-cpu{count}-r{repeat}'
                command = [sys.executable, __file__, '--worker', '--build', str(args.build),
                           '--case', str(case), '--cpus', ','.join(map(str, cores[:count])),
                           '--output', str(stem.with_suffix('.json'))]
                started = time.monotonic()
                with stem.with_suffix('.log').open('w') as log:
                    process = subprocess.Popen(command, stdout=log, stderr=subprocess.STDOUT,
                                               start_new_session=True)
                    try:
                        code = process.wait(timeout=120)
                    except subprocess.TimeoutExpired:
                        os.killpg(process.pid, signal.SIGKILL)
                        process.wait()
                        code = 'TIMEOUT'
                summary = dict(label=args.label, case=case, cpus=count, repeat=repeat,
                               returncode=code, process_wall_seconds=time.monotonic()-started)
                with (args.output/'trials.jsonl').open('a') as file:
                    file.write(json.dumps(summary)+'\n')
                print(summary, flush=True)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--worker', action='store_true')
    parser.add_argument('--build', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--label', default='current')
    parser.add_argument('--case', type=int)
    parser.add_argument('--cpus')
    args = parser.parse_args()
    if args.worker and os.environ.get('SIMX_SCALING_BUILD') != str(args.build):
        # dlopen uses the loader search path established at process startup.
        env = os.environ.copy()
        env.update(SIMX_SCALING_BUILD=str(args.build), TRITON_VORTEX_BUILD=str(args.build),
                   LD_LIBRARY_PATH=str(args.build/'sw/runtime')+':'+env.get('LD_LIBRARY_PATH', ''))
        os.execve(sys.executable, [sys.executable, __file__, *sys.argv[1:]], env)
    worker(args) if args.worker else controller(args)


if __name__ == '__main__':
    main()
