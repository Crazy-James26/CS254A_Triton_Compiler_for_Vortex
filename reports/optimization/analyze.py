#!/usr/bin/env python3
"""Resolve verified optimization results without replacing missing measurements."""

import argparse
import csv
import hashlib
import json
from pathlib import Path
import statistics
import sys
import tempfile

PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records


def choose(records, case, implementation, phase=None, **tuning):
    matches = [r for r in records if r.get('case_id') == case
               and r['implementation'] == implementation and r['status'] == 'PASS'
               and r.get('simulator') == 'simx_timed'
               and r.get('performance', {}).get('device_cycles', 0) > 0
               and not r.get('warmup', False) and r.get('seed') == 0
               and r.get('pattern') == 'random'
               and (phase is None or r.get('phase') == phase)
               and all(r.get('tuning', {}).get(k, 8 if k == 'wgmma_nrc' else False) == v
                       for k, v in tuning.items())]
    if not matches:
        return None
    cycles = statistics.median(r['performance']['device_cycles'] for r in matches)
    row = min(matches, key=lambda r: abs(r['performance']['device_cycles']-cycles))
    return dict(case_id=case, implementation=implementation, device_cycles=cycles,
                min_cycles=min(r['performance']['device_cycles'] for r in matches),
                max_cycles=max(r['performance']['device_cycles'] for r in matches),
                samples=len(matches), run_ids=[r['run_id'] for r in matches],
                representative=row)


def resolve(records):
    results, missing = [], []
    for n in [64, 128, 256, 512, 1024]:
        for implementation in ['native_wgmma_dxa', 'triton_t1', 'triton_t2', 'triton_t3']:
            phase = None
            tuning = {}
            if implementation == 'native_wgmma_dxa':
                phase = 'R2' if n == 1024 else 'P6'
            elif implementation == 'triton_t1':
                phase = 'R2' if n == 1024 else ('R4' if n in {64, 256} else 'R5')
                tuning = dict(gemm_bk=16 if n == 64 else 64,
                              reuse_local_buffers=True, pack_dot_b=True,
                              relax_readonly_sync=n != 1024)
            elif implementation == 'triton_t2':
                phase = 'R2' if n in {64, 256, 1024} else 'R5'
                tuning = dict(gemm_bk=64, reuse_local_buffers=True, relax_readonly_sync=False)
            else:
                phase = 'R4' if n in {64, 256} else 'R5'
                tuning = dict(gemm_bk=32 if n == 64 else 64,
                              reuse_local_buffers=True, relax_readonly_sync=True)
            case = f'gemm_{n}'
            row = choose(records, case, implementation, phase, **tuning)
            if row is None: missing.append(f'{case}/{implementation}')
            else: results.append(row)
    frozen = json.loads((PROJECT/'reports/optimization/R5_selection.json').read_text())
    for selection in frozen['selections']:
        implementation, dimension = selection['implementation'], selection['dimension']
        tuning = selection['tuning'].copy()
        tuning.setdefault('wgmma_nrc', 8)
        for sequence in [64, 128, 256, 512, 1024]:
            case = f'attention_s{sequence}_d{dimension}'
            rows = [r for r in records if r.get('phase') in {'R4', 'R5'}]
            row = choose(rows, case, implementation, **tuning)
            if row is None: missing.append(f'{case}/{implementation}')
            else: results.append(row)
    return results, missing


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--partial', action='store_true')
    mode.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    raw = PROJECT/'experiments/snapshots/R1_R5_results.jsonl'
    if not raw.exists(): raw = PROJECT/'experiments/results.jsonl'
    records = load_records(raw)
    results, missing = resolve(records)
    print(f'{len(results)}/40 selected measurements ready; {len(missing)} missing')
    for name in missing: print('  '+name)
    if missing and not args.partial:
        raise SystemExit('incomplete coverage; no final artifacts written')
    if args.freeze and raw.name == 'results.jsonl':
        snapshot = PROJECT/'experiments/snapshots/R1_R5_results.jsonl'
        with tempfile.NamedTemporaryFile(dir=snapshot.parent, delete=False) as stream:
            temporary = Path(stream.name)
            stream.write(raw.read_bytes())
        temporary.replace(snapshot)
        raw = snapshot
        results, missing = resolve(load_records(raw))
        assert not missing
    output = PROJECT/'reports/optimization'
    manifest = dict(provisional=bool(missing), raw_path=str(raw),
                    raw_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),
                    results=results, missing=missing,
                    note='T1 1024 uses the conservative R2 synchronization control; other tuned settings are shown per row.')
    (output/'evaluation.json').write_text(json.dumps(manifest, indent=2)+'\n')
    columns = ['case_id', 'implementation', 'device_cycles', 'min_cycles', 'max_cycles', 'samples',
               'phase', 'tuning', 'shared_bytes', 'tcu_retired_uops', 'dxa_transfers',
               'simulator_wall_time_ms', 'max_abs_error', 'nrmse', 'run_ids']
    with (output/'results.csv').open('w') as stream:
        writer = csv.DictWriter(stream, fieldnames=columns)
        writer.writeheader()
        for item in results:
            row = item['representative']
            value = {k: item[k] for k in columns[:6]}
            value.update(phase=row['phase'], tuning=json.dumps(row.get('tuning', {}), sort_keys=True),
                         shared_bytes=row.get('compiler_metrics', {}).get('shared_bytes'),
                         run_ids=';'.join(item['run_ids']))
            for key in ['tcu_retired_uops', 'dxa_transfers', 'simulator_wall_time_ms']:
                value[key] = row['performance'].get(key)
            for key in ['max_abs_error', 'nrmse']: value[key] = row['correctness'][key]
            writer.writerow(value)
    lines = ['| Case | Implementation | Cycles (median) | Samples | Max abs error |',
             '| --- | --- | ---: | ---: | ---: |']
    for item in results:
        row = item['representative']
        lines.append(f'| {item["case_id"]} | {item["implementation"]} | {item["device_cycles"]:,} | '
                     f'{item["samples"]} | {row["correctness"]["max_abs_error"]:.6g} |')
    if missing: lines.insert(0, '**Provisional: incomplete coverage.**\n')
    (output/'results.md').write_text('\n'.join(lines)+'\n')


if __name__ == '__main__':
    main()
