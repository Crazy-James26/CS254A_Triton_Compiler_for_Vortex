"""Record failed RTL build stages separately from numerical device experiments."""
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT/'scripts'))
from record_p0 import append

attempts = [
    ('645809', 'rtl', 'package_list', 'Unconditional VX_tlb_pkg import omitted from build inputs'),
    ('645884', 'rtl', 'rtl_lint', '37 pre-existing RTL warnings are fatal under the installed Verilator defaults'),
    ('645988', 'rtl', 'host_tool', 'Installed Verilator nested make assumes unavailable ccache'),
    ('646042', 'rtl', 'generated_model_bounds', 'Generated LSU response mux reads beyond VlWide<9>'),
    ('646133', 'rtl-pad', 'patch_guard', 'Reviewed generated file has four temporary declarations; strict two-match guard refused the edit'),
    ('646153', 'rtl-pad', 'generated_model_bounds', 'After proved LSU padding repair, generated FPU DPI code has additional array-bounds errors'),
]
records = []
for job, prefix, stage, reason in attempts:
    log = ROOT/f'experiments/runs/P6/{prefix}-{job}.log'
    assert log.exists()
    records.append(dict(run_id='rtl_build_'+job, phase='P6', workload='rtl_build',
        implementation='verilator_model', simulator='rtlsim', status='FAIL', execution_started=False,
        node='c04', job_id=job, stage=stage, reason=reason,
        vortex_commit='942e381aadd9660128470dc5c0d18ad27d7e0a4b',
        generated_model_modified=job == '646153', rtl_source_modified=False,
        performance=dict(device_cycles=None, retired_instructions=None),
        artifacts=dict(log=str(log), log_sha256=hashlib.sha256(log.read_bytes()).hexdigest())))
append(records)
print(f'Retained {len(records)} failed build stages; no RTL numerical result was produced')
