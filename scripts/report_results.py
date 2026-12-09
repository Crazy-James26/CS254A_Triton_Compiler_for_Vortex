#!/usr/bin/env python3
"""Print the results of the course report from the records under experiments/local/
and compare every cycle count with the value recorded in experiments/local/manifests/report.json.

usage: report_results.py [quick|full]
  quick  expects GEMM N and attention S up to 256
  full   expects every size and the thread-loop tier T0
scripts/reproduce_report.sh makes the records and then calls this. Only records made
since that script last started are counted: the repository also holds the records of
earlier runs. Exit status 1 if a value differs from the recorded one or an expected
run is missing.
"""
import json
from pathlib import Path
import sys

REPO = Path(__file__).resolve().parents[1]
LOCAL = REPO/'experiments/local'
MANIFEST = json.loads((LOCAL/'manifests/report.json').read_text())
MODE = sys.argv[1] if len(sys.argv) > 1 else 'quick'
SIZES = [64, 128, 256] if MODE == 'quick' else [64, 128, 256, 512, 1024]
COUNT = dict(equal=0, differ=0, missing=0)


START = REPO/'build/local/report_run.json'       # where each record file ended when the rerun started
if not START.exists():
    raise SystemExit('nothing was rerun here yet: run scripts/reproduce_report.sh first')
START = json.loads(START.read_text())


def records(path):
    lines = (LOCAL/path).read_text().splitlines()[START[path]:] if (LOCAL/path).exists() else []
    return [json.loads(line) for line in lines if line.strip()]


# The latest run of each case counts; an earlier run of the same case is superseded.
CELLS = {}
for record in records('results.jsonl'):
    if record.get('phase') == 'REPORT' and record.get('status') == 'PASS' and record['correctness']['passed']:
        tuning = json.dumps(record['tuning'], sort_keys=True) if record['implementation'].startswith('triton_t') else None
        CELLS[(record['case_id'], record['implementation'], tuning)] = record['performance']['device_cycles']
        CELLS[(record['case_id'], record['implementation'], 'any')] = record['performance']['device_cycles']
HAND, UPSTREAM = {}, {}
for record in records('gemm_causes/records.jsonl'):
    if record['kind'] == 'native' and record.get('passed'):
        HAND[(record['variant'], record['N'])] = record['device_cycles']
    if record['kind'] == 'upstream_app' and record.get('passed'):
        UPSTREAM[record['N']] = record['device_cycles']
STUDY = {}
for record in records('scaling_causes/records.jsonl'):
    if record.get('returncode', 0) == 0 and record.get('passed'):
        key = (record['kind'], record['variant'], record.get('M'), record.get('N'), record.get('K'), record.get('BK'))
        STUDY[key] = record


def cell(case, label):
    row = next(row for row in MANIFEST['cases'] if row['case_id'] == case and row['label'] == label)
    tuning = json.dumps(row['tuning'], sort_keys=True) if row.get('tuning') else 'any' if 'tuning' in row else None
    return CELLS.get((case, row['implementation'], tuning)), row['expected_cycles']


def check(measured, expected, required=True):
    """One table entry: the measured value and whether it equals the recorded one."""
    if measured is None:
        if required: COUNT['missing'] += 1
        return 'not run' if required else '-'
    state = 'equal' if measured == expected else 'differ'
    COUNT[state] += 1
    return f'{measured:,}' + ('' if state == 'equal' else f' (recorded {expected:,})')


def table(title, header, rows):
    print(f'\n{title}')
    widths = [max(len(str(line[i])) for line in [header]+rows) for i in range(len(header))]
    for line in [header]+rows:
        print('  '+'  '.join(f'{str(value):<{w}}' if i == 0 else f'{str(value):>{w}}'
                             for i, (value, w) in enumerate(zip(line, widths))))


def percent(reference, value):
    return '-' if not reference or not value else f'{round(100*reference/value)}%'


def more(value, base):
    return '-' if not value or not base else f'{100*(value/base-1):+.1f}%'


# ---- GEMM -----------------------------------------------------------------------------
rows = []
for n in SIZES:
    case = f'gemm_{n}'
    reference = HAND.get(('k64_rs_nomc', n))
    generated = cell(case, 'generated_depth64')
    rows.append([n, check(reference, MANIFEST['hand_variants']['k64_rs_nomc'][str(n)]),
                 check(HAND.get(('k64_rs', n)), MANIFEST['hand_variants']['k64_rs'][str(n)]),
                 check(*cell(case, 'hand_depth64_multicast')), check(*cell(case, 'vortex_depth8_multicast')),
                 check(UPSTREAM.get(n), MANIFEST['vortex_no_multicast'].get(str(n)), required=n <= 512),
                 check(*cell(case, 'generated_depth8')), check(*generated), percent(reference, generated[0])])
table('GEMM, device cycles. "Speed" is reference cycles / generated depth-64 cycles.',
      ['N', 'reference: hand-written, depth 64, no multicast', 'same with multicast', 'multicast, A from memory',
       'Vortex kernel, depth 8, multicast', 'Vortex kernel, depth 8, no multicast', 'generated, depth 8',
       'generated, depth 64', 'speed'], rows)

# ---- attention ------------------------------------------------------------------------
rows = []
for d in (64, 128):
    for s in SIZES:
        case = f'attention_s{s}_d{d}'
        hand, generated = cell(case, 'hand_pipeline'), cell(case, 'generated_attention')
        rows.append([s, d, check(*hand), check(*generated), percent(hand[0], generated[0])])
table('Fused causal attention (batch 1, 8 heads), device cycles. "Speed" is pipeline cycles / generated cycles.',
      ['S', 'D', 'hand-written pipeline', 'generated', 'speed'], rows)

# ---- tiers ----------------------------------------------------------------------------
rows = []
for n in [n for n in SIZES if n <= 512]:
    case = f'gemm_{n}'
    t1, t2, t3 = cell(case, 'tier_T1'), cell(case, 'generated_depth64'), cell(case, 'tier_T3')
    rows.append([n, check(*t1), f'{t2[0]:,}' if t2[0] else 'not run', check(*t3),
                 '-' if not (t1[0] and t2[0]) else f'{t1[0]/t2[0]:.2f}x', '-' if not (t3[0] and t2[0]) else f'{t3[0]/t2[0]:.2f}x'])
table('Tiers on GEMM with the options of T2, device cycles. T1: WGMMA only. T2: WGMMA and DXA. T3: T2 with prefetch.',
      ['N', 'T1', 'T2', 'T3', 'T1 / T2', 'T3 / T2'], rows)
if MODE == 'full':
    t0, t2 = cell('gemm_256', 'tier_T0'), cell('gemm_256', 'generated_depth64')
    print(f'\nT0 (thread loops only), GEMM 256: {check(*t0)} cycles'
          + (f', {t0[0]/t2[0]:.0f}x the cycles of T2' if t0[0] and t2[0] else '')
          + '\n  The recorded T0 value is a run on the course cluster with an earlier source.')

# ---- tile depth and local memory --------------------------------------------------------
rows = []
for n in [n for n in SIZES if n <= 512]:
    expected = MANIFEST['scaling_study'][str(n)]
    get = lambda variant, bk: (STUDY.get(('triton', variant, n, n, n, bk)) or {}).get('device_cycles')
    t2, t3, deep = get('base', 64), get('t3', 64), get('base', 128)
    rows.append([n, check(t2, expected['t2']), check(deep, expected['t2_bk128']), more(deep, t2),
                 check(t3, expected['t3']), more(t3, t2)])
table('Tile depth and local memory (scaling-study launcher), device cycles. Depth 128 and T3 need 6,656 bytes '
      'per block,\nso two blocks run at once instead of four.',
      ['N', 'T2, depth 64', 'T2, depth 128', 'more cycles', 'T3, depth 64', 'more cycles'], rows)

# ---- phase profiles -------------------------------------------------------------------
def phases(record, count):
    """Cycles of each phase summed over all blocks, and the number of blocks."""
    data = [[value % (1 << 32) for value in row] for row in record['profile']]
    assert all(sum(row[:count]) == (row[count+1]-row[count]) % (1 << 32) for row in data)
    return [sum(row[i] for row in data) for i in range(count)], len(data)


expected = MANIFEST['profile']
hand, ours = STUDY.get(('native', 'k64_rs_nomc_prof', 64, 64, 64, None)), STUDY.get(('triton', 'profile', 64, 64, 64, 64))
rows = []
if hand and ours:
    total, blocks = phases(hand, 5)        # start-up, fetch wait, tensor steps, end barrier, C store
    rows.append(['fastest hand-written', check(round((total[0]+total[4])/blocks), expected['fixed']['hand_once']),
                 check(round(sum(total[1:4])/blocks), expected['fixed']['hand_tile'])])
    total, blocks = phases(ours, 6)        # start-up, A fetch, B fetch, tensor steps, end barrier, C store
    rows.append(['generated', check(round((total[0]+total[5])/blocks), expected['fixed']['ours_once']),
                 check(round(sum(total[1:5])/blocks), expected['fixed']['ours_tile'])])
else:
    COUNT['missing'] += 4
    rows.append(['not run', '', ''])
table('Cycles per block at N = 64, one K tile per block (profiled runs).', ['kernel', 'once per block', 'per K tile'], rows)
per64 = {}
for bk in (8, 64):
    record = STUDY.get(('triton', 'profile', 256, 256, 256, bk))
    if record:
        total, blocks = phases(record, 6)
        per64[bk] = sum(total[1:5])/(blocks*256/64)
if len(per64) == 2:
    print('\nGenerated GEMM at N = 256, cycles per block for 64 columns of K (profiled runs):\n'
          f"  depth 8, eight rounds: {check(round(per64[8]), expected['depth']['sum_depth8'])}"
          f"    depth 64, one round: {check(round(per64[64]), expected['depth']['sum_depth64'])}\n"
          f"  one depth-8 round: {check(round(per64[8]/8), expected['depth']['step_depth8'])} cycles, of which "
          f"{check(round((per64[8]-per64[64])/7), expected['depth']['fixed_per_tile'])} are overhead of the round")
else:
    COUNT['missing'] += 4
    print('\nDepth profile at N = 256: not run')

print(f"\n{COUNT['equal']} values equal the recorded ones, {COUNT['differ']} differ, "
      f"{COUNT['missing']} expected runs are missing ({MODE} mode).")
raise SystemExit(1 if COUNT['differ'] or COUNT['missing'] else 0)
