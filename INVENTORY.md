# Scope

What this repository is intended to ship, and what belongs elsewhere.

## In scope

| Asset | Notes |
|---|---|
| Production patches (`0001`, `0002`, `series`) | Upstream PR diffs / ports for the pinned SGLang base |
| `manifest/sglang-env.lock.txt` | Public PyPI pins (aarch64 / CUDA 13.0 oriented) |
| Model IDs, revisions, SHA-256 table | Integrity for operator downloads — not the weights themselves |
| Example serve profile | Flags and placeholder paths only |
| Dockerfile / Compose | Recipe-only image; no weight `COPY` |
| LICENSE / NOTICE / docs | AGPL packaging + upstream attribution |
| `.coderabbit.yaml` + CI | Free OSS review and boundary / patch checks |

## Out of scope

| Category | Why |
|---|---|
| Model weights / draft checkpoints | License, size, and operator choice of checkpoint |
| Host logs, GPU samples, site-specific evidence | Not reproducible packaging |
| Live-service promote / rollback / maintenance scripts | Deployment ops, not a demo recipe |
| Experimental / A/B-only patch series | Not the production demo surface |
| Secrets, tokens, private prompts | Must never be committed |
| Internal research notes or private tickets | Not part of the public packaging surface |

## Non-goals

- Do not commit weight blobs or secret-bearing files.
- Do not document host-specific layouts, usernames, or live service endpoints.
- Do not expand this repo into a general research dump — keep it a reproducible packaging surface.
