#!/usr/bin/env python3
"""Audit measured round gates, complete outputs, encodings and delivered files."""
import argparse
import ast
import hashlib
import json
import math
from pathlib import Path
import re
import statistics
import struct
import subprocess
import sys
import xml.etree.ElementTree as ET

import numpy as np

from report_r7 import archived

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records
from baselines.cpu.reference import make_inputs
from backend.vortex.binary import wgmma_instructions


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def round_gates(records, draft):
    by_id = {r['run_id']: r for r in records}
    evidence = {}
    for number in range(6, 11):
        phase = f'R{number}'
        gate = json.loads((PROJECT/f'reports/optimization_next/{phase}/acceptance.json').read_text())
        assert gate['accepted'] or draft and number == 10 and gate['small_probe_accepted']
        assert gate['correctness_passed'] and gate['matched_controls_and_work_valid']
        submission = json.loads((PROJECT/f'experiments/configs/{phase}_submission.json').read_text())
        controls = json.loads((PROJECT/f'experiments/configs/{phase}_controls.json').read_text())['cases']
        gemm, rest, attention = [], [], None
        for pair in gate['comparisons']:
            assert pair['complete']
            before, after = by_id[pair['control_run_id']], by_id[pair['candidate_run_id']]
            assert before['status'] == after['status'] == 'PASS'
            for row in [before, after]:
                assert row['correctness']['passed'] and row['simulator'] == 'simx_timed'
                assert row['host_resources']['requested_cpus'] == '8'
                assert row['compiler_metrics']['shared_bytes'] <= 16384 and archived(row, phase)
            for field in ['input_sha256', 'hw_config_hash', 'dtype', 'shape', 'intermediate_precision']:
                assert before[field] == after[field]
            frozen = next(c for c in controls if (c['case_id'], c['implementation']) ==
                          (pair['case_id'], pair['implementation']))
            assert sha(Path(before['artifacts']['binary'])) == frozen['baseline_binary_sha256']
            old, new = before['performance'], after['performance']
            assert old['device_cycles'] == frozen['baseline_cycles'] == pair['control_cycles']
            assert new['device_cycles'] == pair['candidate_cycles']
            target9 = number == 9 and (pair['case_id'], pair['implementation']) == ('attention_s128_d128', 'triton_t3')
            if target9:
                assert new['tcu_retired_uops'] == 1179648 and new['dxa_transfers'] == 1152
                assert after['compiler_metrics']['tile']['BO'] == 128
                loop, = after['compiler_metrics']['pipelined_loops']
                assert loop['slots'] == [0] and (loop['prefetch_barrier'], loop['serial_barrier']) == (1, 2)
            else:
                for field in ['tcu_retired_uops', 'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes']:
                    assert old[field] == new[field]
            ratio = new['device_cycles']/old['device_cycles']
            if number in {6, 7, 10} and pair['implementation'] == 'triton_t1' and pair['case_id'].startswith('gemm'):
                gemm.append(ratio)
            elif ((number == 8 and pair['implementation'] == 'triton_t2') or target9 or
                  (number == 10 and pair['implementation'] == 'triton_t1')) and pair['case_id'] == 'attention_s128_d128':
                attention = ratio
            else:
                rest.append(ratio)
        assert max(rest) <= 1.05
        if number in {6, 7, 10}:
            assert len(gemm) == 2 and math.sqrt(math.prod(gemm)) <= {6: .85, 7: .80, 10: .90}[number]
        if number in {8, 9, 10}:
            assert attention is not None and attention <= {8: .90, 9: .75, 10: .85}[number]
        directory = PROJECT/f"experiments/runs/{phase}_CHECK/suite-{submission['correctness_job']}"
        suite = json.loads((directory/'suite.json').read_text())
        checks = [r for r in records if r.get('phase') == phase+'_CHECK'
                  and r.get('job_id') == submission['correctness_job']]
        assert suite['complete'] and suite['passed']
        assert len(checks) == len(suite['expected_checks']) == len(suite['executed'])
        assert all(r['status'] == 'PASS' for r in checks)
        cleanup = json.loads((directory/'cleanup.json').read_text())
        assert cleanup['cleaned'] and cleanup['runner_returncode'] == 0
        assert sha(Path(cleanup['archive'])) == cleanup['archive_sha256']
        evidence[phase] = dict(pairs=len(gate['comparisons']), correctness_checks=len(checks),
                               gemm_ratios=gemm, attention_ratio=attention, maximum_other_ratio=max(rest))
    return evidence


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--draft', action='store_true')
    args = parser.parse_args()
    manifest = json.loads((PROJECT/'reports/optimization_next/final_manifest.json').read_text())
    assert args.draft or not manifest['provisional']
    raw = PROJECT/manifest['raw_snapshot']
    assert sha(raw) == manifest['raw_snapshot_sha256']
    records = load_records(raw)
    by_id = {r['run_id']: r for r in records}
    registry = json.loads((PROJECT/'experiments/configs/R10_final_submission.json').read_text())
    cases = json.loads((PROJECT/'experiments/configs/R10_final.json').read_text())['cases']
    summary = json.loads((PROJECT/'experiments/summaries/R6_R10_final.json').read_text())
    assert summary['raw_snapshot_sha256'] == manifest['raw_snapshot_sha256'] and len(summary['rows']) == 75
    core = hashlib.sha256()
    for directory in ['baselines', 'benchmarks', 'backend', 'kernels']:
        for path in sorted((PROJECT/directory).rglob('*')):
            if path.is_file() and (path.suffix in {'.py', '.cpp', '.h', '.json'} or path.name == 'Makefile'):
                core.update(str(path.relative_to(PROJECT)).encode())
                core.update(path.read_bytes())
    assert core.hexdigest() == registry['source_sha256'] == manifest['final_source_sha256']
    rounds = round_gates(records, args.draft)
    selected = [r for r in summary['rows'] if r['source_kind'] == 'final R10 selection']
    assert len(selected) == 45 and all('2048' not in r['case_id'] for r in selected)
    checked, pending = [], []
    inputs_checked = set()
    for cell in selected:
        if cell['status'] != 'PASS':
            pending.append((cell['case_id'], cell['implementation'], cell['status']))
            continue
        run, = cell['run_ids']
        row = by_id[run]
        policy = next(c for c in cases if (c['case_id'], c['implementation']) == (row['case_id'], row['implementation']))
        assert row['source_sha256'] == registry['source_sha256'] and row['tuning'] == policy['tuning']
        assert row['shape'] == policy['shape'] and row['correctness']['passed']
        assert row['input_sha256'] == registry['input_sha256'][row['case_id']]
        assert row['hw_config_hash'] == registry['hw_config_hash'] and row['simulator'] == 'simx_timed'
        assert row['vortex_commit'] == registry['vortex_commit'] and row['triton_commit'] == registry['triton_commit']
        if row['case_id'] not in inputs_checked:
            inputs = make_inputs(row['workload'], row['shape'], seed=0, pattern='random')
            assert {name: hashlib.sha256(value.tobytes()).hexdigest() for name, value in inputs.items()} == row['input_sha256']
            inputs_checked.add(row['case_id'])
        shape, tile = row['shape'], row['compiler_metrics']['tile']
        if row['workload'] == 'gemm':
            assert tile == dict(BM=16, BN=8, BK=64)
            blocks = ((shape['M']+15)//16)*((shape['N']+7)//8)*((shape['K']+63)//64)
            uops = blocks*64*8
            dma = blocks*2 if row['implementation'] != 'triton_t1' else 0
            output = [shape['M'], shape['N']]
        else:
            assert tile['BM'] == 16 and row['tuning']['attention_layout'] == 'k_major'
            q = (shape['S']+15)//16
            key_blocks = sum((min((i+1)*16, shape['S'])+tile['BN']-1)//tile['BN'] for i in range(q))
            launches = shape['B']*shape['H']*((shape['D']+tile['BO']-1)//tile['BO'])
            # With16 output rows, one key tile retires BN*(D+BO) FP16 tensor micro-ops.
            uops = launches*key_blocks*tile['BN']*(shape['D']+tile['BO'])
            dma = (0 if row['implementation'] == 'triton_t1' else
                   launches*(key_blocks*2+(0 if row['tuning']['stream_outer_a'] else q)))
            output = [shape[n] for n in ['B', 'H', 'S', 'D']]
        assert row['correctness']['output_shape'] == output
        assert row['correctness']['compared_elements'] == math.prod(output)
        assert row['correctness']['reference_dtype'] == 'float64'
        assert row['correctness']['atol'] == row['correctness']['rtol'] == .003
        assert row['performance']['tcu_retired_uops'] == uops
        assert row['performance']['dxa_transfers'] == dma
        assert row['performance']['device_cycles'] == cell['device_cycles'] > 0
        assert row['compiler_metrics']['shared_bytes'] <= 16384
        assert row['host_resources']['requested_cpus'] == '8' and archived(row, 'R10')
        elf = Path(row['artifacts']['binary']).with_name('kernel.elf')
        encoded = wgmma_instructions(elf.read_bytes())
        assert encoded and all(w['input_format'] == 2 and w['output_format'] == 0 for w in encoded)
        expected_formats = {0 if f['nrc'] == 8 else 2 for f in row['compiler_metrics']['wgmma_formats']}
        assert {w['flags'] & 6 for w in encoded} == expected_formats
        checked.append(run)
    assert args.draft or len(checked) == 45 and not pending
    assert summary['repeat_validation']['passed'] and manifest['repeat_validation']['passed']
    for proof in manifest['repeat_validation']['cases']:
        found = [by_id[run] for run in proof['run_ids']]
        measured = [r for r in found if not r['warmup']]
        assert len(found) == 4 and len(measured) == 3 and all(r['status'] == 'PASS' for r in found)
        assert len({r['performance']['device_cycles'] for r in measured}) == 1
        assert all(archived(r, 'R10') for r in found)
    for path, digest in manifest['artifacts'].items():
        assert sha(PROJECT/path) == digest, path
    for paths in manifest['selected_code_artifacts'].values():
        for path, digest in paths.items():
            assert sha(PROJECT/path) == digest, path
    assert len(manifest['figures']) == 24
    for name, digest in manifest['figures'].items():
        path = PROJECT/name
        assert sha(path) == digest
        if path.suffix == '.png':
            content = path.read_bytes()
            assert content[:8] == b'\x89PNG\r\n\x1a\n'
            width, height = struct.unpack('>II', content[16:24])
            assert width > 500 and height > 200
        elif path.suffix == '.pdf':
            assert path.read_bytes().startswith(b'%PDF-')
        else:
            ET.parse(path)
    for entry in json.loads((PROJECT/'doc/source_manifest.json').read_text()):
        assert sha(PROJECT/entry['path']) == entry['sha256']
        assert (PROJECT/entry['path']).stat().st_size == entry['size_bytes']
    attachments = [('doc/Triton_Compiler_for_Vortex_Proposal.pdf', '/home/jameszhang23/.codex/attachments/a07b7875-fd2e-4aa4-ae18-56e4d0ec3678/Triton_Compiler_for_Vortex_Proposal.pdf'),
                   ('doc/Triton Compiler for Vortex Implementation Plan.md', '/home/jameszhang23/.codex/attachments/3ebd38f7-fb64-4d64-a1e8-75ff658a13a2/Pasted text.txt')]
    for target, original in attachments:
        assert (PROJECT/target).read_bytes() == Path(original).read_bytes()
    for directory in ['backend', 'baselines', 'benchmarks', 'kernels', 'scripts', 'tests', 'reports']:
        for path in (PROJECT/directory).rglob('*.py'):
            ast.parse(path.read_text(), filename=str(path))
    for path in (PROJECT/'scripts').iterdir():
        if path.suffix in {'.slurm', '.sh'}:
            subprocess.run(['bash', '-n', str(path)], check=True)
    document = PROJECT/('reports/optimization_next/progress_report.md' if args.draft else 'reports/final_report.md')
    for target in re.findall(r'\]\(([^)]+)\)', document.read_text()):
        if not target.startswith(('https:', 'http:', '#')):
            assert (document.parent/target.split('#')[0]).exists(), target
    result = dict(status='PARTIAL' if pending else 'PASS', selected_verified=len(checked), selected_expected=45,
                  pending=pending, round_evidence=rounds, key_repeat_groups=6, figures=8, formats=3,
                  original_documents_byte_identical=True, core_source_frozen=True,
                  independent_input_hashes_checked=len(inputs_checked), independent_tensor_dma_counts=True)
    path = PROJECT/f"reports/optimization_next/{'delivery_preflight' if args.draft else 'delivery_verification'}.json"
    path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
