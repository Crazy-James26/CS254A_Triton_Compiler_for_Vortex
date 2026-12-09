#!/usr/bin/env python3
"""Tile autotuning by measurement on timed SimX.

plan    writes a manifest of tile candidates for the chosen cases, keeping every
        other compiler flag at its final-table value.
select  reads the measured candidates, keeps only numerically passing runs and
        writes the fastest tile per case to experiments/configs/autotuned_tiles.json.
        A case that was not swept inherits the tile of the largest swept case of
        the same workload (and the same D for attention); the entry says so.

Run the manifest between the two steps with scripts/local_matrix.py.
"""
import argparse
import json
from pathlib import Path
import re

PROJECT = Path(__file__).resolve().parents[1]
GEMM_BK = [8, 16, 32, 64, 128]
ATTENTION_BN = [8, 16, 32]
WGMMA_NRC = [8, 16]


def final_arguments():
    final = json.loads((PROJECT/'experiments/configs/R10_final.json').read_text())
    return {(row['case_id'], row['implementation']): list(row['arguments']) for row in final['cases']}


def with_option(arguments, name, value):
    arguments = list(arguments)
    arguments[arguments.index(name)+1] = str(value)
    return arguments


def candidates(case, implementation, base):
    if case.startswith('gemm'):
        return [(dict(gemm_bk=bk), with_option(base, '--gemm-bk', bk)) for bk in GEMM_BK]
    return [(dict(attention_bn=bn, wgmma_nrc=nrc),
             with_option(with_option(base, '--attention-bn', bn), '--wgmma-nrc', nrc))
            for bn in ATTENTION_BN for nrc in WGMMA_NRC]


def plan(args):
    base = final_arguments()
    rows = []
    for case in args.case:
        for tile, arguments in candidates(case, args.implementation, base[case, args.implementation]):
            label = 'tune_'+'_'.join(f'{k.split("_")[-1]}{v}' for k, v in tile.items())
            rows.append(dict(case_id=case, implementation=args.implementation, label=label,
                             tile=tile, arguments=arguments))
    args.manifest.write_text(json.dumps(dict(phase=args.phase, timeout_seconds=3600, cases=rows), indent=1)+'\n')
    print(f'{len(rows)} candidates written to {args.manifest}')


def family(case):
    match = re.fullmatch(r'attention_s(\d+)_d(\d+)', case)
    if match:
        return ('attention', int(match[2])), int(match[1])
    return ('gemm',), int(case.split('_')[1])


def select(args):
    records = [json.loads(line) for line in args.results.read_text().splitlines()]
    measured = {}
    for record in records:
        if (record['phase'] not in args.phase or record['status'] != 'PASS'
                or record['implementation'] != args.implementation
                or record.get('pattern', 'random') != 'random' or record.get('seed')):
            continue
        tuning = record['tuning']
        tile = (dict(gemm_bk=tuning['gemm_bk']) if record['workload'] == 'gemm'
                else dict(attention_bn=tuning['attention_bn'], wgmma_nrc=tuning['wgmma_nrc']))
        key = json.dumps(tile, sort_keys=True)
        cycles = int(record['performance']['device_cycles'])
        measured.setdefault(record['case_id'], {})[key] = min(cycles, measured.get(record['case_id'], {}).get(key, cycles))
    table = {}
    for case, tiles in measured.items():
        if len(tiles) < 2 or not re.fullmatch(r'(gemm_\d+|attention_s\d+_d\d+)', case):
            continue
        best = min(tiles, key=tiles.get)
        table[case] = dict(tile=json.loads(best), device_cycles=tiles[best], source='measured',
                           candidates={key: value for key, value in sorted(tiles.items(), key=lambda item: item[1])})
    cases = [case['id'] for name in ['gemm', 'attention']
             for case in json.loads((PROJECT/f'benchmarks/cases/{name}.json').read_text())['cases']
             if re.fullmatch(r'(gemm_\d+|attention_s\d+_d\d+)', case['id'])]
    for case in cases:
        if case in table:
            continue
        group, size = family(case)
        swept = [other for other in table if table[other]['source'] == 'measured' and family(other)[0] == group]
        if swept:
            donor = max(swept, key=lambda other: family(other)[1])
            table[case] = dict(tile=table[donor]['tile'], source=f'inherited from {donor}')
    output = dict(implementation=args.implementation, phases=args.phase, tiles=dict(sorted(table.items())))
    args.output.write_text(json.dumps(output, indent=1)+'\n')
    for case, entry in output['tiles'].items():
        print(case, entry['tile'], entry['source'])


def main():
    parser = argparse.ArgumentParser()
    commands = parser.add_subparsers(dest='command', required=True)
    p = commands.add_parser('plan')
    p.add_argument('--case', action='append', required=True)
    p.add_argument('--implementation', default='triton_t2')
    p.add_argument('--phase', default='L4_AUTOTUNE')
    p.add_argument('--manifest', type=Path, required=True)
    p.set_defaults(function=plan)
    s = commands.add_parser('select')
    s.add_argument('--implementation', default='triton_t2')
    s.add_argument('--phase', action='append', required=True)
    s.add_argument('--results', type=Path, default=PROJECT/'experiments/local/results.jsonl')
    s.add_argument('--output', type=Path, default=PROJECT/'experiments/configs/autotuned_tiles.json')
    s.set_defaults(function=select)
    args = parser.parse_args()
    args.function(args)


if __name__ == '__main__':
    main()
