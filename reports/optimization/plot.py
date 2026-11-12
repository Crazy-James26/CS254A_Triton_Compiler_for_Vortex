#!/usr/bin/env python3
"""Plot measured optimization results; missing cases are never zero-filled."""

import argparse
import json
import csv
from pathlib import Path
import sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from benchmarks.records import load_records

directory = ROOT/'reports/optimization'
parser = argparse.ArgumentParser()
parser.add_argument('--ablations-only', action='store_true')
args = parser.parse_args()
data = json.loads((directory/'evaluation.json').read_text())
if data['provisional'] and not args.ablations_only:
    raise SystemExit('refusing to publish incomplete optimization plots')
rows = {(r['case_id'], r['implementation']): r for r in data['results']}
records = load_records(Path(data['raw_path']))
with (ROOT/'experiments/summaries/final_results.csv').open() as stream:
    original = list(csv.DictReader(stream))
figures = directory/'figures'
figures.mkdir(exist_ok=True)
plt.rcParams.update({'font.size': 10, 'axes.spines.top': False, 'axes.spines.right': False,
                     'pdf.fonttype': 42, 'ps.fonttype': 42, 'savefig.dpi': 180})
colors = ['#555555', '#c87539', '#36749b', '#63935b']
ablation_rows = []


def save(fig, name):
    fig.tight_layout()
    for extension in ['png', 'pdf', 'svg']:
        fig.savefig(figures/f'{name}.{extension}', bbox_inches='tight')
    plt.close(fig)


if not args.ablations_only:
    fig, ax = plt.subplots(figsize=(6.2, 3.8))
    sizes = [64, 128, 256, 512, 1024]
    for implementation, label, color in zip(['native_wgmma_dxa', 'triton_t1', 'triton_t2', 'triton_t3'],
                                             ['Native', 'T1', 'T2', 'T3'], colors):
        cycles = [rows[(f'gemm_{n}', implementation)]['device_cycles'] for n in sizes]
        ax.plot(sizes, cycles, 'o-', label=label, color=color)
    ax.set(xscale='log', yscale='log', xlabel='Square GEMM N', ylabel='SimX device cycles')
    ax.set_xticks(sizes, sizes)
    ax.grid(alpha=0.2)
    ax.legend(frameon=False)
    save(fig, 'gemm_cycles')
    
    fig, axes = plt.subplots(1, 2, figsize=(8.5, 3.6), sharey=True)
    sizes = [64, 128, 256, 512, 1024]
    for dimension, ax in zip([64, 128], axes):
        for implementation, label, color in zip(['triton_t2', 'triton_t3'], ['T2', 'T3'], colors[2:]):
            cycles = [rows[(f'attention_s{s}_d{dimension}', implementation)]['device_cycles'] for s in sizes]
            ax.plot(sizes, cycles, 'o-', label=label, color=color)
        old = [r for r in original if r['implementation'] == 'triton_t2' and r['status'] == 'PASS'
               and r['case_id'] in {f'attention_s{s}_d{dimension}' for s in [64, 128, 256]}]
        points = sorted((json.loads(r['shape'])['S'], float(r['device_cycles'])) for r in old)
        ax.plot([p[0] for p in points], [p[1] for p in points], 'x--', color=colors[0], label='Original T2')
        ax.set(xscale='log', yscale='log', xlabel='Sequence length', title=f'D={dimension}')
        ax.set_xticks(sizes, sizes)
        ax.grid(alpha=0.2)
    axes[0].set_ylabel('SimX device cycles')
    axes[1].legend(frameon=False)
    save(fig, 'attention_cycles')


fig, axes = plt.subplots(1, 2, figsize=(8.5, 3.6))
depths = [32, 64, 128]
for phase, implementation, label, delta, color in [
        ('R2', 'triton_t2', 'T2 R2', -0.3, colors[2]),
        ('R4', 'triton_t2', 'T2 R4', -0.1, '#92b0c2'),
        ('R3', 'triton_t3', 'T3 R3', 0.1, '#a5b796'),
        ('R4', 'triton_t3', 'T3 R4', 0.3, colors[3])]:
    chosen = [next(r for r in records if r.get('phase') == phase and r.get('case_id') == 'gemm_256'
                   and r['implementation'] == implementation and r['status'] == 'PASS'
                   and r['tuning']['gemm_bk'] == bk) for bk in depths]
    positions = np.arange(3)+delta
    axes[0].bar(positions, [r['performance']['device_cycles']/1e6 for r in chosen], 0.18, label=label, color=color)
    axes[1].bar(positions, [r['compiler_metrics']['shared_bytes']/1024 for r in chosen], 0.18, color=color)
    for bk, row in zip(depths, chosen):
        ablation_rows.append(dict(figure='pipeline_tradeoff', phase=phase, implementation=implementation,
            case_id=row['case_id'], bk=bk, nrc=8, run_id=row['run_id'],
            cycles=row['performance']['device_cycles'], shared_bytes=row['compiler_metrics']['shared_bytes'],
            tcu_retired_uops=row['performance']['tcu_retired_uops'], dxa_transfers=row['performance']['dxa_transfers']))
for ax in axes:
    ax.set_xticks(range(3), depths)
    ax.set_xlabel('BK')
axes[0].set_ylabel('256³ cycles (millions)')
axes[1].set_ylabel('Local storage (KiB)')
axes[0].legend(frameon=False, fontsize=8)
save(fig, 'pipeline_tradeoff')

fig, ax = plt.subplots(figsize=(7.5, 3.8))
labels = []
for i, (implementation, dimension) in enumerate([(a, d) for a in ['triton_t2', 'triton_t3'] for d in [64, 128]]):
    labels.append(f'{implementation[-2:].upper()} D{dimension}')
    pair = []
    for phase, nrc, delta, color in [('R4', 8, -0.17, '#a2b8c5'), ('R5', 16, 0.17, colors[2])]:
        bn = 32 if implementation == 'triton_t2' and dimension == 64 else 8
        row = next(r for r in records if r.get('phase') == phase and r.get('case_id') == f'attention_s128_d{dimension}'
                   and r['implementation'] == implementation and r['status'] == 'PASS'
                   and r['tuning'].get('wgmma_nrc', 8) == nrc and r['tuning']['attention_bn'] == bn)
        pair.append(row['performance']['device_cycles'])
        ablation_rows.append(dict(figure='wgmma_width', phase=phase, implementation=implementation,
            case_id=row['case_id'], bk='', nrc=nrc, run_id=row['run_id'],
            cycles=row['performance']['device_cycles'], shared_bytes=row['compiler_metrics']['shared_bytes'],
            tcu_retired_uops=row['performance']['tcu_retired_uops'], dxa_transfers=row['performance']['dxa_transfers']))
        ax.bar(i+delta, row['performance']['device_cycles']/1e6, 0.32, color=color,
               label=f'NRC{nrc}' if i == 0 else None)
    ax.text(i, max(pair)/1e6*1.015, f'{pair[0]/pair[1]:.3f}×', ha='center', fontsize=9)
ax.set_xticks(range(4), labels)
ax.set_ylabel('S128 cycles (millions)')
ax.legend(frameon=False)
save(fig, 'wgmma_width')
with (directory/'ablations.csv').open('w') as stream:
    writer = csv.DictWriter(stream, fieldnames=ablation_rows[0].keys())
    writer.writeheader()
    writer.writerows(ablation_rows)
print('Wrote '+('two ablations' if args.ablations_only else 'four figures')+' in PNG/PDF/SVG')
