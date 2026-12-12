# Inventory — what this repository includes

Public-facing inventory for reviewers and contributors. Everything here is general: packaging, pins, and docs for a reproducible SGLang demo. No live-site operators, host evidence, or internal control-plane material.

## Included

| Asset | Why it is OK |
|---|---|
| Production patches (`0001`, `0002`, `series`) | Upstream PR diffs / ports; no secrets |
| `manifest/sglang-env.lock.txt` | Public package pins from PyPI (aarch64 / CUDA 13.0 oriented) |
| Model **IDs, revisions, SHA-256 table** | Integrity without shipping weights |
| Example serve profile (placeholders) | Documents flags, not a host layout |
| Dockerfile / compose skeleton | Build recipe only — does not `COPY` weights |
| AGPL-3.0-only LICENSE + NOTICE + README | Packaging license; upstream stays under its own terms via NOTICE |
| `.coderabbit.yaml` + public CI | Free OSS review and boundary checks |

## Not included (and must not be added)

| Category | Reason |
|---|---|
| Model **weights** / draft checkpoints | License + size; never in Git or image layers |
| Host evidence, logs, GPU samples, integrity dumps | Site-specific; not reproducible packaging |
| Live promote / rollback / maintenance operators | Compete with production; out of scope |
| Experimental / A/B-only patch series | Not the production demo surface |
| Secrets, tokens, private prompts, internal control-plane config | Out of scope |
| Internal research notes, dated ops timelines, private tickets | Out of scope |

## Explicit non-goals

- Do not publish weight blobs or secret-bearing files.
- Do not document private host layouts, usernames, or live service ports.
- Do not turn this repo into a mirror of an internal research tree.
