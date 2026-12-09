#!/bin/bash
# Run the GEMM kernel that ships with Vortex WITHOUT multicast
# (tests/regression/sgemm_tcu_wg_dxa, tile depth 8) on timed SimX, as an
# independent check of the NO_MCAST variant of kernel.cpp. The app makes its own
# inputs and checks its own output; only the application is built, the simulator
# is not rebuilt. Appends records to experiments/local/gemm_causes/records.jsonl.
# usage: scripts/gemm_causes/run_upstream.sh [sizes, default "64 128 256"]
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); project=$(cd "$here/../.." && pwd)
source "$project/scripts/local_env.sh"
app=sgemm_tcu_wg_dxa
directory=$TRITON_VORTEX_BUILD/tests/regression/$app
evidence=$project/experiments/local/gemm_causes; mkdir -p "$evidence/logs"
configs='-DVX_CFG_EXT_TCU_ENABLE -DVX_CFG_EXT_DXA_ENABLE -DVX_CFG_TCU_WGMMA_ENABLE -DVX_CFG_NUM_WARPS=16 -DVX_CFG_ISSUE_WIDTH=4'
make -C "$directory" "CONFIGS=$configs" > "$evidence/logs/build_upstream_nomc.log" 2>&1
for n in ${1:-64 128 256}; do
  log=$evidence/logs/upstream_${app}_$n.log
  (cd "$directory" && VORTEX_DRIVER=simx ./$app -m$n -n$n -k$n > "$log" 2>&1) || true
  "$python" - "$log" "$n" "$directory/kernel.vxbin" >> "$evidence/records.jsonl" <<'PY'
import hashlib, json, re, sys
text = open(sys.argv[1]).read()
perf = re.search(r'PERF: instrs=(\d+), cycles=(\d+)', text)
print(json.dumps(dict(kind='upstream_app', variant='sgemm_tcu_wg_dxa', N=int(sys.argv[2]),
                      passed='PASSED!' in text and perf is not None,
                      device_cycles=int(perf[2]) if perf else None,
                      retired_instructions=int(perf[1]) if perf else None,
                      kernel_sha256=hashlib.sha256(open(sys.argv[3], 'rb').read()).hexdigest(),
                      log=sys.argv[1].rsplit('/', 1)[1],
                      note='inputs and output check are the application\'s own')))
PY
done
