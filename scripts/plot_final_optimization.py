#!/usr/bin/env python3
"""Plot measured final selections; missing cycles and utilization stay missing."""
import hashlib
import json
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

PROJECT = Path(__file__).resolve().parents[1]
DATA = json.loads((PROJECT/'experiments/summaries/R6_R10_final.json').read_text())
ROWS = {(r['case_id'], r['implementation']): r for r in DATA['rows']}
DEST = PROJECT/'reports/figures'
COLORS = dict(triton_t0='#9467bd', triton_t1='#e69f00', triton_t2='#0072b2', triton_t3='#009e73',
              native_wgmma_dxa='#555555', native_unfused_tcu='#555555')
LABELS = dict(triton_t0='Naive/T0', triton_t1='T1', triton_t2='T2', triton_t3='T3',
              native_wgmma_dxa='Native GEMM', native_unfused_tcu='Native unfused')
TIERS = ['triton_t1', 'triton_t2', 'triton_t3']
SIZES = [64, 128, 256, 512, 1024]
ARTIFACTS = {}
plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 9, 'legend.fontsize': 8,
                     'axes.spines.top': False, 'axes.spines.right': False,
                     'axes.grid': True, 'grid.alpha': .17, 'axes.axisbelow': True,
                     'pdf.fonttype': 42, 'svg.fonttype': 'none', 'savefig.dpi': 220})


def values(cases, implementation, field='device_cycles'):
    return [ROWS[c, implementation][field] if ROWS[c, implementation]['status'] == 'PASS'
            and ROWS[c, implementation][field] is not None else np.nan for c in cases]


def size_axis(ax, label):
    ax.set_xscale('log', base=2)
    ax.set_xticks(SIZES, labels=[str(n) for n in SIZES])
    ax.set_xlabel(label)


def finish(fig, name, footer='', top=.94):
    if DATA['provisional']:
        footer = f"Provisional: {DATA['selected_complete']}/45 selected cells verified.  "+footer
    if footer:
        fig.text(.5, .005, footer, ha='center', va='bottom', fontsize=7, color='#444444')
    fig.tight_layout(rect=(0, .065 if footer else 0, 1, top))
    for extension in ['png', 'pdf', 'svg']:
        path = DEST/f'final_{name}.{extension}'
        fig.savefig(path, bbox_inches='tight')
        ARTIFACTS[str(path.relative_to(PROJECT))] = hashlib.sha256(path.read_bytes()).hexdigest()
    plt.close(fig)


def scaling():
    cases = [f'gemm_{n}' for n in SIZES]
    fig, ax = plt.subplots(figsize=(6.5, 3.5))
    for tier in ['triton_t0', *TIERS, 'native_wgmma_dxa']:
        ax.plot(SIZES, values(cases, tier), 'o-' if tier != 'triton_t0' else 'o:',
                color=COLORS[tier], label=LABELS[tier], markersize=4)
    size_axis(ax, 'Square matrix dimension N')
    ax.set_yscale('log')
    ax.set_ylabel('Timed SimX device cycles')
    ax.legend(ncol=3, loc='upper left')
    finish(fig, 'gemm_cycles', 'Missing T0 points are one-hour timeouts, not zero cycles.')
    fig, ax = plt.subplots(figsize=(6.5, 3.3))
    for tier in TIERS:
        ax.plot(SIZES, values(cases, tier, 'native_speedup'), 'o-', color=COLORS[tier], label=LABELS[tier])
    ax.axhline(1, color='#555555', linestyle='--', linewidth=.8)
    ax.set_ylabel('Upstream native cycles / selected cycles')
    size_axis(ax, 'Square matrix dimension N')
    ax.legend(ncol=3)
    finish(fig, 'gemm_speedup', 'Same pinned model and inputs; native is the official regression kernel.')
    fig, ax = plt.subplots(figsize=(6.5, 3.2))
    x = np.arange(5)
    baseline = np.asarray(values(cases, 'triton_t1'))
    for i, tier in enumerate(TIERS):
        ax.bar(x+(i-1)*.24, np.asarray(values(cases, tier))/baseline, width=.23,
               color=COLORS[tier], label=LABELS[tier])
    ax.set_xticks(x, labels=SIZES)
    ax.set_xlabel('Square matrix dimension N')
    ax.set_ylabel('Selected cycles / T1 cycles')
    ax.legend(ncol=3)
    finish(fig, 'gemm_ablation', 'Selected policies share BM16/BN8/BK64; their load/scheduling paths differ.')


def attention():
    for speedup in [False, True]:
        fig, axes = plt.subplots(1, 2, figsize=(7.4, 3.4), sharey=speedup)
        tiers = TIERS if speedup else ['triton_t0', *TIERS, 'native_unfused_tcu']
        for dimension, ax in zip([64, 128], axes):
            cases = [f'attention_s{s}_d{dimension}' for s in SIZES]
            for tier in tiers:
                ax.plot(SIZES, values(cases, tier, 'native_speedup' if speedup else 'device_cycles'),
                        'o:' if tier == 'triton_t0' else 'o-', color=COLORS[tier],
                        label=LABELS[tier], markersize=3.5)
            size_axis(ax, 'Sequence length S')
            ax.set_title(f'D={dimension}, B=1, H=8')
            if speedup:
                ax.axhline(1, color='#555555', linestyle='--', linewidth=.8)
            else:
                ax.set_yscale('log')
        axes[0].set_ylabel('Native unfused / selected cycles' if speedup else 'Timed SimX device cycles')
        handles, labels = axes[0].get_legend_handles_labels()
        fig.legend(handles, labels, loc='upper center', ncol=len(tiers), frameon=False)
        footer = ('Native S1024 timed out: no speedup inferred. Fusion/causal/rounding effects are included.'
                  if speedup else 'Historical baseline timeouts remain unplotted. Selected tile policies differ.')
        finish(fig, 'attention_speedup' if speedup else 'attention_cycles', footer, top=.87)


def resource_figures():
    cases = ['gemm_256', 'attention_s128_d128']
    fields = [('lsu_retired_traces', 1e6, 'LSU traces (millions)'),
              ('tcu_retired_uops', 1e6, 'TCU uops (millions)'),
              ('dxa_transfers', 1, 'DXA transfers'), ('shared_bytes', 1024, 'Local memory (KiB)')]
    fig, axes = plt.subplots(1, 4, figsize=(9.5, 3.2))
    for ax, (field, scale, title) in zip(axes, fields):
        for i, tier in enumerate(TIERS):
            ax.bar(np.arange(2)+(i-1)*.24, np.asarray(values(cases, tier, field))/scale,
                   width=.23, color=COLORS[tier], label=LABELS[tier])
        ax.set_xticks([0, 1], labels=['G256', 'A128/D128'], fontsize=8)
        ax.set_title(title, fontsize=9)
        if field == 'shared_bytes':
            ax.axhline(16, color='#aa3333', linewidth=.8, linestyle='--')
            ax.set_ylim(0, 18)
    fig.legend(*axes[0].get_legend_handles_labels(), loc='upper center', ncol=3, frameon=False)
    finish(fig, 'counters', 'Event counts are not utilization, DRAM bytes or measured overlap. Local cap is16KiB.', top=.85)
    cases = ['gemm_256', 'attention_s128_d64', 'attention_s128_d128']
    fig, axes = plt.subplots(1, 2, figsize=(7.2, 3.2))
    for ax, field, scale, title in zip(axes, ['compile_time_ms', 'code_size_bytes'], [1, 1024],
                                     ['Triton compile API time (ms)', 'Device binary size (KiB)']):
        for i, tier in enumerate(TIERS):
            ax.bar(np.arange(3)+(i-1)*.24, np.asarray(values(cases, tier, field))/scale,
                   width=.23, color=COLORS[tier], label=LABELS[tier])
        ax.set_xticks([0, 1, 2], labels=['G256', 'A128/D64', 'A128/D128'])
        ax.set_title(title, fontsize=9)
    fig.legend(*axes[0].get_legend_handles_labels(), loc='upper center', ncol=3, frameon=False)
    finish(fig, 'compilation', 'Cold per-allocation compile/cache directories. Host nodes vary; timing is separate from device cycles.', top=.85)


def round_figure():
    gates = {i: json.loads((PROJECT/f'reports/optimization_next/R{i}/acceptance.json').read_text()) for i in range(6, 11)}
    ratios = [gates[6]['t1_cycle_geomean_ratio'], gates[7]['t1_cycle_geomean_ratio'],
              gates[8]['target_cycle_ratio'], gates[9]['target_cycle_ratio'],
              gates[10]['t1_gemm_cycle_geomean_ratio'], gates[10]['t1_attention_cycle_ratio']]
    reductions = [100*(1-r) for r in ratios]
    names = ['R6\nT1 GEMM', 'R7\nT1 GEMM', 'R8\nT2 attn', 'R9\nT3 attn', 'R10\nT1 GEMM', 'R10\nT1 attn']
    targets = [15, 20, 10, 25, 10, 15]
    fig, ax = plt.subplots(figsize=(7.2, 3.3))
    bars = ax.bar(np.arange(6), reductions, color=[COLORS[t] for t in
                  ['triton_t1', 'triton_t1', 'triton_t2', 'triton_t3', 'triton_t1', 'triton_t1']])
    ax.scatter(np.arange(6), targets, marker='_', s=280, color='#222222', label='Frozen target', zorder=4)
    ax.bar_label(bars, labels=[f'{v:.2f}%' for v in reductions], fontsize=8, padding=3)
    ax.set_xticks(np.arange(6), labels=names)
    ax.set_ylabel('Cycle reduction vs round control (%)')
    ax.set_ylim(0, max(reductions)*1.2)
    ax.legend(loc='upper left')
    finish(fig, 'rounds', 'Each bar uses its own frozen round control; these are not six gains on one common workload.')


def main():
    DEST.mkdir(exist_ok=True)
    scaling()
    attention()
    resource_figures()
    round_figure()
    path = PROJECT/'reports/optimization_next/final_manifest.json'
    manifest = json.loads(path.read_text())
    manifest['figures'] = ARTIFACTS
    path.write_text(json.dumps(manifest, indent=2)+'\n')
    print(json.dumps(dict(figures=8, formats=3, provisional=DATA['provisional'])))


if __name__ == '__main__':
    main()
