# Manifest — public repository layout

Canonical layout for this repository root. Additions should stay general, reproducible, and free of host-specific or internal-only material.

## Include

| Path | Notes |
|---|---|
| `LICENSE` | AGPL-3.0-only |
| `NOTICE` | Upstream Apache vs packaging AGPL layering |
| `README.md` | Public surface |
| `CONTRIBUTING.md` | How to contribute |
| `INVENTORY.md` | Included / not included |
| `MANIFEST.md` | This layout |
| `docs/install.md` | Native Linux ARM64 + WinARM64/WSL2 install paths |
| `docs/public-release-checklist.md` | Release hygiene |
| `docs/sync-model.md` | High-level contribution / maintainer sync overview |
| `scripts/check-boundary.sh` | Fail on forbidden content patterns / weight files |
| `scripts/apply-patches.sh` | Used by Dockerfile |
| `scripts/allowlist.txt` | Machine-readable publish paths |
| `github-workflows/public-boundary-and-patches.yml` | Template for public CI |
| `.github/workflows/` | Installed CI (if present) |
| `.coderabbit.yaml` | OSS reviews |
| `.dockerignore` | Keep weights out of build context |
| `Dockerfile` / `docker-compose.yml` | Image recipe + local compose |
| `patches/` | Production series only |
| `manifest/` | Lock, BASE pin, model ID/digest docs |
| `profiles/*.env.example` | Placeholder paths only |

## Exclude

```text
**/*.safetensors
**/*.gguf
**/.env
**/evidence/**
**/research/**
**/rollback-*/
**/experimental/**
**/*secret*
live-site operator scripts
host-specific profiles with absolute paths
```

## Layout

```text
LICENSE
NOTICE
README.md
CONTRIBUTING.md
INVENTORY.md
MANIFEST.md
.coderabbit.yaml
.dockerignore
Dockerfile
docker-compose.yml
docs/
manifest/
patches/
profiles/
scripts/
github-workflows/   # templates; install public CI into .github/workflows/
```
