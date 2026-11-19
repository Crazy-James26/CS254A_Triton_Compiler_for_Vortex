#!/usr/bin/env python3
"""Preserve an interrupted allocation without inventing a numerical result."""
import hashlib
import csv
import json
from pathlib import Path
import shutil
import socket
import sys
import tarfile

from optimization_round import PROJECT
from record_p0 import append


def main():
    info = json.loads(Path(sys.argv[1]).read_text())
    phase, job, task = info['phase'], info['job_id'], info['task_id']
    assert phase in {f'R{i}' for i in range(6, 11)} and job.isdecimal() and task.isdecimal()
    assert socket.gethostname().split('.')[0] == info['node']
    # Accounting is available on the login host, not the compute node's localhost.
    with Path(info['accounting_file']).open() as stream:
        accounting = list(csv.DictReader(stream, delimiter='|'))
    terminal = next(row for row in accounting if row['JobID'] == f"{info['array_job_id']}_{task}")
    assert terminal['State'] == 'PREEMPTED' and terminal['NodeList'] == info['node']
    log = Path(info['scheduler_log']).read_text()
    assert f"JOB {job} ON {info['node']} CANCELLED" in log and 'DUE TO PREEMPTION' in log
    work = Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler')/f'{phase.lower()}-{job}-{task}'
    archive_dir = PROJECT/f'experiments/runs/{phase}/archive-{job}-{task}'
    cleanup_path = archive_dir/'cleanup.json'
    if cleanup_path.exists():
        cleanup = json.loads(cleanup_path.read_text())
        assert cleanup['cleaned'] and not work.exists()
        assert hashlib.sha256(Path(cleanup['archive']).read_bytes()).hexdigest() == cleanup['archive_sha256']
        print(job, 'already archived and retired')
        return
    invocation = json.loads((archive_dir/'invocation.json').read_text())
    assert invocation['scratch'] == str(work)
    directory = Path(info['metrics']).parent
    metrics = json.loads(Path(info['metrics']).read_text())
    assert str(work)+'/' in metrics['cache_directory']
    assert not (directory/'result.json').exists()
    profile = next(json.loads(line) for line in (PROJECT/'experiments/results.jsonl').read_text().splitlines()
                   if json.loads(line)['run_id'] == info['profile_run_id'])
    case_id = invocation['case']['case_id']
    case = next(c for c in json.loads((PROJECT/f"benchmarks/cases/{profile['workload']}.json").read_text())['cases']
                if c['id'] == case_id)
    inputs = {}
    case_dir = work/'cases'/directory.name
    for name in ['a', 'b'] if profile['workload'] == 'gemm' else ['q', 'k', 'v']:
        inputs[name] = hashlib.sha256((case_dir/f'{name}.bin').read_bytes()).hexdigest()
    record = dict(run_id=directory.name, phase=phase, case_id=case_id, workload=profile['workload'],
                  shape=case['shape'], implementation=profile['implementation'], status='PREEMPTED',
                  reason='scheduler preemption before the parent completed full-output verification',
                  node=info['node'], job_id=job, simulator='simx_timed', seed=profile['seed'], pattern=profile['pattern'],
                  requested_timeout_seconds=info['timeout_seconds'], source_sha256=info.get('source_sha256'),
                  source_snapshot=info.get('source_snapshot'),
                  source_note='parent record was not completed; no source hash inferred from a different compilation',
                  dtype=profile['dtype'], intermediate_precision=profile['intermediate_precision'],
                  vortex_commit=profile['vortex_commit'], triton_commit=profile['triton_commit'],
                  hw_config_hash=profile['hw_config_hash'], input_sha256=inputs,
                  tuning=info.get('tuning', profile['tuning']),
                  compiler_metrics=metrics, correctness=dict(passed=None, compared_elements=None),
                  host_resources=dict(array_job_id=info['array_job_id'], array_task_id=task,
                                      requested_cpus='8', requested_memory_mb='1024', affinity=None),
                  performance={name: None for name in ['device_cycles', 'retired_instructions', 'lsu_retired_traces',
                               'tcu_retired_uops', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes', 'simulator_wall_time_ms']},
                  artifacts=dict(log=str(directory/'run.log'), binary=str(directory/f"{profile['workload']}.vxbin"),
                                 scheduler_log=info['scheduler_log']))
    record['performance']['compile_time_ms'] = metrics['compile_time_ms']
    if (case_dir/'output.bin').exists():
        shutil.copy2(case_dir/'output.bin', directory/'unverified_output.bin')
        record['artifacts']['unverified_output'] = str(directory/'unverified_output.bin')
    (directory/'result.json').write_text(json.dumps(record, indent=2)+'\n')
    append([record])
    archive = archive_dir/'compilation.tar.gz'
    assert not archive.exists()
    with tarfile.open(archive, 'w:gz') as output:
        for name in ['compile', 'triton-cache']:
            output.add(work/name, arcname=name, filter=lambda entry: None if entry.name.endswith('.o') else entry)
    with tarfile.open(archive) as source:
        assert source.getnames()
    digest = hashlib.sha256(archive.read_bytes()).hexdigest()
    shutil.rmtree(work)
    cleanup_path.write_text(json.dumps(dict(source=str(work), archive=str(archive), archive_sha256=digest,
                            cleaned=True, runner_returncode=None, interruption='PREEMPTED'), indent=2)+'\n')
    print(record['run_id'], 'PREEMPTED retained; own compilation archived and scratch retired')


if __name__ == '__main__':
    main()
