"""Independent checks on delivered measurements, artifacts and document copies."""
import ast
import csv
import hashlib
import json
from pathlib import Path
import re
import statistics
import struct
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from benchmarks.records import load_records
from benchmarks.compare import matched_speedup
from backend.vortex.binary import wgmma_instructions

raw = ROOT/'experiments/snapshots/P0_P6_results.jsonl'
if not raw.exists(): raw = ROOT/'experiments/results.jsonl'
records = load_records(raw)
by_id = {record['run_id']: record for record in records}
summary = json.loads((ROOT/'experiments/summaries/final_results.json').read_text())
manifest = json.loads((ROOT/'reports/evaluation_manifest.json').read_text())
assert not manifest['provisional']
assert manifest['raw_results_sha256'] == hashlib.sha256(raw.read_bytes()).hexdigest()
primary = [r for r in summary['rows'] if r['primary'] and r['implementation'] == 'triton_t2']
assert len(primary) == 16
assert sum(r['status'] == 'PASS' for r in primary) == 10
assert sum(r['status'] == 'TIMEOUT' for r in primary) == 6
for row in primary:
    chosen = [by_id[run] for run in row['run_ids'].split(';')]
    if row['status'] != 'PASS':
        assert row['device_cycles'] is None
        assert all(r['status'] == 'TIMEOUT' and r.get('reason') for r in chosen)
        continue
    for record in chosen:
        assert record['correctness']['passed'] and not record.get('warmup')
        metrics = record['compiler_metrics']
        assert record['performance']['tcu_retired_uops'] == metrics['expected_tcu_retired_uops']
        assert record['performance']['dxa_transfers'] == metrics['expected_dxa_transfers']
        binary = Path(record['artifacts']['binary'])
        assert binary.is_file()
        encoded = wgmma_instructions(binary.with_name('kernel.elf').read_bytes())
        assert encoded and all(word['input_format'] == 2 and word['output_format'] == 0 for word in encoded)
    cycles = [r['performance']['device_cycles'] for r in chosen]
    assert statistics.median(cycles) == row['device_cycles']

pairs = list(csv.DictReader((ROOT/'experiments/summaries/matched_speedups.csv').open()))
for pair in pairs:
    native = [by_id[run] for run in pair['native_run_ids'].split(';')]
    compiled = [by_id[run] for run in pair['triton_run_ids'].split(';')]
    for one in native:
        for two in compiled: matched_speedup(one, two)
    expected = statistics.median(r['performance']['device_cycles'] for r in native)/statistics.median(
        r['performance']['device_cycles'] for r in compiled)
    assert abs(expected-float(pair['speedup'])) < 1e-12

for source in ['backend', 'baselines', 'benchmarks', 'kernels', 'scripts', 'tests', 'reports']:
    for path in (ROOT/source).rglob('*.py'):
        ast.parse(path.read_text(), filename=str(path))
for path in (ROOT/'scripts').iterdir():
    if path.suffix in {'.sh', '.slurm'} or path.name == 'verilator_with_warnings':
        subprocess.run(['bash', '-n', str(path)], check=True)

for entry in json.loads((ROOT/'doc/source_manifest.json').read_text()):
    assert hashlib.sha256((ROOT/entry['path']).read_bytes()).hexdigest() == entry['sha256']
copies = [('doc/Triton_Compiler_for_Vortex_Proposal.pdf',
           '/home/jameszhang23/.codex/attachments/a07b7875-fd2e-4aa4-ae18-56e4d0ec3678/Triton_Compiler_for_Vortex_Proposal.pdf'),
          ('doc/Triton Compiler for Vortex Implementation Plan.md',
           '/home/jameszhang23/.codex/attachments/3ebd38f7-fb64-4d64-a1e8-75ff658a13a2/Pasted text.txt')]
for target, original in copies: assert (ROOT/target).read_bytes() == Path(original).read_bytes()

documents = [ROOT/'README.md', ROOT/'doc/goals.md', *list((ROOT/'reports').glob('*.md'))]
for document in documents:
    for link in re.findall(r'\]\(([^)]+)\)', document.read_text()):
        if link.startswith(('http:', 'https:', '#')): continue
        assert (document.parent/link.split('#')[0]).exists(), (document, link)
for index in range(1, 9):
    matches = list((ROOT/'reports/figures').glob(f'fig{index}_*.png'))
    assert len(matches) == 1
    path = matches[0]
    content = path.read_bytes()
    assert content[:8] == b'\x89PNG\r\n\x1a\n'
    width, height = struct.unpack('>II', content[16:24])
    assert width > 500 and height > 200
    assert path.with_suffix('.pdf').read_bytes().startswith(b'%PDF-')
    ET.parse(path.with_suffix('.svg'))
for line in (ROOT/'experiments/cleanup.jsonl').read_text().splitlines(): json.loads(line)
print(json.dumps(dict(status='PASS', primary_pass=10, primary_timeout=6,
                      matched_speedups=len(pairs), figures=8, formats=3,
                      original_documents_byte_identical=True), indent=2))
