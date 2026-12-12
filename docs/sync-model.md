# Contribution and sync overview

This repository is the **public contribution front-door**. External contributors open PRs here; CodeRabbit and CI review the shareable surface (Dockerfile, patches, lock, docs).

## Contributor flow

```text
Contributor opens PR here
        │
        ▼
CodeRabbit + public CI (boundary check, patch apply --check)
        │
        ▼
Maintainer merges to main
```

You do **not** need access to any internal research repository.

## Maintainer sync (high level)

Maintainers may mirror this public tree into an internal allowlisted packaging surface, and may occasionally publish allowlisted packaging updates back here. That tooling lives outside this public tree.

Rules of thumb:

1. Prefer **PRs** for both inbound community changes and outbound packaging updates (audit trail + CodeRabbit on public).
2. Never force-push either side as part of routine sync.
3. Never publish host evidence, live-site operators, secrets, weight blobs, or experimental-only patches.
4. If the same file diverges, stop and reconcile with a human-reviewed PR — do not auto-overwrite without a dry-run diff.

## What this repo is not

- Not a dump of an internal research tree
- Not a live GPU service control plane
- Not a place for model weights or credentials
