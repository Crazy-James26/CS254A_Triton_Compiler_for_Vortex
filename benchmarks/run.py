#!/usr/bin/env python3
"""Execute fixed cases, preserving timeouts and numerical failures as records."""

import argparse
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import signal
import socket
import subprocess
import sys
import time
import uuid

import numpy as np

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
sys.path.insert(0, str(PROJECT/'scripts'))
from baselines.cpu.reference import make_inputs, gemm_reference, attention_reference
from baselines.cpu.correctness import compare
from benchmarks.parse_perf import parse_measurement
from record_p0 import append


def source_hash():
    digest = hashlib.sha256()
    for directory in ['baselines', 'benchmarks']:
        for path in sorted((PROJECT/directory).rglob('*')):
            if path.is_file() and (path.suffix in {'.py', '.cpp', '.h', '.json'} or path.name == 'Makefile'):
                digest.update(str(path.relative_to(PROJECT)).encode())
                digest.update(path.read_bytes())
    return digest.hexdigest()


def run_process(command, cwd, log, timeout):
    started = time.monotonic()
    with log.open('w') as output:
        process = subprocess.Popen(command, cwd=cwd, stdout=output,
                                   stderr=subprocess.STDOUT, start_new_session=True)
        try:
            code = process.wait(timeout=timeout)
            status = 'OK' if code == 0 else 'FAIL'
        except subprocess.TimeoutExpired:
            os.killpg(process.pid, signal.SIGKILL)
            process.wait()
            code, status = None, 'TIMEOUT'
    return status, code, (time.monotonic()-started)*1000


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--build', type=Path, required=True)
    parser.add_argument('--scratch', type=Path, required=True)
    parser.add_argument('--case', action='append')
    parser.add_argument('--pattern', default='random', choices=['random', 'zeros', 'structured', 'constant'])
    parser.add_argument('--seed', type=int, default=0)
    parser.add_argument('--timeout', type=float, default=180)
    parser.add_argument('--repeats', type=int, default=1)
    parser.add_argument('--warmup', type=int, default=0)
    parser.add_argument('--resume', action='store_true')
    args = parser.parse_args()
    node = socket.gethostname().split('.')[0]
    if node not in {f'c0{i}' for i in range(6)}:
        parser.error('benchmark execution requires c00–c05')
    scratch = args.scratch.resolve()
    if not scratch.is_relative_to(Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')):
        parser.error('scratch must be a directory owned by this project')
    if args.timeout <= 0 or args.repeats < 1 or args.warmup < 0:
        parser.error('invalid timeout/repetition count')
    scratch.mkdir(parents=True, exist_ok=True)
    lock = json.loads((PROJECT/'environment.lock').read_text())
    hardware = json.loads((PROJECT/'experiments/configs/vortex.json').read_text())
    hardware_hash = hardware['variants']['tensor_dxa']['sha256']
    revision = subprocess.check_output(['git', '-C', str(PROJECT), 'rev-parse', 'HEAD'], text=True).strip()
    digest = source_hash()
    cases = []
    for name in ['gemm', 'attention']:
        cases.extend(json.loads((PROJECT/f'benchmarks/cases/{name}.json').read_text())['cases'])
    selected = set(args.case or [c['id'] for c in cases])
    if selected - {c['id'] for c in cases}:
        parser.error('unknown case: '+str(selected - {c['id'] for c in cases}))
    previous = []
    results_path = PROJECT/'experiments/results.jsonl'
    if results_path.exists():
        previous = [json.loads(line) for line in results_path.read_text().splitlines()]
    for case in cases:
        if case['id'] not in selected:
            continue
        for repeat in range(-args.warmup, args.repeats):
            key = json.dumps([case['id'], args.pattern, args.seed, repeat, hardware_hash, digest])
            if args.resume and any(r.get('resume_key') == key and r['status'] in {'PASS', 'UNSUPPORTED'}
                                   for r in previous):
                continue
            stamp = dt.datetime.now(dt.timezone.utc).strftime('%Y%m%dT%H%M%S%fZ')
            run_id = f'{case["id"]}_{stamp}_{uuid.uuid4().hex[:8]}'
            logs = PROJECT/'experiments/runs/P1'/run_id
            logs.mkdir(parents=True)
            work = scratch/run_id
            work.mkdir()
            workload, shape = case['workload'], case['shape']
            binary_dir = args.build/'tests/regression'/f'project_{workload}'
            record = {'run_id': run_id, 'phase': 'P1', 'case_id': case['id'],
                'workload': workload, 'shape': shape, 'dtype': 'fp16_accfp32',
                'implementation': 'native_wgmma_dxa' if workload == 'gemm' else 'native_unfused',
                'seed': args.seed, 'pattern': args.pattern, 'repeat': repeat, 'warmup': repeat < 0,
                'simulator': 'simx_timed', 'vortex_commit': lock['vortex']['commit'],
                'triton_commit': lock['triton']['commit'], 'backend_commit': revision,
                'source_sha256': digest, 'hw_config_hash': hardware_hash,
                'node': node, 'job_id': os.environ.get('SLURM_JOB_ID'), 'resume_key': key,
                'status': 'NOT_RUN', 'correctness': {'max_abs_error': None, 'max_rel_error': None, 'nrmse': None},
                'performance': {'device_cycles': None, 'retired_instructions': None,
                                'tcu_utilization': None, 'dxa_utilization': None,
                                'compile_time_ms': None, 'simulator_wall_time_ms': None},
                'artifacts': {'log': str(logs/'run.log'), 'binary': str(binary_dir/'kernel.vxbin')}}
            try:
                if workload == 'gemm' and (shape['M'] % 64 or shape['N'] % 8 or shape['K'] % 8):
                    record.update(status='UNSUPPORTED', reason='upstream multicast requires M%64=N%8=K%8=0')
                else:
                    inputs = make_inputs(workload, shape, args.seed, args.pattern)
                    for name, values in inputs.items():
                        values.tofile(work/f'{name}.bin')
                    reference_start = time.monotonic()
                    reference = (gemm_reference(inputs['a'], inputs['b']) if workload == 'gemm'
                                 else attention_reference(inputs['q'], inputs['k'], inputs['v']))
                    record['reference_wall_time_ms'] = (time.monotonic()-reference_start)*1000
                    dims = [shape[k] for k in (['M', 'N', 'K'] if workload == 'gemm' else ['B', 'H', 'S', 'D'])]
                    command = [str(binary_dir/f'native_{workload}'), str(binary_dir/'kernel.vxbin'),
                               str(work), str(work/'output.bin'), *map(str, dims)]
                    record['command'], record['cwd'] = command, str(work)
                    record['binary_sha256'] = {name: hashlib.sha256((binary_dir/name).read_bytes()).hexdigest()
                                               for name in [f'native_{workload}', 'kernel.vxbin']}
                    state, code, wall = run_process(command, work, logs/'run.log', args.timeout)
                    record['returncode'] = code
                    record['performance']['simulator_wall_time_ms'] = wall
                    if state != 'OK':
                        record.update(status=state, reason='native process timed out' if state == 'TIMEOUT' else 'native process failed; see log')
                    else:
                        actual = np.fromfile(work/'output.bin', dtype='<f4').reshape(reference.shape)
                        metrics = compare(actual, reference)
                        record['correctness'] = metrics
                        record['performance'].update(parse_measurement((logs/'run.log').read_text()))
                        record['status'] = 'PASS' if metrics['passed'] else 'FAIL'
                        if not metrics['passed']:
                            np.savez_compressed(logs/'failure.npz', **inputs, actual=actual, reference=reference)
                            record['artifacts']['failure'] = str(logs/'failure.npz')
                    record['input_sha256'] = {name: hashlib.sha256(value.tobytes()).hexdigest()
                                               for name, value in inputs.items()}
            except Exception as error:
                record.update(status='FAIL', reason=f'{type(error).__name__}: {error}')
                (logs/'exception.txt').write_text(record['reason']+'\n')
            (logs/'result.json').write_text(json.dumps(record, indent=2)+'\n')
            append([record])
            print(f'{run_id}: {record["status"]}', flush=True)
            # Inputs are deterministic; retain failure evidence, discard disposable I/O.
            for path in work.glob('*.bin'):
                path.unlink()
            if not any(work.iterdir()):
                work.rmdir()


if __name__ == '__main__':
    main()
