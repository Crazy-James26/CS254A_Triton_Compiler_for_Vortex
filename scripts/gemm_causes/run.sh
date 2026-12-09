#!/bin/bash
# Measure why the compiled GEMM is faster than the hand-written kernel at tile
# depth 64 and slower at depth 8. Builds seven variants of the hand-written kernel,
# then runs them and six what-if rewrites of the compiled kernel on timed SimX.
# Records go to experiments/local/gemm_causes/records.jsonl.
# usage: scripts/gemm_causes/run.sh [sizes, default "64 128 256"]   (JOBS=5 by default)
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); project=$(cd "$here/../.." && pwd)
sizes=${1:-"64 128 256"}
#          name          TILE_KD A_REG NO_MCAST
variants=("k8_rs         8  1 0"   # the upstream kernel
          "k8_ss         8  0 0"
          "k8_rs_nomc    8  1 1"
          "k64_ss        64 0 0"   # baselines/vortex_native/gemm_deep, the reported control
          "k64_rs        64 1 0"
          "k64_ss_nomc   64 0 1"
          "k64_rs_nomc   64 1 1")
for variant in "${variants[@]}"; do "$here/build_native.sh" $variant; done
source "$project/scripts/local_env.sh"
{
  for n in $sizes; do
    for variant in "${variants[@]}"; do set -- $variant; echo "run_native.py $1 $n"; done
    for bk in 8 64; do
      for edits in base join nostepsync regacc regacc+nostepsync join+regacc+nostepsync; do
        echo "run_triton.py $edits $n $bk"
      done
    done
  done
} | xargs -P "${JOBS:-5}" -L 1 bash -c '"$0" -B "$1"/$2 $3 $4 ${5:-} > /dev/null || echo "FAILED: $2 $3 $4 ${5:-}"' "$python" "$here"

# Vortex also ships this kernel without multicast; run it as an independent check.
"$here/run_upstream.sh" "$sizes"
