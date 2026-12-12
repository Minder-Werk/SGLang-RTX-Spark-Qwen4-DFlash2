# Release hygiene checklist

Use this before tagging a release, publishing a container recipe update, or advertising a new demo revision. Keep every published path generic: no hostnames, usernames, internal tickets, private repo names, or live-site operations.

## A. Content boundary

- [ ] Tree matches the intended public layout (see [MANIFEST.md](../MANIFEST.md)); no evidence dumps, research notes, or live-site operator scripts.
- [ ] Boundary scanner passes: `bash scripts/check-boundary.sh .`
- [ ] No weight binaries (`.safetensors`, large checkpoints) or HF cache dirs in Git or the Docker build context (`.dockerignore` present).
- [ ] No tokens, PATs, secret-bearing `.env` files, private service URLs, or internal prompts.
- [ ] README states clearly: weights are not included; custom model code needs operator review (`--trust-remote-code`).

## B. License and attribution

- [ ] AGPL-3.0-only `LICENSE` + `NOTICE` retained (org copyright year/name current).
- [ ] NOTICE states upstream SGLang / patches remain under their own (typically Apache-2.0) terms.
- [ ] Upstream notices and model-card / HF licenses reviewed for the chosen checkpoints.
- [ ] Patch messages do not claim ownership of upstream PR authorship; upstream links remain.

## C. Reproducibility

- [ ] `manifest/BASE.md` commit still fetchable from `sgl-project/sglang` (or a documented mirror tag).
- [ ] `git apply --check` succeeds for `patches/series` on that base.
- [ ] Docker build completes on aarch64 **without** mounting models (recipe-only smoke).
- [ ] Lock file still resolves on PyPI (or a documented wheel mirror); CUDA / torch pins called out.
- [ ] Docs list minimum host resources (VRAM, RAM/swap for large shard `mmap`).

## D. GitHub / automation

- [ ] Default branch protected as desired.
- [ ] CodeRabbit installed; [`.coderabbit.yaml`](../.coderabbit.yaml) present for Free OSS reviews.
- [ ] Public CI from [`.github/workflows/boundary-and-patches.yml`](../.github/workflows/boundary-and-patches.yml) (or the template under `github-workflows/`) is green on a sample PR.
- [ ] Optional: container registry publish job still **without** baking weights; tag with base commit + patch-series hash.
- [ ] README links upstream SGLang Qwen4 work and carried patches.

## E. Human gates

- [ ] Owner approval for release name / description / marketing wording.
- [ ] Docs stay offline-build oriented (no implication of access to a live shared GPU service).
- [ ] Checkpoint naming / model cards acceptable for a public audience.

When A–E are checked, tag or announce the revision.
