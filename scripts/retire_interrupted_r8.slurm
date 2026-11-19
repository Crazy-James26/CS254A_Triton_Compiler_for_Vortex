#!/bin/bash
#SBATCH --job-name=triton-vortex-retire-interrupted
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=00:10:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/retire-interrupted-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
export PYTHONPATH="$project:$project/scripts${PYTHONPATH:+:$PYTHONPATH}"
"$python" - <<'PY'
import hashlib
import json
from pathlib import Path
import shutil
import tarfile
from optimization_round import PROJECT
from record_p0 import append

info=json.loads((PROJECT/'experiments/configs/R8_interruption_655958.json').read_text())
log=Path(info['scheduler_log']).read_text()
assert 'JOB 655958 ON c04 CANCELLED' in log and 'DUE TO PREEMPTION' in log
assert info['terminal_state']=='PREEMPTED'
work=Path('/scratch/jameszhang23/Triton_2_Vortex_Compiler/r8-655958-3')
directory=Path(info['metrics']).parent
metrics=json.loads(Path(info['metrics']).read_text())
assert '/r8-655958-3/' in metrics['cache_directory']
archive_dir=PROJECT/'experiments/runs/R8/archive-655958-3'
invocation=json.loads((archive_dir/'invocation.json').read_text())
assert invocation['scratch']==str(work) and not (directory/'result.json').exists()
case=next(c for c in json.loads((PROJECT/'benchmarks/cases/gemm.json').read_text())['cases'] if c['id']=='gemm_256')
control=next(c for c in json.loads((PROJECT/'experiments/configs/R8_controls.json').read_text())['cases'] if c['case_id']=='gemm_256' and c['implementation']=='triton_t1')
inputs={}
for name in ['a','b']:
    path=work/'cases'/directory.name/f'{name}.bin'
    if path.exists(): inputs[name]=hashlib.sha256(path.read_bytes()).hexdigest()
record=dict(run_id=directory.name,phase='R8',case_id='gemm_256',workload='gemm',
            shape=case['shape'],implementation='triton_t1',status='PREEMPTED',
            reason='Slurm preempted the allocation before output verification and timed counters',
            job_id='655958',node='c04',simulator='simx_timed',
            requested_timeout_seconds=1200,source_sha256=info['sibling_source_sha256'],
            dtype=control['dtype'],intermediate_precision=control['intermediate_precision'],
            hw_config_hash=control['hw_config_hash'],input_sha256=inputs,
            tuning=dict(control['tuning'],reuse_pointwise_state=True,repack_kmajor_b=False,inline_fp16_casts=True),
            host_resources=dict(array_job_id='655956',array_task_id='3',requested_cpus='8',requested_memory_mb='1024',affinity=None),
            compiler_metrics=metrics,performance=dict(device_cycles=None,retired_instructions=None,
              lsu_retired_traces=None,tcu_retired_uops=None,dxa_transfers=None,dxa_gmem_reads=None,dxa_lmem_writes=None,
              compile_time_ms=metrics['compile_time_ms'],simulator_wall_time_ms=None),
            artifacts=dict(log=str(directory/'run.log'),binary=str(directory/'gemm.vxbin'),scheduler_log=info['scheduler_log']))
(directory/'result.json').write_text(json.dumps(record,indent=2)+'\n')
append([record])
archive=archive_dir/'compilation.tar.gz'
with tarfile.open(archive,'w:gz') as output:
    for name in ['compile','triton-cache']:
        output.add(work/name,arcname=name,filter=lambda entry:None if entry.name.endswith('.o') else entry)
with tarfile.open(archive) as source: assert source.getnames()
digest=hashlib.sha256(archive.read_bytes()).hexdigest()
shutil.rmtree(work)
(archive_dir/'cleanup.json').write_text(json.dumps(dict(source=str(work),archive=str(archive),archive_sha256=digest,cleaned=True,runner_returncode=None,interruption='PREEMPTED'),indent=2)+'\n')
print(record['run_id'],'PREEMPTED recorded; compilation archived and own scratch retired')
PY
