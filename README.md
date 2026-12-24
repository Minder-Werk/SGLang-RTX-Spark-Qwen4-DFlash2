# SGLang on RTX Spark — Qwen4 + DFlash2

Reproducible **SGLang** packaging for **NVIDIA RTX Spark** (Blackwell **SM 12.1**, Linux aarch64): Qwen4 NVFP4 + DFlash2, with a pinned upstream base, a small patch series, a pip lock, and Docker / venv install paths (native Linux ARM64 or Windows ARM64 + WSL2).

**AGPL-3.0-only** for original packaging in this repository ([LICENSE](LICENSE), [NOTICE](NOTICE)). Upstream SGLang remains under its own license (typically Apache-2.0). **Model weights are not included.**

## Contents

| Path | Role |
|---|---|
| `patches/` | Patch series on `sgl-project/sglang` @ `a790f5cd` ([PR #55182](https://github.com/sgl-project/sglang/pull/55182) head) |
| `manifest/sglang-env.lock.txt` | Pinned pip freeze (CUDA 13.0 / `torch 2.14.1+cu130`) |
| `manifest/models.md` | Hugging Face repo IDs, revisions, and file SHA-256s (**weights not shipped**) |
| `Dockerfile` / `docker-compose.yml` | Image **recipe**: clone base, install lock, apply patches — does **not** download models |
| `profiles/spark-qwen4.env.example` | Example serve flags (placeholder model paths) |

## Hardware target

- GPU: NVIDIA RTX Spark / Blackwell SM `12.1` (large-VRAM class; demo profile assumes on the order of ~96 GiB)
- Guest OS: Ubuntu 24.04 aarch64 — **native Linux ARM64** or **Windows ARM64 + WSL2**
- CUDA alignment in the venv: **13.0** (do not mix 13.5 compiler headers with `torch 2.14.1+cu130`)

Full prerequisites for both install paths: **[docs/install.md](docs/install.md)**.

## Out of scope

- Model weights or draft checkpoints — download separately from Hugging Face
- Production deploy / promote / rollback tooling for a live shared service
- Secrets, credentials, or internal operational notes
- Experimental or A/B-only patches (see [INVENTORY.md](INVENTORY.md))

## Quick start

```bash
export MODEL_HOST_DIR=/absolute/path/to/models
cp profiles/spark-qwen4.env.example .env   # then edit MODEL paths if needed
docker compose build                       # no model pull
docker compose up                          # 127.0.0.1:30000 by default
```

The image clones `sgl-project/sglang` at the pinned base, installs `manifest/sglang-env.lock.txt`, editable-installs from the clean base (keeps `0.0.0.dev1+ga790f5cd1`), then applies `patches/series`. Download weights using [manifest/models.md](manifest/models.md).

> **Before `docker compose up`:** download the weights listed in [manifest/models.md](manifest/models.md) into the directory pointed at by `MODEL_HOST_DIR` — the container runs fully offline and will fail to start without them. The first `docker compose build` clones the pinned SGLang tree and installs the full pip lock, so expect it to take a while on first run.

## Security: replace `orjson` in existing installs

The lock in earlier versions of this repository installs `orjson 3.13.0`. That is the latest release and it has [unpatched vulnerabilities](https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/), one of them rated critical ([CVE-2026-120506](https://github.com/advisories/GHSA-x24x-6cph-g679)). SGLang uses it to read requests and write responses. The lock now has `meteorjson`, a maintained fork that SGLang [also switched to](https://github.com/sgl-project/sglang/pull/57401).

- **Docker:** pull this repository, then run `docker compose build` and `docker compose up -d`. This replaces the container; a plain `docker compose restart` would keep the old one, with `orjson` in it.
- **venv:** stop the server, run the commands below in the venv, and start it again.

```bash
pip uninstall -y orjson
pip install --no-deps meteorjson==3.13.0 meteorjson-orjson==0.1.0
python -c "import orjson; print(orjson.__name__)"   # must print: meteorjson
```

`pip check` then still reports that `sglang` requires `orjson`. That is expected: the pinned SGLang version names the old package, and `meteorjson-orjson` redirects its imports. The fork is maintained until 31 May 2027.

## Patch series

| Patch | Upstream | Purpose |
|---|---|---|
| `0001-…-sglang-55449.patch` | [sglang#55449](https://github.com/sgl-project/sglang/pull/55449) | Qwen4 streaming tool-call arguments |
| `0002-…-flash-attention-3297.patch` | [flash-attention#3297](https://github.com/Dao-AILab/flash-attention/pull/3297); submitted as [sglang#57392](https://github.com/sgl-project/sglang/pull/57392) | FA4 AuxData JIT fix on SM120 |

Details: [patches/README.md](patches/README.md).

## Contributing

PRs are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Release checklist for maintainers: [docs/public-release-checklist.md](docs/public-release-checklist.md).
