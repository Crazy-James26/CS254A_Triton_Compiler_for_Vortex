#!/usr/bin/env python3
"""Print the tables of the scaling study from experiments/local/scaling_causes/records.jsonl.

usage: summarize.py [gemm|ksweep|depth|attention|pipeline ...]   (default: all)
Run it with the project's Triton python (it needs numpy).
"""
import json, sys
from pathlib import Path
import numpy as np
PROJECT = Path(__file__).resolve().parents[2]
RECORDS = [json.loads(line) for line in (PROJECT/'experiments/local/scaling_causes/records.jsonl').read_text().splitlines()]
LATEST = {}
for record in RECORDS:      # a rerun replaces the earlier record of the same case
    if record.get('returncode', 0) != 0: continue
    key = (record['kind'], record['workload'], record['variant'],
           tuple(record.get(name) for name in ['M', 'N', 'K', 'BK', 'S', 'D']))
    LATEST[key] = record
for record in LATEST.values():
    assert record['passed'] in (True, None), record['variant']


def native(variant, m, n, k): return LATEST.get(('native', 'gemm', variant, (m, n, k, None, None, None)))
def triton(variant, m, n, k, bk): return LATEST.get(('triton', 'gemm', variant, (m, n, k, bk, None, None)))
def attention(variant, s, d): return LATEST.get(('triton', 'attention', variant, (None, None, None, None, s, d)))


def row(*cells, widths=None):
    widths = widths or [26]+[13]*(len(cells)-1)
    print(''.join(f'{cell:<{w}}' if i == 0 else f'{cell:>{w}}' for i, (cell, w) in enumerate(zip(cells, widths))))


def number(value):
    return '-' if value is None else f'{value:,.0f}' if abs(value) >= 100 else f'{value:.1f}'


def phases(record, count):
    """Sum over blocks of each phase, the sum of all block lifetimes, and how many blocks ran at once."""
    data = np.array(record['profile'], dtype=np.int64)
    life = (data[:, count+1]-data[:, count]) % (1 << 32)
    assert (data[:, :count].sum(1) == life).all()
    span = int(data[:, count+1].max()-data[:, count].min())
    return data[:, :count].sum(0), int(life.sum()), life.sum()/span, int(data[:, count+2].sum()), len(data)


NATIVE = [('k64_rs_nomc', 'hand 64, A reg, no mcast'), ('k64_rs_sync', 'hand 64, A reg, rendezvous'),
          ('k64_rs', 'hand 64, A reg, mcast'), ('k64_ss', 'hand 64, A mem, mcast'),
          ('k8_rs_nomc', 'hand 8, no mcast'), ('k8_rs_sync', 'hand 8, rendezvous'), ('k8_rs', 'hand 8, mcast')]
COUNTERS = ['device_cycles', 'retired_instructions', 'sched_idle_cycles', 'dxa_transfers', 'dxa_gmem_reads',
            'dxa_gmem_latency_cycles', 'loads', 'stores', 'tcu_retired_uops']


def gemm_table(sizes):
    for n in sizes:
        print(f'\n== GEMM {n} x {n} x {n}: counters of the plain runs')
        row('kernel', 'cycles', 'instructions', 'idle cycles', 'DXA xfers', 'DXA reads', 'DXA latency', 'loads', 'stores', 'TCU uops')
        cases = [(label, native(name, n, n, n)) for name, label in NATIVE]
        cases += [(f'ours BK={bk}', triton('base', n, n, n, bk)) for bk in [8, 16, 32, 64]]
        for label, record in cases:
            if record: row(label, *[number(record.get(key)) for key in COUNTERS])
        print(f'\n== GEMM {n}: where one block spends its time (cycles per block; profiled runs)')
        row('kernel', 'start-up', 'fetch wait', 'tensor steps', 'end barrier', 'C store', 'block total', 'at once', 'vs plain')
        for name, label in NATIVE:
            record, plain = native(name+'_prof', n, n, n), native(name, n, n, n)
            if not record: continue
            total, life, parallel, steps, blocks = phases(record, 5)
            row(label, *[number(x/blocks) for x in total], number(life/blocks), f'{parallel:.2f}',
                f"{100*record['device_cycles']/plain['device_cycles']-100:+.1f}%")
        for bk in [8, 16, 32, 64]:
            record, plain = triton('profile', n, n, n, bk), triton('base', n, n, n, bk)
            if not record: continue
            total, life, parallel, steps, blocks = phases(record, 6)
            merged = [total[0], total[1]+total[2], total[3], total[4], total[5]]
            row(f'ours BK={bk}', *[number(x/blocks) for x in merged], number(life/blocks), f'{parallel:.2f}',
                f"{100*record['device_cycles']/plain['device_cycles']-100:+.1f}%")
            row('  A fetch / B fetch', '', number(total[1]/blocks), number(total[2]/blocks))
            once = triton('noloop', n, n, n, bk)
            if once: row('  loop removed: cycles', number(once['device_cycles']), 'per block', number(4*once['device_cycles']/blocks))


def fit(points):
    x, y = np.array([p[0] for p in points], float), np.array([p[1] for p in points], float)
    slope, intercept = np.polyfit(x, y, 1)
    return slope, intercept, float(np.abs(slope*x+intercept-y).max()/y.max())


def ksweep():
    print('\n== One 64 x 64 output (32 blocks), K from 64 to 1024: cycles = once + per_tile * (K/64)')
    row('kernel', *[f'K={k}' for k in [64, 128, 256, 512, 1024]], 'once', 'per K/64', 'worst miss')
    cases = [(label, lambda k, name=name: native(name, 64, 64, k))
             for name, label in NATIVE if name in {'k64_rs_nomc', 'k64_ss', 'k8_rs', 'k8_rs_nomc'}]
    cases += [(f'ours BK={bk}', lambda k, bk=bk: triton('base', 64, 64, k, bk)) for bk in [8, 64]]
    for label, get in cases:
        points = [(k//64, get(k)['device_cycles']) for k in [64, 128, 256, 512, 1024] if get(k)]
        if len(points) < 3: continue
        slope, intercept, miss = fit(points)
        row(label, *[number(c) for _, c in points], number(intercept), number(slope), f'{100*miss:.1f}%')


def depth(sizes):
    for n in sizes:
        print(f'\n== GEMM {n}: our kernel at four tile depths (plain runs)')
        row('BK', 'cycles', 'vs BK=64', 'K steps/block', 'instructions', 'DXA xfers', 'DXA reads', 'loads', 'local bytes', 'blocks at once')
        base = triton('base', n, n, n, 64)
        for bk in [8, 16, 32, 64]:
            record = triton('base', n, n, n, bk)
            if not record: continue
            row(str(bk), number(record['device_cycles']), f"{record['device_cycles']/base['device_cycles']:.2f}x",
                str(n//bk), number(record['retired_instructions']), number(record['dxa_transfers']),
                number(record['dxa_gmem_reads']), number(record['loads']), str(record['shared_bytes']),
                str(min(16384//(-(-record['shared_bytes']//64)*64), 4)))
        print(f'   per 64 columns of K, one block (profiled runs): fetch wait / tensor steps / end barrier')
        for bk in [8, 16, 32, 64]:
            record = triton('profile', n, n, n, bk)
            if not record: continue
            total, life, parallel, steps, blocks = phases(record, 6)
            tiles = blocks*n/64
            row(f'   BK={bk}', number((total[1]+total[2])/tiles), number(total[3]/tiles), number(total[4]/tiles),
                'sum', number((total[1:5].sum())/tiles))


ATT = ['start-up', 'K fetch', 'QK dot', 'softmax', 'V fetch', 'to FP16', 'PV dot', 'state', 'store']


def attention_table():
    for d in [64, 128]:
        print(f'\n== Attention D={d}: our kernel (B=1, H=8, causal)')
        row('S', 'cycles', 'profiled', 'loop removed', 'blocks', 'key steps', 'once/block', 'per key step', 'at once', 'local bytes')
        for s in [64, 128, 256, 512]:
            base, profile, once = attention('base', s, d), attention('profile', s, d), attention('noloop', s, d)
            if not profile: continue
            total, life, parallel, steps, blocks = phases(profile, 9)
            cycles = base['device_cycles'] if base else None
            row(str(s), number(cycles), number(profile['device_cycles']), number(once and once['device_cycles']), str(blocks),
                str(steps), number(once['device_cycles']/blocks) if once else '-',
                number((cycles-once['device_cycles'])/steps) if once and base else '-', f'{parallel:.2f}',
                str(profile['shared_bytes']))
        print('   share of the block time by phase (profiled runs)')
        row('S', *ATT, widths=[6]+[10]*9)
        for s in [64, 128, 256, 512]:
            profile = attention('profile', s, d)
            if not profile: continue
            total, life, *_ = phases(profile, 9)
            row(str(s), *[f'{100*x/life:.1f}%' for x in total], widths=[6]+[10]*9)


def pipeline(sizes):
    cases = [('T2 BK=64', 'base', 64), ('T2 BK=64, launched with 6,656 B', 'lmem6656', 64), ('T3 BK=64', 't3', 64),
             ('T3 BK=64 + relax', 't3+relax', 64), ('T2 BK=128', 'base', 128), ('T2 BK=32', 'base', 32),
             ('T3 BK=32', 't3', 32), ('T2 BK=16', 'base', 16), ('T3 BK=16', 't3', 16), ('T2 BK=8', 'base', 8),
             ('T3 BK=8', 't3', 8)]
    for n in sizes:
        print(f'\n== GEMM {n}: two-stage pipeline (T3) against T2')
        row('case', 'cycles', 'vs T2 BK=64', 'local bytes', 'active warps', 'idle share', 'instructions', widths=[34]+[13]*6)
        reference = triton('base', n, n, n, 64)['device_cycles']
        for label, variant, bk in cases:
            record = triton(variant, n, n, n, bk)
            if not record: continue
            row(label, number(record['device_cycles']), f"{record['device_cycles']/reference:.2f}x",
                str(record.get('launched_local_bytes', record['shared_bytes'])),
                f"{record['active_warp_cycles']/record['device_cycles']:.1f}",
                f"{record['sched_idle_cycles']/record['device_cycles']:.2f}", number(record['retired_instructions']),
                widths=[34]+[13]*6)
        print('   cycles per block per 64 columns of K (profiled runs)')
        row('case', 'tile wait', 'next issue', 'tensor steps', 'end barrier', 'sum', 'at once', widths=[34]+[13]*6)
        for label, variant, bk in [('T2 BK=64', 'profile', 64), ('T2 BK=64, launched with 6,656 B', 'lmem6656+profile', 64),
                                   ('T3 BK=64', 't3+profile', 64), ('T2 BK=32', 'profile', 32), ('T3 BK=32', 't3+profile', 32)]:
            record = triton(variant, n, n, n, bk)
            if not record: continue
            total, life, parallel, steps, blocks = phases(record, 6)
            tiles = blocks*n/64
            wait, issue = (total[1], total[2]) if variant.startswith('t3') else (total[1]+total[2], 0)
            row(label, number(wait/tiles), number(issue/tiles), number(total[3]/tiles), number(total[4]/tiles),
                number(total[1:5].sum()/tiles), f'{parallel:.2f}', widths=[34]+[13]*6)


if __name__ == '__main__':
    wanted = sys.argv[1:] or ['gemm', 'ksweep', 'depth', 'attention', 'pipeline']
    sizes = [n for n in [64, 128, 256, 512] if triton('base', n, n, n, 64)]
    if 'gemm' in wanted: gemm_table(sizes)
    if 'ksweep' in wanted: ksweep()
    if 'depth' in wanted: depth(sizes)
    if 'attention' in wanted: attention_table()
    if 'pipeline' in wanted: pipeline(sizes)
