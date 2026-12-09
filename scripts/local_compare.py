#!/usr/bin/env python3
"""Compare workstation reruns with the archived final table, cell by cell."""
import argparse
import csv
import json
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--phase', required=True)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    archived = {(row['case_id'], row['implementation']): row
                for row in csv.DictReader((PROJECT/'experiments/summaries/R6_R10_final.csv').open())}
    rows = []
    for line in (PROJECT/'experiments/local/results.jsonl').read_text().splitlines():
        record = json.loads(line)
        if record['phase'] != args.phase or record.get('pattern') != 'random' or record.get('seed'):
            continue
        old = archived.get((record['case_id'], record['implementation']))
        if not old or not old['device_cycles']:
            continue
        cycles = record['performance']['device_cycles']
        rows.append(dict(case_id=record['case_id'], implementation=record['implementation'],
                         status=record['status'], local_cycles=None if cycles is None else int(cycles),
                         archived_cycles=int(float(old['device_cycles'])),
                         cycles_match=cycles is not None and int(cycles) == int(float(old['device_cycles'])),
                         output_match=record['correctness'].get('output_sha256') == old['output_sha256'],
                         max_abs_error=record['correctness']['max_abs_error'], run_id=record['run_id']))
    rows.sort(key=lambda row: (row['case_id'].split('_')[0], row['archived_cycles']))
    for row in rows:
        print('{case_id:22s} {implementation:20s} {status:5s} local={local_cycles} archived={archived_cycles} '
              'cycles_match={cycles_match} output_match={output_match} err={max_abs_error}'.format(**row))
    print(f'{len(rows)} cells; cycles identical in {sum(r["cycles_match"] for r in rows)}, '
          f'outputs bit-identical in {sum(r["output_match"] for r in rows)}')
    if args.output:
        with args.output.open('w', newline='') as stream:
            writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
            writer.writeheader()
            writer.writerows(rows)


if __name__ == '__main__':
    main()
