# Workflow templates

These files are **templates**. GitHub only runs workflows from `.github/workflows/` at the repository root.

| Template | Install into | Purpose |
|---|---|---|
| `public-boundary-and-patches.yml` | This repo’s `.github/workflows/` | PR CI: boundary check + `git apply --check` |

Copy the public template into `.github/workflows/` (already installed as `boundary-and-patches.yml` when present). Do not commit secrets into workflow files.
