#!/usr/bin/env python3
"""Submit the frozen final matrix once, recording each allocation immediately."""
import json
from pathlib import Path
import subprocess

PROJECT = Path(__file__).resolve().parents[1]


def main():
    registry = PROJECT/'experiments/configs/R10_final_submission.json'
    data = json.loads(registry.read_text())
    if data['arrays']:
        raise RuntimeError('final allocations already exist; inspect them before any retry')
    gate = json.loads((PROJECT/'reports/optimization_next/R10/acceptance.json').read_text())
    assert gate['small_probe_accepted']
    manifest = PROJECT/'experiments/configs/R10_final.json'
    groups = [
        ('attention1024_d128', 'c04', [42, 43, 44], 3, 3600),
        ('attention1024_d64', 'c03', [39, 40, 41], 3, 3600),
        ('gemm1024', 'c02', [12, 13, 14], 3, 3600),
        ('attention512', 'c04', list(range(33, 39)), 6, 3600),
        ('small', 'c04', list(range(12))+list(range(15, 33)), 12, 1200),
    ]
    assert sorted(i for _, _, indices, _, _ in groups for i in indices) == list(range(45))
    for name, node, indices, concurrency, timeout in groups:
        time_limit = '01:05:00' if timeout == 3600 else '00:25:00'
        tasks = ','.join(map(str, indices))+f'%{concurrency}'
        command = ['sbatch', '--parsable', f'--nodelist={node}', f'--array={tasks}',
                   f'--time={time_limit}', str(PROJECT/'scripts/optimization_round.slurm'),
                   '--manifest', str(manifest), '--timeout', str(timeout)]
        job = subprocess.check_output(command, text=True).strip().split(';')[0]
        assert job.isdecimal(), job
        data['arrays'].append(job)
        data['submissions'].append(dict(name=name, node=node, array=job, indices=indices,
                                        concurrency=concurrency, timeout_seconds=timeout, command=command))
        registry.write_text(json.dumps(data, indent=2)+'\n')
        print(json.dumps(data['submissions'][-1]), flush=True)


if __name__ == '__main__':
    main()
