# Repository layout

Canonical layout for this repository. Keep additions reproducible and free of host-specific or secret material.

## Paths

| Path | Notes |
|---|---|
| `LICENSE` / `NOTICE` | AGPL-3.0-only packaging; upstream attribution |
| `README.md` / `CONTRIBUTING.md` | Project overview and contribution guide |
| `INVENTORY.md` / `MANIFEST.md` | Scope and layout |
| `docs/install.md` | Native Linux ARM64 + WinARM64/WSL2 install |
| `docs/public-release-checklist.md` | Maintainer release hygiene |
| `docs/sync-model.md` | Contribution flow overview |
| `scripts/check-boundary.sh` | Reject weight blobs and forbidden fingerprints |
| `scripts/apply-patches.sh` | Used by the Dockerfile |
| `scripts/allowlist.txt` | Machine-readable publish path list |
| `.github/workflows/boundary-and-patches.yml` | PR / push CI |
| `.coderabbit.yaml` | CodeRabbit Free OSS config |
| `.dockerignore` | Keep weights out of the build context |
| `Dockerfile` / `docker-compose.yml` | Image recipe + local Compose |
| `patches/` | Production series only |
| `manifest/` | Lock, BASE pin, model ID/digest docs |
| `profiles/*.env.example` | Placeholder paths only |

## Do not add

```text
**/*.safetensors
**/*.gguf
**/.env
**/evidence/**
**/research/**
**/rollback-*/
**/experimental/**
**/*secret*
```

## Tree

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
.github/workflows/
docs/
manifest/
patches/
profiles/
scripts/
```
