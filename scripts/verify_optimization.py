#!/usr/bin/env python3
"""Audit final coverage, counter contracts, binary widths and archived evidence."""

import hashlib
import csv
from collections import Counter
import json
import math
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from backend.vortex.binary import wgmma_instructions
from verify_archive_storage import verify as verify_archives

directory = ROOT/'reports/optimization'
manifest = json.loads((directory/'evaluation.json').read_text())
assert not manifest['provisional'] and not manifest['missing']
assert manifest['raw_sha256'] == hashlib.sha256(Path(manifest['raw_path']).read_bytes()).hexdigest()
assert len(manifest['results']) == 40
evidence = []
with (directory/'coverage.csv').open() as stream:
    coverage = list(csv.DictReader(stream))
coverage_by_case = {(r['case_id'], r['implementation']): r for r in coverage}
assert len(coverage) == len(coverage_by_case) == 75
coverage_counts = Counter(r['status'] for r in coverage)
assert coverage_counts == {'PASS': 47, 'NOT_RUN': 14, 'TIMEOUT': 14}
for item in manifest['results']:
    row = item['representative']
    cell = coverage_by_case[(row['case_id'], row['implementation'])]
    assert cell['status'] == 'PASS' and float(cell['device_cycles']) == item['device_cycles']
    assert row['status'] == 'PASS' and row['correctness']['passed']
    assert row['simulator'] == 'simx_timed'
    assert row['performance']['device_cycles'] > 0
    assert row['performance']['simulator_wall_time_ms'] > 0
    for key in ['max_abs_error', 'nrmse']:
        assert math.isfinite(row['correctness'][key])
    shape = row['shape']
    if row['workload'] == 'gemm':
        n = int(row['case_id'].split('_')[1])
        assert shape == dict(M=n, N=n, K=n) and n <= 1024
    else:
        assert shape['B'] == 1 and shape['H'] == 8 and shape['D'] in {64, 128}
        assert shape['S'] in {64, 128, 256, 512, 1024} and shape['causal']
    log = Path(row['artifacts']['log'])
    assert log.is_file()
    entry = dict(case_id=row['case_id'], implementation=row['implementation'], run_id=row['run_id'])
    if row['implementation'].startswith('triton'):
        metrics = row['compiler_metrics']
        assert metrics['shared_bytes'] <= 16384
        assert row['performance']['tcu_retired_uops'] == metrics['expected_tcu_retired_uops']
        assert row['performance']['dxa_transfers'] == metrics['expected_dxa_transfers']
        elf = log.parent/'kernel.elf'
        encoded = wgmma_instructions(elf.read_bytes())
        assert encoded and all(w['input_format'] == 2 and w['output_format'] == 0 for w in encoded)
        if metrics.get('wgmma_formats'):
            widths = {0 if f['nrc'] == 8 else 2 for f in metrics['wgmma_formats']}
            assert {w['flags'] & 6 for w in encoded} == widths
        if row['implementation'] == 'triton_t3':
            assert metrics['pipelined_loops']
        cpp = next(log.parent.glob('*.vxcpp'))
        entry.update(elf_sha256=hashlib.sha256(elf.read_bytes()).hexdigest(),
                     cpp_sha256=hashlib.sha256(cpp.read_bytes()).hexdigest())
    evidence.append(entry)

old = json.loads((ROOT/'reports/evaluation_manifest.json').read_text())
with (directory/'ablations.csv').open() as stream:
    ablations = list(csv.DictReader(stream))
assert len(ablations) == 20
for bk in [32, 64, 128]:
    group = [r for r in ablations if r['figure'] == 'pipeline_tradeoff' and int(r['bk']) == bk]
    assert len(group) == 4
    assert len({r['tcu_retired_uops'] for r in group}) == 1
    assert len({r['dxa_transfers'] for r in group}) == 1
for implementation in ['triton_t2', 'triton_t3']:
    for dimension in [64, 128]:
        group = [r for r in ablations if r['figure'] == 'wgmma_width'
                 and r['case_id'] == f'attention_s128_d{dimension}' and r['implementation'] == implementation]
        assert {r['nrc'] for r in group} == {'8', '16'}
        assert len({r['tcu_retired_uops'] for r in group}) == 1
        assert len({r['dxa_transfers'] for r in group}) == 1
assert old['raw_results_sha256'] == hashlib.sha256((ROOT/'experiments/snapshots/P0_P6_results.jsonl').read_bytes()).hexdigest()
for entry in json.loads((ROOT/'doc/source_manifest.json').read_text()):
    target = ROOT/entry['path']
    assert hashlib.sha256(target.read_bytes()).hexdigest() == entry['sha256']
archive_check = verify_archives()
for name in ['gemm_cycles', 'attention_cycles', 'pipeline_tradeoff', 'wgmma_width']:
    for extension in ['png', 'pdf', 'svg']:
        assert (directory/f'figures/{name}.{extension}').stat().st_size > 1000
output = dict(status='PASS', selected_measurements=40, evidence=evidence,
              full_matrix=dict(cells=75, complete=47, not_run=14, historical_timeout=14),
              raw_sha256=manifest['raw_sha256'], figures=12,
              compressed_cache_archives=archive_check['compressed_archives'],
              original_cache_files=archive_check['original_tracked_files'],
              limits=['SimX only; no RTL/board validation', 'T1 1024 retains conservative synchronization'])
(directory/'verification.json').write_text(json.dumps(output, indent=2)+'\n')
print('PASS: 40 complete timed/numerical results, counter/binary contracts, 12 figures and original snapshot')
print('Full baseline matrix: 47/75 complete; 14 not run and 14 historical timeouts')
