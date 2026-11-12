#!/bin/bash
#SBATCH --job-name=triton-vortex-p0-check
#SBATCH --partition=batch
#SBATCH --account=jcgroup
#SBATCH --qos=low
#SBATCH --nodelist=c00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=00:45:00
#SBATCH --output=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler/experiments/runs/P0/verify-%j.log

set -euo pipefail
project=/home/jameszhang23/CS254/Triton_2_Vortex_Compiler
work=${P0_WORK:?set P0_WORK to the successful native scratch directory}
case "$work" in /scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-*) ;; *) exit 1;; esac
source "$project/scripts/host_env.sh"
export CCACHE_DISABLE=1 MAKEFLAGS="-j${SLURM_CPUS_PER_TASK}"
logdir="$project/experiments/runs/P0/verify-${SLURM_JOB_ID}"
mkdir -p "$logdir"
tools=/home/jameszhang23/CS254/vortex-tools
for variant in ordinary tensor_dxa; do
    build="$work/build32_$variant"
    app=sgemm
    configs=
    opts=-n64
    if [ "$variant" = tensor_dxa ]; then
        app=sgemm_tcu_wg_dxa_mcast
        configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'
        opts='-m64 -n64 -k64'
    fi
    cd "$build"
    "$work/vortex/configure" --xlen=32 --tooldir="$tools" > "$logdir/${variant}_configure.log" 2>&1
    python3 ci/gen_config.py --config="$work/vortex/VX_config.toml" --resolved \
        --cflags="$configs -DVX_CFG_XLEN=32" > "$logdir/${variant}_resolved_flags.txt"
    "$tools/llvm-vortex/bin/llvm-readelf" -h -s "tests/regression/$app/kernel.elf" \
        > "$logdir/${variant}_elf.txt"
    rg '__vx_kentry_kernel_main' "$logdir/${variant}_elf.txt"
    for repeat in 1 2; do
        timeout --kill-after=10 600 env CONFIGS="$configs" ./ci/blackbox.sh \
            --driver=simx --app="$app" --args="$opts" \
            > "$logdir/${variant}_repeat${repeat}.log" 2>&1
        rg 'PASSED!' "$logdir/${variant}_repeat${repeat}.log"
    done
done
python3 "$project/scripts/record_p0.py"
du -sh "$work" > "$logdir/scratch_usage.txt"
# Download caches are expendable; the installed frontend and build stay in use.
cache=/scratch/jameszhang23/Triton_2_Vortex_Compiler/frontend-643911/pip-cache
if [ -d "$cache" ]; then
    du -sh "$cache" > "$logdir/cleanup.log"
    rm -rf -- "$cache"
fi
printf '%s\n' PASS > "$logdir/status.txt"
