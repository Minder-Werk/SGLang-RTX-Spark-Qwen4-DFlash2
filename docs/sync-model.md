# Contribution flow

This repository is the public place to improve the shareable packaging surface (Dockerfile, patches, lock, docs).

```text
Open a PR here
      │
      ▼
CI (boundary check + patch apply --check)
+ CodeRabbit (when installed)
      │
      ▼
Maintainer merges to main
```

Maintainers may mirror accepted changes into internal packaging outside this tree, and may publish allowlisted packaging updates back here via PR. Routine sync should not force-push either side.

## Boundaries

- Prefer PRs for community changes and packaging updates (audit trail + review).
- Do not commit host evidence, live-service operators, secrets, weight blobs, or experimental-only patches.
- If the same file diverges across mirrors, stop and reconcile with a reviewed PR.
