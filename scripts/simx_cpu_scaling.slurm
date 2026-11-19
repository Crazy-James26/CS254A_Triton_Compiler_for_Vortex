#!/bin/bash
#SBATCH --job-name=triton-vortex-cpu-check
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c04
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --hint=nomultithread
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/cpu-check-%j.log
set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
source "$project/scripts/compute_env.sh"
export PYTHONPATH="$project" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
work=/scratch/jameszhang23/Triton_2_Vortex_Compiler/cpu-check-${SLURM_JOB_ID}
logs=$project/experiments/runs/cpu-scaling-${SLURM_JOB_ID}
mkdir -p "$work" "$logs"
cat "$TRITON_VORTEX_BUILD/sw/runtime/simx_config.stamp" "$TRITON_VORTEX_BUILD/sw/runtime/simx_rt_config.stamp" > "$logs/current-flags.txt"
sha256sum "$TRITON_VORTEX_BUILD"/sw/runtime/*.so > "$logs/current-libraries.sha256"
"$python" "$project/scripts/simx_cpu_scaling.py" --build "$TRITON_VORTEX_BUILD" --output "$logs" --label current
rsync -a --exclude=.git --exclude=third_party "$project/external/vortex/" "$work/vortex/"
ln -s /scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/third_party "$work/vortex/third_party"
"$python" - "$work/vortex/sim/common/simobject.h" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1])
s = p.read_text()
needle = '    if (count < 2) {\n'
assert s.count(needle) == 1
s = s.replace(needle, '    std::cerr << "SIMX_HOST_THREADS requested=" << num_workers << " domains=" << num_domains_ << " limit=" << mt_max_threads_ << " active=" << count << std::endl;\n'+needle)
p.write_text(s)
PY
diff -u "$project/external/vortex/sim/common/simobject.h" "$work/vortex/sim/common/simobject.h" > "$logs/host-diagnostic.patch" || test "$?" -eq 1
mkdir "$work/build"
cd "$work/build"
"$work/vortex/configure" --xlen=32 --tooldir=/home/jameszhang23/CS254/vortex-tools > "$logs/configure.log" 2>&1
for header in VX_config.h VX_types.h; do
    cmp "sw/$header" "$TRITON_VORTEX_BUILD/sw/$header"
done
cp "$TRITON_VORTEX_BUILD/sw/runtime/libvortex.so" sw/runtime/
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4 -DWGMMA_RS -DSIMX_MT=8'
make -j8 -C sw/runtime/simx "CONFIGS=$configs" > "$logs/build-mt.log" 2>&1
cat sw/runtime/simx_config.stamp sw/runtime/simx_rt_config.stamp > "$logs/mt-flags.txt"
sha256sum sw/runtime/*.so > "$logs/mt-libraries.sha256"
"$python" "$project/scripts/simx_cpu_scaling.py" --build "$work/build" --output "$logs" --label mt8
