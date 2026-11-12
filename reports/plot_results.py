"""Regenerate paper figures from measured records; never plot a timeout as zero."""
import csv
import json
from pathlib import Path
import sys
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from benchmarks.records import load_records
from reports.analyze import timestamp

DATA = json.loads((ROOT/'experiments/summaries/final_results.json').read_text())
ROWS = DATA['rows']
DEST = ROOT/'reports/figures'
DEST.mkdir(exist_ok=True)
COLORS = dict(native_wgmma_dxa='#555555', native_unfused_tcu='#555555',
              triton_t0='#9d5a96', triton_t1='#d9822b', triton_t2='#2678b2')
NAMES = dict(native_wgmma_dxa='Native WGMMA+DXA', native_unfused_tcu='Native unfused TCU',
             triton_t0='T0 SIMT', triton_t1='T1 WGMMA', triton_t2='T2 WGMMA+DXA')
plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 9,
                     'axes.spines.top': False, 'axes.spines.right': False,
                     'axes.grid': True, 'grid.alpha': .18, 'axes.axisbelow': True,
                     'pdf.fonttype': 42, 'svg.fonttype': 'none', 'savefig.dpi': 220})


def row(case, implementation):
    return next(item for item in ROWS if item['case_id'] == case and item['implementation'] == implementation)


def values(cases, implementation, key='device_cycles'):
    return [row(case, implementation)[key] if row(case, implementation)['status'] == 'PASS' else np.nan
            for case in cases]


def finish(fig, name):
    fig.tight_layout()
    for extension in ['png', 'pdf', 'svg']:
        fig.savefig(DEST/f'{name}.{extension}', bbox_inches='tight')
    plt.close(fig)


def scaling_axis(ax, sizes, xlabel):
    ax.set_xscale('log', base=2)
    ax.set_xticks(sizes, labels=[str(size) for size in sizes])
    ax.set_xlabel(xlabel)


def gemm_figures():
    sizes = [64, 128, 256, 512, 1024, 2048]
    cases = [f'gemm_{size}' for size in sizes]
    fig, ax = plt.subplots(figsize=(6.5, 3.3))
    for implementation in ['native_wgmma_dxa', 'triton_t1', 'triton_t2']:
        ax.plot(sizes, values(cases, implementation), 'o-', color=COLORS[implementation],
                label=NAMES[implementation], markersize=4)
    for size, case in zip(sizes, cases):
        if row(case, 'triton_t2')['status'] != 'PASS':
            label = 'T2 pending' if row(case, 'triton_t2')['status'] == 'NOT_RUN' else 'T2 timeout'
            ax.text(size, .04, label, ha='center', fontsize=8,
                    transform=ax.get_xaxis_transform(), color=COLORS['triton_t2'])
    ax.set_yscale('log')
    ax.set_ylabel('SimX device cycles (log scale)')
    scaling_axis(ax, sizes, 'Square GEMM dimension')
    ax.legend(frameon=False)
    finish(fig, 'fig1_gemm_cycles')

    fig, ax = plt.subplots(figsize=(6.5, 3.1))
    for implementation in ['triton_t1', 'triton_t2']:
        speedups = {pair['case_id']: pair['speedup'] for pair in DATA['pairs']
                    if pair['implementation'] == implementation}
        ax.plot(sizes, [speedups.get(case, np.nan) for case in cases], 'o-',
                color=COLORS[implementation], label=NAMES[implementation])
    ax.axhline(1, color='#555555', linestyle='--', linewidth=1, label='Native parity')
    ax.set_ylabel('Native cycles / Triton cycles')
    scaling_axis(ax, sizes, 'Square GEMM dimension')
    ax.set_ylim(bottom=0)
    ax.legend(frameon=False)
    finish(fig, 'fig2_gemm_speedup')

    fig, ax = plt.subplots(figsize=(6.5, 3.2))
    labels = ['T0\nSIMT', 'T1\nWGMMA', 'T2\nWGMMA + DXA', 'T2 tuned\nBK=64 + reuse', 'T3\nPipeline']
    for index, implementation in enumerate(['triton_t0', 'triton_t1', 'triton_t2']):
        measured = row('gemm_64', implementation)
        if measured['status'] == 'PASS':
            ax.bar(index, measured['device_cycles'], color=COLORS[implementation], width=.62)
            ax.annotate(f'{measured["device_cycles"]:,.0f}', (index, measured['device_cycles']),
                        xytext=(0, 5), textcoords='offset points', ha='center', fontsize=8)
    tuned = [r for r in load_records(ROOT/'experiments/results.jsonl')
             if r.get('implementation') == 'triton_t2_tile_reuse' and r['status'] == 'PASS']
    if tuned:
        cycles = tuned[-1]['performance']['device_cycles']
        ax.bar(3, cycles, color='#438d75', width=.62)
        ax.annotate(f'{cycles:,.0f}', (3, cycles), xytext=(0, 5), textcoords='offset points', ha='center', fontsize=8)
    ax.text(4, .08, 'not implemented', rotation=90, ha='center', color='#777777',
            transform=ax.get_xaxis_transform())
    native = row('gemm_64', 'native_wgmma_dxa')['device_cycles']
    ax.axhline(native, color='#555555', linestyle='--', label='Native')
    ax.set_xticks(range(5), labels=labels)
    ax.set_yscale('log')
    ax.set_ylabel('64³ GEMM device cycles (log scale)')
    ax.set_xlim(-.6, 4.6)
    ax.legend(frameon=False)
    finish(fig, 'fig3_gemm_ablation')


def attention_figures():
    sizes = [64, 128, 256, 512, 1024]
    fig, axes = plt.subplots(1, 2, figsize=(7.2, 3.2), sharey=True)
    for dimension, ax in zip([64, 128], axes):
        cases = [f'attention_s{size}_d{dimension}' for size in sizes]
        for implementation in ['native_unfused_tcu', 'triton_t0', 'triton_t2']:
            ax.plot(sizes, values(cases, implementation), 'o-', markersize=4,
                    color=COLORS[implementation], label=NAMES[implementation])
        ax.set_yscale('log')
        scaling_axis(ax, sizes, 'Sequence length S')
        ax.set_title(f'B=1, H=8, D={dimension}, causal')
        for size, case in zip(sizes, cases):
            if row(case, 'triton_t2')['status'] != 'PASS':
                ax.text(size, .03, 'TO', ha='center', transform=ax.get_xaxis_transform(), color=COLORS['triton_t2'])
    axes[0].set_ylabel('SimX device cycles (log scale)')
    axes[1].legend(frameon=False, fontsize=8)
    finish(fig, 'fig4_attention_cycles')

    fig, ax = plt.subplots(figsize=(6.5, 3.1))
    pairs = {pair['case_id']: pair['speedup'] for pair in DATA['pairs']
             if pair['case_id'].startswith('attention')}
    for dimension, color in [(64, '#2678b2'), (128, '#d9822b')]:
        ax.plot(sizes, [pairs.get(f'attention_s{size}_d{dimension}', np.nan) for size in sizes],
                'o-', color=color, label=f'D={dimension}')
    ax.axhline(1, color='#555555', linestyle='--', linewidth=1)
    scaling_axis(ax, sizes, 'Sequence length S')
    ax.set_ylabel('Native tensor cycles / Triton T2 cycles')
    ax.set_ylim(bottom=0)
    ax.legend(frameon=False)
    finish(fig, 'fig5_attention_speedup')


def counters_and_resources():
    fig, axes = plt.subplots(1, 2, figsize=(7.2, 3.2))
    first = row('gemm_64', 'triton_t1')
    second = row('gemm_64', 'triton_t2')
    x = np.arange(2)
    axes[0].bar(x-.17, [first['lsu_retired_traces'], second['lsu_retired_traces']], .34,
                color='#2678b2', label='LSU retired instructions')
    axes[0].bar(x+.17, [first['tcu_retired_uops'], second['tcu_retired_uops']], .34,
                color='#d9822b', label='TCU retired micro-ops')
    axes[0].set_xticks(x, ['T1', 'T2'])
    axes[0].set_ylabel('Retired events (distinct classes)')
    axes[0].set_title('64³ GEMM instruction mix')
    axes[0].legend(frameon=False, fontsize=7)
    axes[0].text(.5, -.23, f'T2: {second["dxa_transfers"]:,.0f} DXA completions',
                 ha='center', transform=axes[0].transAxes, fontsize=8)
    resource_rows = [first, second, row('attention_s64_d64', 'triton_t2'),
                     row('attention_s64_d128', 'triton_t2')]
    memory = [r['shared_bytes']/1024 for r in resource_rows]
    axes[1].bar(range(4), memory, color=['#d9822b', '#2678b2', '#438d75', '#438d75'])
    axes[1].axhline(16, color='#555555', linestyle='--', linewidth=1)
    axes[1].set_xticks(range(4), ['GEMM\nT1', 'GEMM\nT2', 'Attn\nD=64', 'Attn\nD=128'])
    axes[1].set_ylabel('Local memory per CTA (KiB)')
    axes[1].set_ylim(0, 18)
    axes[1].set_title('Resource bound; not measured occupancy')
    axes[1].text(.5, -.23, 'TCU/DXA utilization counters unavailable',
                 ha='center', transform=axes[1].transAxes, fontsize=8)
    finish(fig, 'fig6_counters_resources')


def compile_figure():
    records = [r for r in load_records(ROOT/'experiments/results.jsonl')
               if r.get('phase') == 'P6' and r.get('compiler_metrics', {}).get('compilation_hash') and r.get('case_id')]
    seen = set()
    points = []
    for record in sorted(records, key=timestamp):
        metrics = record['compiler_metrics']
        key = (record.get('job_id'), metrics.get('cache_directory'), metrics['compilation_hash'])
        cold = key not in seen
        seen.add(key)
        points.append((record['workload'], cold, metrics['code_size_bytes']/1024,
                       metrics['compile_time_ms']))
    fig, ax = plt.subplots(figsize=(6.5, 3.2))
    for workload, color in [('gemm', '#2678b2'), ('attention', '#d9822b')]:
        for cold, marker in [(True, 'o'), (False, 'x')]:
            selected = [point for point in points if point[0] == workload and point[1] == cold]
            if selected:
                ax.scatter([point[2] for point in selected], [point[3] for point in selected],
                           color=color, marker=marker, s=22, alpha=.65,
                           label=workload+' / '+('first hash in job' if cold else 'same hash reused'))
    ax.set_yscale('log')
    ax.set_xlabel('Device binary size (KiB)')
    ax.set_ylabel('Compiler API wall time (ms, log scale)')
    ax.legend(frameon=False, fontsize=7)
    finish(fig, 'fig7_compilation')


def coverage_figure():
    colors = {'PASS': '#438d75', 'TIMEOUT': '#d9ad48', 'FAIL': '#b94b4b', 'NOT_RUN': '#aaaaaa'}
    fig, axes = plt.subplots(1, 2, figsize=(7.2, 2.6), gridspec_kw={'width_ratios': [3, 5]})
    gemm = [f'gemm_{size}' for size in [64, 128, 256, 512, 1024, 2048]]
    for index, case in enumerate(gemm):
        status = row(case, 'triton_t2')['status']
        axes[0].barh(index, 1, color=colors.get(status, '#aaaaaa'))
        axes[0].text(.5, index, status, ha='center', va='center', fontsize=8)
    axes[0].set_yticks(range(6), [case.split('_')[1] for case in gemm])
    axes[0].invert_yaxis()
    axes[0].set_xticks([]); axes[0].set_title('GEMM T2, square N')
    sizes = [64, 128, 256, 512, 1024]
    for y, dimension in enumerate([64, 128]):
        for x, size in enumerate(sizes):
            status = row(f'attention_s{size}_d{dimension}', 'triton_t2')['status']
            axes[1].add_patch(plt.Rectangle((x-.48, y-.43), .96, .86, color=colors.get(status, '#aaaaaa')))
            axes[1].text(x, y, 'PASS' if status == 'PASS' else 'TO' if status == 'TIMEOUT' else status,
                         ha='center', va='center', fontsize=8)
    axes[1].set_xlim(-.5, 4.5); axes[1].set_ylim(1.5, -.5)
    axes[1].set_xticks(range(5), sizes); axes[1].set_yticks([0, 1], ['D=64', 'D=128'])
    axes[1].set_xlabel('Sequence length S'); axes[1].set_title('Causal attention T2')
    for ax in axes:
        ax.grid(False)
        for spine in ax.spines.values(): spine.set_visible(False)
    finish(fig, 'fig8_coverage')


gemm_figures()
attention_figures()
counters_and_resources()
compile_figure()
coverage_figure()
print(f'Wrote eight figures in PNG, PDF and SVG to {DEST}')
