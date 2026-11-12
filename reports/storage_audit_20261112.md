# Home storage audit — 2026-11-12

Read-only inventory requested after home reached its 2048 GiB hard quota.
Sizes are allocated space from `du` unless explicitly described as file bytes.
Other sessions were cleaning concurrently, so figures below record observations,
not an atomic filesystem snapshot. No other project's files were removed here.

## Attribution

This chat's Triton project occupied 574 MiB after cache compression, roughly
0.03% of the hard quota. Its source/reports are in home; execution uses compute
scratch. It cannot account for the roughly 2 TiB home usage. File ownership and
names do not identify which person or chat created other projects' outputs.

The major observed locations were:

| Location under /home/jameszhang23 | Observed size | Contents / decision |
| --- | ---: | --- |
| FlexLLM_Hetero_SpecDec/outputs/c00_scratch_archive_20261110 | about 692 GiB | Archived scratch trees; includes training checkpoints as well as FPGA work. Not all disposable. |
| FlexLLM_Hetero_SpecDec/outputs/four_online_32k_20261025 | about 292 GiB | Multiple OSD model/optimizer checkpoints plus exported parameters. |
| FlexLLM_Hetero_SpecDec/outputs/four_draft_top64_8k_20261018 | about 97 GiB | Historical experiment outputs; preserve required final checkpoints and metrics before cleanup. |
| FlexLLM_Hetero_SpecDec/.git | initially 233 GiB | Git reported 215.76 GiB of garbage, separate from 6.25 GiB of valid packs and 10.02 GiB loose objects. |
| .cache/huggingface | about 202 GiB | About 168 GiB model/download cache and 34 GiB dataset cache. |
| HMT_System_Tapa | about 106 GiB | Other project, including 66 GiB SpinQuant_HLS_NR and 26 GiB .git. |
| .conda | about 69 GiB | About 62 GiB environments and 7.6 GiB package cache. |
| brevitas_backup.tar.gz | 17952508335 bytes (16.72 GiB) | June 10 backup; delete only if that historical snapshot is no longer needed. |
| CS254/Triton_2_Vortex_Compiler | 574 MiB | Current project including dependencies, logs, evidence and Git. |

## Cleanup priorities

1. Remove abandoned Git temporary files only after checking their age and open
   use. `git count-objects -vH` explicitly classified hundreds of `tmp_pack_*`
   and `tmp_obj_*` files as garbage. Valid `pack-*.pack`, `*.idx`, refs, and
   ordinary object files must not be removed directly. Another operation
   removed much of the temporary garbage during this audit; do not apply the
   initial 215.76 GiB figure as a current deletion target.
2. Deduplicate the scratch archive against retained output trees. Its
   `four_online_32k_20261025` subtree is about 314 GiB and has a counterpart
   in the live outputs. Names/sizes alone do not prove byte equality. Check
   hashes and keep the required checkpoint, exported parameters, metrics and
   final hardware artifacts before removing a redundant copy.
3. If training will not resume from intermediate steps, old optimizer/training
   checkpoints are candidates. In live four_online, llama3b has three roughly
   40.38 GiB `checkpoint.pt` files (steps1505/2000/3532), qwen15b has three
   roughly 19.57 GiB files, and llama1b has three roughly 15.95 GiB files.
   These are valuable unique states until the required retained set is chosen.
4. The 16.72 GiB brevitas backup and unused downloaded model versions can be
   removed if those older states/models are no longer needed. Model cache
   removal requires a later download; do not delete caches needed by active
   work. Conda's 7.6 GiB package cache can be reviewed separately from installed
   environments; check hardlink/symlink usage rather than removing whole envs.

## Changes made by this chat

Only 132 retired Triton cache-copy directories were compressed, after comparing
all archived file hashes: 97632594 -> 22135904 bytes (75496690 bytes saved).
`experiments/archive_storage.json` records paths and archive hashes. Per-case
raw logs, generated C++/ELF, measured results and original documents remain
accessible. A quota-blocked zero-byte interruption record was repaired after
space recovered; its status is PREEMPTED, not PASS or TIMEOUT.

Quota dropped from 2048 to 1948 and then approximately 1837 GiB during the
inventory. This chat did not perform that roughly 211 GiB cleanup. The c00 T1
simulation remained active; its c04 copy had been preempted by Slurm.

At the subsequent check the quota had fallen further to approximately 1057
GiB. Some checkpoint paths listed above had already disappeared due to that
concurrent cleanup. Treat the table as the initial audit, not a current removal
list. The other project's existing `reports/checkpoint_archive_20261110`
records document the November 10 migration: verified whole-file transfer from
c00 scratch to home, followed by removal of the scratch source. Thus the
archived tree could contain the only remaining copy and should not be deleted
wholesale based on its name alone. This chat only read those records.

Final quota check after the external cleanup: approximately 609/2048 GiB used.
This chat did not delete other projects' archives, checkpoints or Git garbage.
The original Triton optimization goal also completed: all forty selected
measurements pass, the final c00 scratch cleanup651372 succeeded, and no Triton
compute jobs remain. See optimization/summary.md for the completed evaluation.
