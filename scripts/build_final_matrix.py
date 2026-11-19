#!/usr/bin/env python3
"""Freeze the selected policies and provenance for all45 final compiler cells."""
import hashlib
import json
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[1]


def main():
    gate = json.loads((PROJECT/'reports/optimization_next/R10/acceptance.json').read_text())
    if not gate['small_probe_accepted']:
        raise RuntimeError('R10 matched small probes must pass before freezing the final matrix')
    for phase in range(6, 10):
        assert json.loads((PROJECT/f'reports/optimization_next/R{phase}/acceptance.json').read_text())['accepted']
    submission = json.loads((PROJECT/'experiments/configs/R10_submission.json').read_text())
    probes = json.loads((PROJECT/'experiments/configs/R10.json').read_text())['cases']
    records = [json.loads(line) for line in (PROJECT/'experiments/results.jsonl').read_text().splitlines()]
    selected = [r for r in records if r.get('phase') == 'R10'
                and r['host_resources']['array_job_id'] == submission['candidate_array']
                and int(r['host_resources']['array_task_id']) % 2]
    assert len(selected) == 9 and all(r['status'] == 'PASS' for r in selected)
    specifications = {c['id']: c for name in ['gemm', 'attention']
                      for c in json.loads((PROJECT/f'benchmarks/cases/{name}.json').read_text())['cases']}
    cells = []
    case_ids = [f'gemm_{n}' for n in [64, 128, 256, 512, 1024]]
    case_ids += [f'attention_s{s}_d{d}' for s in [64, 128, 256, 512, 1024] for d in [64, 128]]
    for case in case_ids:
        shape = specifications[case]['shape']
        for tier in [1, 2, 3]:
            implementation = f'triton_t{tier}'
            profile = 'gemm_256' if case.startswith('gemm') else f"attention_s128_d{shape['D']}"
            if tier == 1 and case.startswith('attention'):
                profile = 'attention_s128_d128'
            policy = next(c for c in probes if c['case_id'] == profile
                          and c['implementation'] == implementation and c['label'] == 'candidate')
            row = next(r for r in selected if r['case_id'] == profile and r['implementation'] == implementation)
            arguments, tuning = policy['arguments'].copy(), row['tuning'].copy()
            if tier == 1 and case.startswith('attention') and shape['D'] == 64:
                arguments[arguments.index('--attention-bn')+1] = '32'
                arguments[arguments.index('--attention-bo')+1] = '64'
                tuning.update(attention_bn=32, attention_bo=64)
            cells.append(dict(case_id=case, implementation=implementation, label='final_selected',
                              shape=shape, arguments=arguments, tuning=tuning, profile_run_id=row['run_id']))
    assert len(cells) == 45
    hashes, origins = {}, {}
    for case in case_ids:
        candidates = [r for r in records if r.get('case_id') == case and r.get('pattern') == 'random'
                      and r.get('seed') == 0 and r.get('input_sha256')
                      and r.get('phase') in {'BASELINE20', 'BASELINE60', 'P6'}]
        assert candidates, case
        hashes[case] = candidates[0]['input_sha256']
        assert all(r['input_sha256'] == hashes[case] for r in candidates), case
        origins[case] = candidates[0]['run_id']
    digest = hashlib.sha256()
    for directory in ['baselines', 'benchmarks', 'backend', 'kernels']:
        for path in sorted((PROJECT/directory).rglob('*')):
            if path.is_file() and (path.suffix in {'.py', '.cpp', '.h', '.json'} or path.name == 'Makefile'):
                digest.update(str(path.relative_to(PROJECT)).encode())
                digest.update(path.read_bytes())
    output = PROJECT/'experiments/configs'
    manifest = output/'R10_final.json'
    registry = output/'R10_final_submission.json'
    if manifest.exists() or registry.exists():
        raise RuntimeError('an existing final matrix must be inspected before replacing it')
    manifest.write_text(json.dumps(dict(phase='R10', timeout_seconds=1200, cases=cells), indent=2)+'\n')
    registry.write_text(json.dumps(dict(source_sha256=digest.hexdigest(),
                        hw_config_hash=selected[0]['hw_config_hash'],
                        input_sha256=hashes, input_hash_origins=origins, arrays=[], submissions=[],
                        requested_cpus=8, memory='1G', expected_cells=45,
                        selected_probe_array=submission['candidate_array']), indent=2)+'\n')
    print(json.dumps(dict(cells=45, source_sha256=digest.hexdigest(), manifest=str(manifest))))


if __name__ == '__main__':
    main()
