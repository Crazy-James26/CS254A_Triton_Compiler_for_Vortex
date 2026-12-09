#!/bin/bash
# Scaling study: why the cycle ratios in the results tables change with tile depth,
# multicast and problem size. Builds the hand-written GEMM variants, then runs them
# and the compiled kernels on timed SimX, plain and with in-kernel phase timing.
# Records go to experiments/local/scaling_causes/records.jsonl; summarize.py reads them.
# usage: scripts/scaling_causes/run.sh [stage ...]   stages: build small large attention pipeline  (JOBS=8)
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); project=$(cd "$here/../.." && pwd)
stages=${*:-"build small large attention"}
#          name         TILE_KD A_REG mode
variants=("k64_rs_nomc  64 1 nomc"    # the fastest hand-written variant
          "k64_rs_sync  64 1 sync"    # rendezvous of the cluster, no multicast
          "k64_rs       64 1 mcast"
          "k64_ss       64 0 mcast"   # the reported depth-64 control
          "k8_rs_nomc   8  1 nomc"
          "k8_rs_sync   8  1 sync"
          "k8_rs        8  1 mcast")  # the upstream kernel, the reported depth-8 control
source "$project/scripts/local_env.sh"
jobs=$(mktemp)
for stage in $stages; do case $stage in
  build)
    for variant in "${variants[@]}"; do
      set -- $variant
      "$here/build_native.sh" "$1" "$2" "$3" "$4" 0
      "$here/build_native.sh" "${1}_prof" "$2" "$3" "$4" 1
    done ;;
  small|large)
    sizes="64 128 256"; [ $stage = large ] && sizes="512"
    for n in $sizes; do
      for variant in "${variants[@]}"; do
        set -- $variant
        echo "run_native.py $1 $n $n $n" >> "$jobs"; echo "run_native.py ${1}_prof $n $n $n" >> "$jobs"
      done
      for bk in 8 16 32 64; do
        for edits in base profile; do echo "run_triton.py gemm $edits $n $n $n $bk" >> "$jobs"; done
      done
      for bk in 8 64; do echo "run_triton.py gemm noloop $n $n $n $bk" >> "$jobs"; done
    done
    if [ $stage = small ]; then
      # One 64 x 64 output, deeper and deeper K: separates what a block pays once
      # from what it pays per K tile.
      for k in 128 256 512 1024; do
        for name in k64_rs_nomc k64_ss k8_rs k8_rs_nomc; do echo "run_native.py $name 64 64 $k" >> "$jobs"; done
        for bk in 8 64; do echo "run_triton.py gemm base 64 64 $k $bk" >> "$jobs"; done
      done
    fi ;;
  attention)
    for d in 64 128; do for s in 64 128 256; do
      for edits in base profile noloop; do echo "run_triton.py attention $edits $s $d" >> "$jobs"; done
    done; done
    echo "run_triton.py attention profile 512 64" >> "$jobs" ;;
  pipeline)
    # Why T3 is slower than T2: T3 at four depths, T2 launched with T3's local-memory
    # footprint (two blocks at once), and T2 at depth 128 (the same footprint).
    for n in 64 128 256 512; do
      for bk in 8 16 32 64; do echo "run_triton.py gemm t3 $n $n $n $bk" >> "$jobs"; done
      for edits in t3+profile t3+relax lmem6656 lmem6656+profile; do echo "run_triton.py gemm $edits $n $n $n 64" >> "$jobs"; done
      echo "run_triton.py gemm t3+profile $n $n $n 32" >> "$jobs"
      echo "run_triton.py gemm base $n $n $n 128" >> "$jobs"
    done ;;
esac; done
if [ -s "$jobs" ]; then
  xargs -P "${JOBS:-8}" -L 1 bash -c '"$0" -B "$1"/"${@:2}" > /dev/null 2>&1 || echo "FAILED: ${*:2}"' "$python" "$here" < "$jobs"
fi
rm -f "$jobs"
