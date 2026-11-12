#!/usr/bin/env python3
"""Build the pinned native smoke tests inside a compute allocation."""

import argparse
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import shutil
import socket
import signal
import subprocess
import time


PROJECT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--work', type=Path, required=True)
    args = parser.parse_args()
    if socket.gethostname().split('.')[0] not in {f'c0{i}' for i in range(6)}:
        parser.error('run through Slurm on c00–c05')
    work = args.work.resolve()
    if not work.is_relative_to(Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')):
        parser.error('work directory must belong to this project in scratch')
    stamp = dt.datetime.now(dt.timezone.utc).strftime('%Y%m%dT%H%M%S%fZ')
    run_id = f'p0_{stamp}_{os.environ["SLURM_JOB_ID"]}'
    logs = PROJECT / 'experiments/runs/P0' / run_id
    logs.mkdir(parents=True)
    pin = subprocess.check_output(['git', '-C', str(PROJECT/'external/vortex'),
                                   'rev-parse', 'HEAD'], text=True).strip()
    manifest = {'run_id': run_id, 'phase': 'P0', 'host': socket.gethostname(),
                'job_id': os.environ['SLURM_JOB_ID'], 'work': str(work),
                'vortex_commit': pin, 'steps': []}

    def run(name, command, cwd, timeout=1800):
        started = time.monotonic()
        print(f'{name}: {command}', flush=True)
        entry = {'name': name, 'command': command, 'cwd': str(cwd),
                 'log': str(logs/f'{name}.log')}
        with Path(entry['log']).open('w') as out:
            try:
                process = subprocess.Popen(command, cwd=cwd, stdout=out,
                                           stderr=subprocess.STDOUT, start_new_session=True)
                process.wait(timeout=timeout)
                entry['returncode'] = process.returncode
                entry['status'] = 'PASS' if process.returncode == 0 else 'FAIL'
            except subprocess.TimeoutExpired:
                os.killpg(process.pid, signal.SIGKILL)
                process.wait()
                entry['returncode'] = None
                entry['status'] = 'TIMEOUT'
        entry['wall_time_seconds'] = time.monotonic() - started
        manifest['steps'].append(entry)
        (logs/'manifest.json').write_text(json.dumps(manifest, indent=2)+'\n')
        print(f'{name}: {entry["status"]}', flush=True)
        if entry['status'] != 'PASS':
            print(Path(entry['log']).read_text()[-6000:], flush=True)
            raise SystemExit(1)

    source = work/'vortex'
    source.mkdir(exist_ok=True)
    run('source_copy', ['rsync', '-a', '--exclude=.git',
                       str(PROJECT/'external/vortex')+'/', str(source)+'/'], work)
    tools = Path('/home/jameszhang23/CS254/vortex-tools')
    run('versions', ['bash', '-ec',
        'hostname; uname -a; python3 --version; "$CXX" --version; cmake --version; '
        f'{tools}/llvm-vortex/bin/clang --version; '
        f'{tools}/llvm-vortex/bin/llvm-config --version; '
        f'{tools}/riscv32-gnu-toolchain/bin/riscv32-unknown-elf-gcc --version'], work)
    run('third_party', ['make', '-C', str(source/'third_party')], work)
    variants = [
        ('ordinary', 'sgemm', '-n64', ''),
        ('tensor_dxa', 'sgemm_tcu_wg_dxa_mcast', '-m64 -n64 -k64',
         '-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE '
         '-DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'),
    ]
    for variant, app, options, configs in variants:
        build = work/f'build32_{variant}'
        build.mkdir(exist_ok=True)
        run(f'{variant}_configure', [str(source/'configure'), '--xlen=32',
                                    f'--tooldir={tools}'], build)
        run(f'{variant}_kernel_lib', ['make', '-C', 'sw/kernel', f'CONFIGS={configs}'], build)
        run(f'{variant}_stub', ['make', '-C', 'sw/runtime/stub'], build)
        run(f'{variant}_app', ['make', '-C', f'tests/regression/{app}',
                               f'CONFIGS={configs}'], build)
        run(f'{variant}_smoke', ['env', f'CONFIGS={configs}', './ci/blackbox.sh',
                                 '--driver=simx', f'--app={app}', f'--args={options}'], build)
        artifacts = logs/variant
        artifacts.mkdir()
        for filename in ['kernel.elf', 'kernel.dump', 'kernel.vxbin', 'config.stamp']:
            shutil.copy2(build/'tests/regression'/app/filename, artifacts/filename)
        config = {'variant': variant, 'vortex_commit': pin, 'xlen': 32,
                  'configs': configs, 'simulator': 'simx_timed',
                  'toml_sha256': hashlib.sha256((source/'VX_config.toml').read_bytes()).hexdigest()}
        config['hash'] = hashlib.sha256(json.dumps(config, sort_keys=True).encode()).hexdigest()
        (artifacts/'config.json').write_text(json.dumps(config, indent=2)+'\n')
    manifest['status'] = 'NATIVE_SMOKES_PASS'
    (logs/'manifest.json').write_text(json.dumps(manifest, indent=2)+'\n')


if __name__ == '__main__':
    main()
