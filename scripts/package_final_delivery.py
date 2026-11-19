#!/usr/bin/env python3
"""Seal the measured source and add document/storage provenance to the manifest."""
import ast
import csv
import hashlib
import json
from pathlib import Path
import shutil
import tarfile

PROJECT = Path(__file__).resolve().parents[1]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    path = PROJECT/'reports/optimization_next/final_manifest.json'
    manifest = json.loads(path.read_text())
    verification = PROJECT/'reports/optimization_next/delivery_verification.json'
    audit = json.loads(verification.read_text())
    assert not manifest['provisional'] and audit['status'] == 'PASS'
    assert manifest['selected_complete'] == audit['selected_verified'] == 45
    assert manifest['combined_pass'] == 66 and manifest['combined_timeout'] == 9
    for node in ['c02', 'c03', 'c04']:
        storage = json.loads((PROJECT/f'reports/optimization_next/storage_{node}.json').read_text())
        assert storage['passed'] and not storage['retired_round_workspace_leftovers']
    chronology = PROJECT/'reports/optimization_next/baseline_before_R6_accounting.txt'
    rows = list(csv.DictReader(chronology.open(), delimiter='|'))
    baseline = [r['End'] for r in rows if r['JobID'].split('_')[0] in {'655278', '655301', '655311'}
                and r['State'] == 'COMPLETED']
    first = [r['Start'] for r in rows if r['JobID'].split('_')[0] in {'655683', '655689'}]
    assert baseline and first and max(baseline) <= min(first)
    suffixes = {'.py', '.cpp', '.h', '.json', '.md', '.toml', '.sh', '.slurm', '.txt', '.lock', '.pdf', '.mk'}
    files = set()
    for name in ['backend', 'baselines', 'benchmarks', 'kernels', 'scripts', 'tests/compiler', 'doc', 'docs', 'experiments/configs']:
        for source in (PROJECT/name).rglob('*'):
            if source.is_file() and not {'__pycache__', '.git'}.intersection(source.parts):
                if source.suffix in suffixes or source.name in {'Makefile', 'verilator_with_warnings'}:
                    files.add(source)
    files.update((PROJECT/'reports').rglob('*.py'))
    files.update(PROJECT/name for name in ['environment.lock', 'README.md', '.gitignore'] if (PROJECT/name).exists())
    digests = {str(source.relative_to(PROJECT)): sha(source) for source in sorted(files)}
    archive = PROJECT/'experiments/snapshots/R6_R10_delivery_source.tar.gz'
    if archive.exists():
        raise RuntimeError('source archive already sealed; inspect it before replacing evidence')
    for source in files:
        if source.suffix == '.py':
            ast.parse(source.read_text(), filename=str(source))
    with tarfile.open(archive, 'w:gz') as output:
        for source in sorted(files):
            output.add(source, arcname=str(source.relative_to(PROJECT)), recursive=False)
    with tarfile.open(archive) as packed:
        assert set(packed.getnames()) == set(digests)
        for name, digest in digests.items():
            assert hashlib.sha256(packed.extractfile(name).read()).hexdigest() == digest
    manifest['source_archive'] = dict(path=str(archive.relative_to(PROJECT)), sha256=sha(archive),
                                    files=digests, core_source_sha256=manifest['final_source_sha256'])
    manifest['baseline_before_R6'] = dict(last_baseline_end=max(baseline), first_R6_start=min(first), verified=True)
    extra = [verification, chronology, PROJECT/'reports/optimization_next/R10/accounting.txt',
             PROJECT/'README.md', PROJECT/'doc/optimization_goals_R6_R10.md', PROJECT/'doc/R10_goal.md',
             PROJECT/'doc/R11_proposed_goal.md', PROJECT/'doc/source_manifest.json',
             PROJECT/'reports/optimization_next/R10/findings.md', PROJECT/'reports/optimization_next/reproduction.md',
             PROJECT/'reports/optimization_next/final_report.md']
    extra += [PROJECT/f'reports/optimization_next/storage_{node}.json' for node in ['c02', 'c03', 'c04']]
    manifest['artifacts'].update({str(source.relative_to(PROJECT)): sha(source) for source in extra})
    path.write_text(json.dumps(manifest, indent=2)+'\n')
    snapshot = PROJECT/'experiments/snapshots/R10_v3'
    for source, name in [(PROJECT/'reports/optimization_next/R10/acceptance.json', 'final_acceptance.json'),
                         (verification, 'delivery_verification.json'),
                         (PROJECT/'experiments/configs/R10_final.json', 'R10_final.json'),
                         (PROJECT/'experiments/configs/R10_final_submission.json', 'R10_final_submission.json')]:
        shutil.copy2(source, snapshot/name)
    (snapshot/'README.md').write_text('''# R10v3 evidence

The original acceptance.json/report.md/results.jsonl preserve the small-probe
gate before the final matrix ran. final_acceptance.json and
delivery_verification.json record the completed45-cell gate. Source remained
frozen throughout. The full delivered source is ../R6_R10_delivery_source.tar.gz;
its byte manifest is in reports/optimization_next/final_manifest.json.
''')
    print(json.dumps(dict(source_files=len(files), source_archive=str(archive), sha256=sha(archive),
                         baseline_finished_before_R6=True, final_selected_verified=45,
                         combined_pass=66, retained_historical_timeouts=9)))


if __name__ == '__main__':
    main()
