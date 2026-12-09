#!/bin/bash
# Rerun the measurements behind the course report on timed SimX and compare every
# cycle count with the recorded value (the simulator is deterministic).
#
# usage: scripts/reproduce_report.sh [quick|full]
#   quick  GEMM N and attention S up to 256: about 10 minutes on 12 cores
#   full   adds 512 and 1024 and the thread-loop tier T0: 2 to 4 hours on 12 cores
# JOBS=n sets the number of simulations that run at once (default: one per core).
# Run scripts/local_setup.sh first. Records are appended to experiments/local/, and
# only the records of this run are compared; scripts/report_results.py prints the
# tables again without rerunning anything.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); repo=$(cd "$here/.." && pwd)
mode=${1:-quick}; jobs=${JOBS:-$(nproc)}
case $mode in
  quick) sizes="64 128 256" ;;
  full)  sizes="64 128 256 512 1024" ;;
  *) echo "usage: $0 [quick|full]"; exit 2 ;;
esac
source "$repo/scripts/local_env.sh"
cd "$repo"

# The repository already holds records of earlier runs. Note where each record file
# ends now, so that the comparison only counts what this run adds.
mkdir -p build/local experiments/local/gemm_causes experiments/local/scaling_causes
lines() { if [ -f "$1" ]; then wc -l < "$1"; else echo 0; fi; }
printf '{"results.jsonl": %d, "gemm_causes/records.jsonl": %d, "scaling_causes/records.jsonl": %d}\n' \
  "$(lines experiments/local/results.jsonl)" "$(lines experiments/local/gemm_causes/records.jsonl)" \
  "$(lines experiments/local/scaling_causes/records.jsonl)" > build/local/report_run.json

# 1. Variants of the hand-written GEMM kernel. k64_rs_nomc (tile depth 64, A operand
#    in registers, no multicast) is the 100% reference of the report.
scripts/gemm_causes/build_native.sh k64_rs_nomc 64 1 1
scripts/gemm_causes/build_native.sh k64_rs      64 1 0
scripts/scaling_causes/build_native.sh k64_rs_nomc_prof 64 1 nomc 1

# 2. Runs outside the benchmark runner: the hand-written variants, the scaling study
#    (generated kernel at depth 64 and 128, tier T3) and the phase profiles.
list=$(mktemp)
for n in $sizes; do
  echo "gemm_causes/run_native.py k64_rs_nomc $n" >> "$list"
  echo "gemm_causes/run_native.py k64_rs $n" >> "$list"
  if [ "$n" -le 512 ]; then
    echo "scaling_causes/run_triton.py gemm base $n $n $n 64" >> "$list"
    echo "scaling_causes/run_triton.py gemm base $n $n $n 128" >> "$list"
    echo "scaling_causes/run_triton.py gemm t3 $n $n $n 64" >> "$list"
  fi
done
cat >> "$list" <<'JOBS'
scaling_causes/run_native.py k64_rs_nomc_prof 64 64 64
scaling_causes/run_triton.py gemm profile 64 64 64 64
scaling_causes/run_triton.py gemm profile 256 256 256 8
scaling_causes/run_triton.py gemm profile 256 256 256 64
JOBS
side=$(( jobs / 4 )); [ "$side" -lt 1 ] && side=1
(
  xargs -P "$side" -L 1 bash -c '"$0" -B "$1"/"${@:2}" > /dev/null 2>&1 || echo "FAILED: ${*:2}"' \
    "$python" "$here" < "$list"
  # Vortex's own kernel without multicast (tests/regression/sgemm_tcu_wg_dxa).
  upstream=""; for n in $sizes; do [ "$n" -le 512 ] && upstream="$upstream $n"; done
  scripts/gemm_causes/run_upstream.sh "$upstream"
) &

# 3. The benchmark cells of the report: hand-written and generated GEMM and attention,
#    and the tiers. T0 (thread loops, about an hour) only runs in full mode.
select=""
for n in $sizes; do
  select="$select --case gemm_$n --case attention_s${n}_d64 --case attention_s${n}_d128"
done
labels=""
if [ "$mode" = quick ]; then
  for label in vortex_depth8_multicast hand_depth64_multicast generated_depth8 generated_depth64 \
               tier_T1 tier_T3 hand_pipeline generated_attention; do
    labels="$labels --label $label"
  done
fi
status=0
"$python" scripts/local_matrix.py --manifest experiments/local/manifests/report.json \
  --jobs $(( jobs - side )) $select $labels || status=$?
wait
rm -f "$list"
[ "$status" = 0 ] || echo "some benchmark cells did not finish; see the lines above"

# 4. Compare with the recorded values.
"$python" scripts/report_results.py "$mode"
