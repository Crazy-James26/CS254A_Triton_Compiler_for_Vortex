# Repository delivery

The repository root is `Triton_2_Vortex_Compiler/`. The delivery prepared on
2026-11-18 retains the existing local Git history and commits the final R6–R10
source/evidence together with the complete Chinese report and repository guide.
The requested new commit message is `first commit`; it is not a history reset.

The destination is `https://github.com/Crazy-James26/CS254A_Triton_Compiler_for_Vortex.git`,
branch `main`. The origin URL uses HTTPS as requested. The current host's HTTPS
credential helper is not configured, so the initial push can use its existing
SSH authentication through a command-scoped Git URL rewrite. No credential is
stored in this repository, and the destination repository's visibility is not
changed.

## Included and excluded files

Included: compiler/runtime source, kernels, CPU/native baselines, regression
cases, job/analysis scripts, original documents, phase/round notes, frozen
inputs/configurations and result records, source snapshots, acceptance reports,
figures and retained generated-code evidence. Raw logs and failed, timed-out or
preempted attempts remain part of the evidence. Original documents retain their
recorded bytes. Existing committed per-run evidence is preserved. The
`.gitattributes` file disables line-ending conversion so that raw CSV/log and
source hashes survive cloning on other platforms. Whitespace in frozen evidence
is retained rather than reformatted.

Excluded by `.gitignore`: external upstream checkouts, Python environments,
ordinary build trees, caches, editor files, local credentials and `dist/`
delivery archives. The new CPU-scaling `scratch-evidence.tar.gz` bundles are
also excluded: they contain temporary runtime/build trees. The CPU-scaling
measurements, trial logs, runtime flags, hashes and counter checks are included.
Those scratch bundles remain available in the original home directory; a fresh
Git clone does not contain them. It also does not contain the laboratory's
toolchain, prepared node environments, removed scratch workspaces or unrelated
coursework checkouts.

Pinned source repositories are described in `environment.lock` and can be
retrieved with `scripts/bootstrap_sources.py`. The upstream project's own
licenses continue to apply to its source; this delivery does not assign a new
license to the imported kernels or dependency code.

## Evidence boundaries

The final measurement source hash is
`bd302af1536d6d996bbf413a13aabe4f9f115cc29708eec8ed29e66f7d4f9e68`.
The source files are archived in
`experiments/snapshots/R6_R10_delivery_source.tar.gz`; the immutable result
snapshot is `experiments/snapshots/R6_R10_delivery_results.jsonl`.
Their hashes and selections are recorded in
`reports/optimization_next/final_manifest.json`.

The old Git HEAD in an experiment record identifies the checkout base at the
time of the run. R6–R10 changes were then uncommitted and identified separately
by their full source hashes. The later `first commit` records the integrated
source and documentation; it does not change the historical provenance.
The frozen English report, original snapshots and their manifests are retained.
The Chinese report adds an account of all stages, including the final T3
GEMM1024 regression relative to the R5 selection.

`python3 scripts/verify_repository.py` performs a portable, read-only consistency
check without device execution. The original full numerical/binary/counter
audit remains `reports/optimization_next/delivery_verification.json`. Its
device checks are not rerun merely by creating a Git commit.

## Source package

After committing, create a package from exactly the tracked tree:

```bash
mkdir -p dist
git archive --format=tar.gz --prefix=CS254A_Triton_Compiler_for_Vortex/ \
  --output=dist/CS254A_Triton_Compiler_for_Vortex.tar.gz main
sha256sum dist/CS254A_Triton_Compiler_for_Vortex.tar.gz \
  > dist/CS254A_Triton_Compiler_for_Vortex.tar.gz.sha256
```

The package excludes `.git` and ignored working files and does not duplicate
itself inside the repository. After the push, GitHub's **Code → Download ZIP**
provides the same committed source tree; a Git clone additionally retrieves
the retained commit history. Local delivery packages stay in home under `dist/`.
