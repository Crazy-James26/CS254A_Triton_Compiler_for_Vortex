"""Summarize status without treating missing/failed measurements as zero cycles."""

import argparse
import csv
import json
from pathlib import Path
import statistics


def matched_speedup(native, triton):
    for field in ['shape', 'dtype', 'seed', 'pattern', 'hw_config_hash', 'input_sha256']:
        if field not in native or field not in triton or native[field] != triton[field]:
            raise ValueError(f'incomparable {field}')
    if native['status'] != 'PASS' or triton['status'] != 'PASS':
        raise ValueError('speedup requires two passing cases')
    n = native['performance']['device_cycles']
    t = triton['performance']['device_cycles']
    if not n or not t:
        raise ValueError('missing device cycles')
    return n/t


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--phase', default='P1')
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    cases = []
    for name in ['gemm', 'attention']:
        cases.extend(json.loads((root/f'benchmarks/cases/{name}.json').read_text())['cases'])
    rows = [json.loads(line) for line in (root/'experiments/results.jsonl').read_text().splitlines()]
    destination = root/'experiments/summaries'
    destination.mkdir(exist_ok=True)
    with (destination/f'{args.phase}_native.csv').open('w') as output:
        writer = csv.DictWriter(output, fieldnames=['case_id', 'status', 'pass_count',
                'fail_count', 'timeout_count', 'random_seed0_cycles', 'run_ids', 'reason'])
        writer.writeheader()
        for case in cases:
            found = [r for r in rows if r.get('case_id') == case['id']
                     and r['phase'] == args.phase and not r.get('warmup')]
            # Preserve mixed status explicitly instead of selecting a successful sample.
            statuses = sorted({r['status'] for r in found})
            passing = [r for r in found if r['status'] == 'PASS']
            measured = [r for r in passing if r.get('pattern') == 'random' and r.get('seed') == 0]
            if measured:
                latest = measured[-1]['source_sha256']
                measured = [r for r in measured if r['source_sha256'] == latest]
            cycles = [r['performance']['device_cycles'] for r in measured
                      if r['performance']['device_cycles'] is not None]
            writer.writerow({'case_id': case['id'], 'status': '/'.join(statuses) or 'NOT_RUN',
                'pass_count': len(passing), 'fail_count': sum(r['status'] == 'FAIL' for r in found),
                'timeout_count': sum(r['status'] == 'TIMEOUT' for r in found),
                'random_seed0_cycles': statistics.median(cycles) if cycles else '',
                'run_ids': ';'.join(r['run_id'] for r in found),
                'reason': ';'.join(sorted({r.get('reason', '') for r in found if r.get('reason')}))})


if __name__ == '__main__':
    main()
