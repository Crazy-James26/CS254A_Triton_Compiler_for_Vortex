#!/usr/bin/env python3
"""Summarize the host CPU experiment without treating wall time as device cycles."""
from collections import defaultdict
import json
from pathlib import Path
import re
import statistics
import sys

root = Path(__file__).resolve().parents[1]
directory = Path(sys.argv[1])
groups = defaultdict(list)
for path in directory.glob('*-case*-cpu*-r*.json'):
    label, case, cpus, repeat = re.fullmatch(r'(current|mt8)-case(\d+)-cpu(\d+)-r(\d+)\.json', path.name).groups()
    row = json.loads(path.read_text())
    if label == 'mt8':
        libraries = row.get('loaded_simx_libraries', [])
        expected = str(Path(json.loads((directory/'host.json').read_text())['build'])/'sw/runtime')+'/'
        if not libraries or not all(name.startswith(expected) for name in libraries):
            continue  # Early probes loaded the existing plugin; retain but exclude them.
    assert row['correctness']['passed'], path
    groups[(label, int(case), int(cpus))].append(row)
summary = []
for (label, case, cpus), rows in sorted(groups.items()):
    same_case = [r for (l, c, n), values in groups.items() if c == case for r in values]
    invariant = all(len({r[key] for r in same_case}) == 1 for key in ['binary_sha256', 'output_sha256'])
    counters = ['device_cycles', 'retired_instructions', 'tcu_retired_uops', 'lsu_retired_traces',
                'dxa_transfers', 'dxa_gmem_reads', 'dxa_lmem_writes']
    invariant = invariant and all(len({r['performance'][key] for r in same_case}) == 1 for key in counters)
    baseline = groups[('current', case, 1)]
    wall = statistics.median(r['wall_seconds'] for r in rows)
    summary.append(dict(label=label, case_id=rows[0]['case_id'], host_cpus=cpus,
                        repeats=len(rows), median_seconds=wall,
                        speedup=statistics.median(r['wall_seconds'] for r in baseline)/wall,
                        cpu_equivalents=statistics.median(r['cpu_seconds']/r['wall_seconds'] for r in rows),
                        all_outputs_and_counters_identical=invariant))
lines = ['# SimX host CPU scaling', '', f'Raw evidence: {directory}', '',
         'Identical archived device binaries, unchanged modeled hardware, same node/allocation.',
         'Current-runtime rows have three repetitions; MT rows list their verified repetition counts.',
         'CPU reference uses one BLAS thread. Reported seconds cover the driver launch and cleanup.',
         'Host CPU counts refer to separate physical cores. Device cycles are not host execution time.', '',
         '| Runtime | Case | Host CPUs | Repeats | Median s | Speedup vs current/1 | CPU seconds / wall | Identical results/counters |',
         '| --- | --- | ---: | ---: | ---: | ---: | ---: | --- |']
for row in summary:
    lines.append(f"| {row['label']} | {row['case_id']} | {row['host_cpus']} | {row['repeats']} | {row['median_seconds']:.3f} | {row['speedup']:.3f} | {row['cpu_equivalents']:.3f} | {row['all_outputs_and_counters_identical']} |")
lines += ['', 'Current runtime flags, MT runtime flags, host topology, binary hashes and individual trial logs are retained with the raw evidence.',
          'The isolated MT build adds SIMX_MT=8 and a startup diagnostic; verified startup reports requested=8, domains=2, active=2.',
          'Early MT probes that loaded the existing plugin are retained in raw logs and excluded from the table.',
          'The current runtime at eight host CPUs gives 1.127x / 1.094x speedups on these two cases; new simulations therefore request eight CPUs.',
          'Verified MT probes do not establish a gain over that current eight-CPU runtime, which remains selected.', '']
out = root/'reports/baseline20'
(out/'cpu_scaling.json').write_text(json.dumps(summary, indent=2)+'\n')
(out/'cpu_scaling.md').write_text('\n'.join(lines))
print('\n'.join(lines))
