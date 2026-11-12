#!/usr/bin/env python3
"""Write round tables from the effective experiment records."""

import argparse
import json
from pathlib import Path
import sys

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from benchmarks.records import load_records


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('round')
    args = parser.parse_args()
    rows = [r for r in load_records(PROJECT/'experiments/results.jsonl')
            if r.get('phase') == args.round]
    directory = PROJECT/'reports/optimization'
    directory.mkdir(exist_ok=True)
    (directory/f'{args.round}_results.json').write_text(json.dumps(rows, indent=2)+'\n')
    lines = ['| Case | Implementation | Tuning | Status | Cycles | Local bytes | LSU | DXA |',
             '| --- | --- | --- | --- | ---: | ---: | ---: | ---: |']
    for row in rows:
        perf = row.get('performance', {})
        metadata = row.get('compiler_metrics', row.get('metadata', {}))
        tuning = row.get('tuning', row.get('options', {}))
        fields = [row.get('case_id', row.get('workload')), row['implementation'],
                  json.dumps(tuning, sort_keys=True), row['status'],
                  perf.get('device_cycles'), metadata.get('shared_bytes', metadata.get('shared')),
                  perf.get('lsu_retired_traces'), perf.get('dxa_transfers')]
        lines.append('| '+' | '.join('—' if v is None else str(v) for v in fields)+' |')
    (directory/f'{args.round}_table.md').write_text('\n'.join(lines)+'\n')
    print(f'{args.round}: {len(rows)} records; '+str({s: sum(r['status']==s for r in rows)
          for s in sorted({r['status'] for r in rows})}))


if __name__ == '__main__':
    main()
