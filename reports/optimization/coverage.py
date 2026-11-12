"""List the complete size/implementation matrix, including missing baselines."""

from collections import Counter
import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
VARIANTS = ['native', 'triton_t0', 'triton_t1', 'triton_t2', 'triton_t3']
LABELS = ['Native', 'naive / T0', 'T1', 'T2', 'T3']


def main():
    manifest = json.loads((OUT/'evaluation.json').read_text())
    selected = {(r['case_id'], r['implementation']): r for r in manifest['results']}
    with (ROOT/'experiments/summaries/final_results.csv').open() as stream:
        historical = {(r['case_id'], r['implementation']): r for r in csv.DictReader(stream)}
    cases = [('gemm', f'gemm_{n}', str(n)) for n in [64, 128, 256, 512, 1024]]
    cases += [('attention', f'attention_s{s}_d{d}', f'{s} / {d}')
              for d in [64, 128] for s in [64, 128, 256, 512, 1024]]
    rows = []
    for workload, case, shape in cases:
        for variant in VARIANTS:
            impl = ('native_wgmma_dxa' if workload == 'gemm' else 'native_unfused_tcu') if variant == 'native' else variant
            item = selected.get((case, impl))
            old = historical.get((case, impl))
            row = dict(workload=workload, case_id=case, shape=shape, implementation=impl,
                       variant=variant, status='NOT_RUN', device_cycles=None,
                       source='no timed run in the delivered datasets', run_ids='')
            if item:
                row.update(status='PASS', device_cycles=int(item['device_cycles']),
                           source='optimization selection; phase '+item['representative']['phase'],
                           run_ids=';'.join(item['run_ids']))
            elif old:
                row.update(status=old['status'],
                           device_cycles=int(float(old['device_cycles'])) if old['device_cycles'] else None,
                           source='historical P0-P6 snapshot; phase '+old['phase'],
                           run_ids=old['run_ids'])
            assert (row['status'] == 'PASS') == (row['device_cycles'] is not None)
            rows.append(row)
    with (OUT/'coverage.csv').open('w') as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)
    counts = Counter(r['status'] for r in rows)
    lines = ['# Full size and baseline coverage', '',
             'Cycles below are timed SimX millions (six decimals preserve integer cycles), not RTL/board data.',
             'GEMM uses square M=N=K; attention uses B=1, H=8, causal masking.', '',
             'Native means handwritten WGMMA+DXA GEMM or unfused TCU attention. It is distinct from naive/T0 SIMT.',
             'T1 uses WGMMA without DXA; T2 uses serial DXA; T3 uses two-stage DXA.', '',
             f'Complete matrix: {len(rows)} cells; '+', '.join(f'{k}={counts[k]}' for k in ['PASS', 'NOT_RUN', 'TIMEOUT'])+'.',
             'The earlier 40/40 gate covers only GEMM Native/T1/T2/T3 and attention T2/T3.',
             'It does not establish complete baseline/ablation coverage.', '',
             'NOT_RUN means no measurement. TIMEOUT means a historical attempt did not finish within its recorded budget;',
             'it is not a claim that the case cannot complete. Large historical baselines were not rerun in R1-R5.', '']
    indexed = {(r['case_id'], r['variant']): r for r in rows}
    for workload in ['gemm', 'attention']:
        lines += ['## '+workload, '', '| '+('N' if workload == 'gemm' else 'S / D')+' | '+' | '.join(LABELS)+' |',
                  '| --- | '+' | '.join(['---:']*len(VARIANTS))+' |']
        for kind, case, shape in cases:
            if kind != workload:
                continue
            values = []
            for variant in VARIANTS:
                row = indexed[(case, variant)]
                values.append(f'{row["device_cycles"]/1e6:.6f}' if row['status'] == 'PASS' else row['status'])
            lines.append('| '+shape+' | '+' | '.join(values)+' |')
        lines.append('')
    lines += ['Attention T1 has no timed measurements in these datasets; this is a missing ablation, not an unsupported classification.',
              'Native attention is unfused, so comparison with fused Triton attention includes algorithm/fusion differences.',
              'GEMM T1 at 1024 retains conservative synchronization; smaller selected T1 rows enable readonly synchronization tuning.',
              '2048 GEMM is excluded at the user\'s request. Exact cycles, source phases and run IDs are in coverage.csv.', '']
    (OUT/'coverage.md').write_text('\n'.join(lines))
    print(dict(counts))


if __name__ == '__main__':
    main()
