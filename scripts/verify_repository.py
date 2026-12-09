#!/usr/bin/env python3
"""Check the delivered reports and frozen records without a device runtime."""

from collections import Counter
import csv
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.parse import unquote, urlsplit


ROOT = Path(__file__).resolve().parents[1]


def read_json(relative):
    return json.loads((ROOT / relative).read_text())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def check(condition, message):
    if not condition:
        raise ValueError(message)


def main():
    manifest = read_json('reports/optimization_next/final_manifest.json')
    summary = read_json('experiments/summaries/R6_R10_final.json')
    audit = read_json('reports/optimization_next/delivery_verification.json')
    check(not manifest['provisional'] and not summary['provisional'], 'provisional results')
    check(sha(ROOT / manifest['raw_snapshot']) == manifest['raw_snapshot_sha256']
          == summary['raw_snapshot_sha256'], 'raw snapshot hash mismatch')

    archive = manifest['source_archive']
    check(sha(ROOT / archive['path']) == archive['sha256'], 'frozen source archive changed')

    records = [json.loads(line) for line in (ROOT / manifest['raw_snapshot']).read_text().splitlines()
               if line.strip()]
    superseded = {r['supersedes_run_id'] for r in records if 'supersedes_run_id' in r}
    by_id = {r['run_id']: r for r in records if r['run_id'] not in superseded}
    rows = summary['rows']
    check(len(rows) == 75 and Counter(r['status'] for r in rows) == {'PASS': 66, 'TIMEOUT': 9},
          'unexpected combined coverage')
    check(len({(r['case_id'], r['implementation']) for r in rows}) == 75, 'duplicate cells')
    selected = [r for r in rows if r['source_kind'] == 'final R10 selection']
    check(len(selected) == 45, 'missing selected cells')
    for cell in selected:
        check(cell['status'] == 'PASS' and cell['verified'], f"unverified {cell['case_id']}")
        check(len(cell['run_ids']) == 1, 'unexpected final sample count')
        run = by_id[cell['run_ids'][0]]
        check(run['status'] == 'PASS' and run['correctness']['passed'], 'raw correctness mismatch')
        check(run['performance']['device_cycles'] == cell['device_cycles'], 'raw cycle mismatch')
        check(run['source_sha256'] == manifest['final_source_sha256'], 'run source mismatch')
    for cell in rows:
        if cell['status'] == 'TIMEOUT':
            check(cell['device_cycles'] is None and cell['requested_timeout_seconds'] == 3600,
                  'timeout converted into a performance measurement')

    with (ROOT / 'experiments/summaries/R6_R10_final.csv').open(newline='') as source:
        csv_rows = list(csv.DictReader(source))
    check(len(csv_rows) == 75, 'CSV coverage mismatch')
    csv_by_key = {(r['case_id'], r['implementation']): r for r in csv_rows}
    for cell in rows:
        other = csv_by_key[(cell['case_id'], cell['implementation'])]
        check(other['status'] == cell['status'], 'CSV status mismatch')
        if cell['status'] == 'PASS':
            check(float(other['device_cycles']) == cell['device_cycles'], 'CSV cycle mismatch')

    core = hashlib.sha256()
    for directory in ['baselines', 'benchmarks', 'backend', 'kernels']:
        for path in sorted((ROOT / directory).rglob('*')):
            if path.is_file() and (path.suffix in {'.py', '.cpp', '.h', '.json'} or path.name == 'Makefile'):
                core.update(str(path.relative_to(ROOT)).encode())
                core.update(path.read_bytes())
    core_unchanged = core.hexdigest() == manifest['final_source_sha256']
    # Later work (docs/reproduce_local.md) changes the core source. The archived
    # numbers still belong to the frozen source, so the mismatch is reported, not
    # hidden, and only tolerated on explicit request.
    check(core_unchanged or '--allow-changed-core' in sys.argv, 'measured core source changed')
    for entry in read_json('doc/source_manifest.json'):
        path = ROOT / entry['path']
        check(path.stat().st_size == entry['size_bytes'] and sha(path) == entry['sha256'],
              f'original document changed: {path.name}')
    for phase, expected in manifest['round_gates'].items():
        path = ROOT / f'reports/optimization_next/{phase}/acceptance.json'
        check(sha(path) == expected and json.loads(path.read_text())['accepted'], f'{phase} gate changed')
    check(audit['status'] == 'PASS' and audit['selected_verified'] == 45, 'delivery audit incomplete')

    checked_links = 0
    for relative in ['README.md', 'reports/experiment_report_zh.md', 'docs/repository_delivery.md']:
        path = ROOT / relative
        for target in re.findall(r'!?\[[^\]]*\]\(([^\n)]+)\)', path.read_text()):
            target = target.strip().strip('<>')
            url = urlsplit(target)
            if url.scheme or not url.path:
                continue
            check(not url.path.startswith('/'), f'nonportable link in {relative}: {target}')
            check((path.parent / unquote(url.path)).exists(), f'broken link in {relative}: {target}')
            checked_links += 1

    print(f'PASS: 75 cells (66 PASS / 9 TIMEOUT), 45 selected raw numerical/timing records; '
          f'{"core source and original documents unchanged" if core_unchanged else "original documents unchanged; CORE SOURCE DIFFERS from the measured source (--allow-changed-core)"}'
          f'; five round gates; {checked_links} relative links.')
    print('This is a repository consistency check; it does not execute a simulator.')


if __name__ == '__main__':
    main()
