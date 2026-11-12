# P6 — Evaluation and report

Status: COMPLETE under the recorded-status/evidence gate. Ten primary T2 cases
pass and six time out. RTL model compilation did not reach device execution.

## Implemented

The report pipeline selects the latest phase/source group for each fixed case,
then summarizes passing, non-warmup, seed-0 random timed runs by their median.
Missing measurements remain null. Warmups, functional steps, unsupported cases,
timeouts and scheduler preemption are not converted to cycle values. Speedups
require matching shape, input hashes, FP16/FP32 precision class, BHSD layout and
hardware configuration. All sixteen primary T2 cases need finalized statuses.

`reports/analyze.py` regenerates coverage, FLOPs/cycle, matched speedups, tile
ablations and selected-run links. `reports/plot_results.py` creates the six
required plot types plus compilation and coverage figures as PNG/PDF/SVG.
Figures show instruction counts and local resources in place of unavailable
utilization. The evaluation manifest hashes the raw JSONL.

## Verified

- c04 replication 645747 reproduced native 64³ at exactly 86043 cycles, agreeing
  with c00/c03. Node package/binary manifests are captured.
- 645785 passed ten CPU/runner tests, twelve device regressions, a multi-use
  carry observer, the exp ULP test and seven full-output attention checks. An old
  accumulator observed after dot is protected from an incorrect in-place update.
- 645784 used one warmup plus three measured trials for GEMM 64 and attention
  S=64/D=64; every repeated cycle value is identical. Larger cases generally
  have one sample; the CSV retains the actual count and cycle range.
- 645989 passed zeros/structured/constant and random seed 1 for GEMM 64 and
  attention S=64/D=64: eight additional checks.
- 645783 passed native/T2 GEMM 64/128/256/512 and T1 through 256. Larger probes
  explicitly time out. T2 512 takes 83137767 cycles; native takes 39007926.
- Extended T2 S=256 at both D values passed in 645882 after preserving preempted
  attempts and resubmitting. Native S=256/D=64 passed at 243929836 cycles;
  D=128 exhausted its 1800-second budget. There are five completed matched pairs.

## Results so far

Default 64³: native 86043, T0 4122386, T1 640643, T2 205457 cycles. T2 is much
faster than the initial compiler versions but slower than native multicast GEMM.

The fixed-64³ tile ablation retains 16384 TCU micro-ops in every case:

| BK | Reuse | Cycles | Local bytes | DXA transfers |
| ---: | --- | ---: | ---: | ---: |
| 8 | no | 295856 | 1920 | 512 |
| 16 | no | 205457 | 2304 | 256 |
| 32 | no | 150011 | 3072 | 128 |
| 64 | no | 130588 | 4608 | 64 |
| 64 | yes | 100803 | 3584 | 64 |

The tuned row is separate from default-BK16 curves. It changes K depth and
accumulator storage; it is not T3 or a pipeline result. Same-BK64 rows isolate
local reuse. Native remains faster even than this tuned small case.

## Failures and interpretation

Three c03 low-QOS jobs were preempted. Partial compiler artifacts and scheduler
logs were recovered as PREEMPTED records without correctness or cycles. Normal
queue retries were blocked by the user's existing memory quota; only our pending
jobs were resubmitted on available low-QOS nodes. The accounting database was
unreachable from compute, so recovery uses explicit slurmstepd messages.

RTL 645809 omitted a TLB package. 645884 then reached elaboration but fatalized
37 upstream warnings. 645988 retained warnings and generated C++, then failed
on missing ccache. 646042 supplied OBJCACHE=/GCC 11 and exposed a generated
out-of-bounds padding read. A strict guard in 646133 refused an incorrect match
count; reviewing all four equivalent processes fixed the guard. In 646153,
4100 independent selections validated zero-padding those four LSU temporaries,
then generated FPU DPI C++ exposed additional array-bounds errors. Stop without
disabling bounds checks or expanding to unreviewed generated-code changes.
All six failed stages are recorded. No RTL kernel execution occurred; no
upstream RTL or simulator source was edited. Numerical/performance conclusions
remain SimX results, and RTL validation remains a stated limitation.

## Final delivery and limits

646169 regenerated eight figure types as PNG/PDF/SVG and the complete data
tables. Figures were visually inspected, including the tuned/default distinction
and all sixteen coverage cells. 646180 independently verified 10 PASS / 6 TIMEOUT,
14 matched comparisons, raw-data hash, tensor encodings, dynamic tensor/DXA
counts, all figure files and report links, and byte-identical supplied documents.
GEMM 1024/2048 and attention S=512/1024 at both D values remain unverified.

The course report, reproduction instructions, CSVs and selected-run manifest are
in reports/ and experiments/summaries/. Cleanup jobs 646157/646158/646159
checksum-archived retired compiler/cache records on c00/c03/c04 and removed
unused intermediates, including 346548651 bytes of failed RTL generated objects.
The reusable environments, original documents and all raw logs remain. Final
verification also cleaned retired plotting scratch. T3, general Triton coverage,
RTL validation and board measurement remain explicit limitations.
