# SGLang on RTX Spark — Qwen4 + DFlash2

Reproducible **SGLang** bring-up for **NVIDIA RTX Spark** (Blackwell **SM 12.1**, Linux aarch64): Qwen4 NVFP4 + DFlash2, with a pinned upstream base, a small patch series, pip lock, and Docker/venv install paths (native Linux ARM64 or Windows ARM64 + WSL2).

**AGPL-3.0-only** for original packaging in this repo ([LICENSE](LICENSE), [NOTICE](NOTICE)). Upstream SGLang remains under its own license (typically Apache-2.0). **Model weights are not included.**

## What this is

| Piece | Role |
|---|---|
| `patches/` | Production patch series on `sgl-project/sglang` @ `a790f5cd` (PR [#55182](https://github.com/sgl-project/sglang/pull/55182) head) |
| `manifest/sglang-env.lock.txt` | Pinned pip freeze for a reproducible venv (CUDA 13.0 / torch 2.14.1+cu130) |
| `manifest/models.md` | Hugging Face repo IDs, revisions, and file SHA-256s (**weights not included**) |
| `Dockerfile` / `docker-compose.yml` | Image **recipe** only: clone base, apply patches, install lock — does **not** download models |
| `profiles/spark-qwen4.env.example` | Example serve flags for Qwen4 NVFP4 + DFlash2 (paths are placeholders) |

## Hardware target

- GPU: NVIDIA RTX Spark / Blackwell SM `12.1` (verified class: ~96 GiB)
- Guest: Ubuntu 24.04 aarch64 — **native Linux ARM64** or **Windows ARM64 + WSL2**
- CUDA toolkit alignment inside the venv: **13.0** (do not mix 13.5 compiler headers with `torch 2.14.1+cu130`)

Install prerequisites and both host paths: **[docs/install.md](docs/install.md)**.

## What is NOT included

- Model weights or draft checkpoints (tens of GiB) — download yourself from Hugging Face
- Host evidence, logs, rollback snapshots, or internal research notes
- Live-site promote / rollback operators
- Internal control-plane config, private prompts, or credentials
- Experimental / A/B-only patches (see [INVENTORY.md](INVENTORY.md))

## Build & run (high level)

Follow [docs/install.md](docs/install.md) for native Linux ARM64 vs WinARM64+WSL2 prerequisites, then:

```bash
export MODEL_HOST_DIR=/absolute/path/to/models
cp profiles/spark-qwen4.env.example .env
docker compose build    # no model pull
docker compose up       # 127.0.0.1:30000 by default
```

The image clones `sgl-project/sglang` at the pinned base, installs `manifest/sglang-env.lock.txt`, editable-installs from the clean base (keeps `0.0.0.dev1+ga790f5cd1`), then applies `patches/series`. Download weights separately ([manifest/models.md](manifest/models.md)).

## Patch series (production)

| Patch | Upstream | Purpose |
|---|---|---|
| `0001-…-sglang-55449.patch` | [sglang#55449](https://github.com/sgl-project/sglang/pull/55449) | Qwen4 streaming tool-call arguments |
| `0002-…-flash-attention-3297.patch` | port of [flash-attention#3297](https://github.com/Dao-AILab/flash-attention/pull/3297); submitted as [sglang#57392](https://github.com/sgl-project/sglang/pull/57392) | FA4 AuxData JIT fix on SM120 |

Details: [patches/README.md](patches/README.md).

## Contributing

PRs welcome here — this is the public contribution front-door. See [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/sync-model.md](docs/sync-model.md).

This tree is the shareable packaging surface only; host evidence and live-site operators are never published. Release hygiene: [docs/public-release-checklist.md](docs/public-release-checklist.md).
