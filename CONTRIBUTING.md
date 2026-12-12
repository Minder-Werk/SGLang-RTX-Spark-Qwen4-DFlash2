# Contributing

Thanks for helping improve this SGLang RTX Spark / SM 12.1 Qwen4 packaging surface.

## How to contribute

1. Open a pull request against `main`.
2. CI runs a boundary check and `git apply --check` for `patches/series`.
3. CodeRabbit reviews the PR when the GitHub App is installed on this repository.

You only need access to this public repository.

## Welcome changes

| Welcome | Out of scope |
|---|---|
| Dockerfile, Compose, install docs | Model weights, host evidence dumps |
| Production patch series (`patches/series`) | Experimental / A/B-only patches |
| Lock pins and model ID / digest docs | Secrets, credentials, live-service endpoints |
| CI and CodeRabbit config improvements | Host-specific absolute paths |

## Local checks

```bash
bash scripts/check-boundary.sh .
# optional: clone sglang @ commit in manifest/BASE.md, then
#   git apply --check patches/<each entry from series>
```

## CodeRabbit

When the app is installed, reviews run automatically on PRs (including drafts). Config: [`.coderabbit.yaml`](.coderabbit.yaml) (assertive profile, path standards, pre-merge gates, finishing touches).

| Mention | Effect |
|---|---|
| `@coderabbitai review` | Full review now |
| `@coderabbitai summary` | Refresh high-level summary |
| `@coderabbitai resolve` | Resolve addressed threads |
| `@coderabbitai fix comments` | Apply fixes for open review comments |
| `@coderabbitai fix-ci` | Attempt to fix failing CI attributed to the PR |
| `@coderabbitai run harden-boundary` | Custom recipe: scrub host/secret leakage |
| `@coderabbitai run sync-patch-series` | Custom recipe: keep `patches/series` coherent |
| `@coderabbitai run pin-docs` | Custom recipe: align pin docs after lock/Docker changes |
| `@coderabbitai pause` / `resume` | Pause or resume auto-review |

Pre-merge gates fail on weight blobs and secret/host leakage; vague PR titles are rejected. Skip intentional noise with title keywords `[skip review]` or `[cr skip]`. Do not commit weights or secrets.

## License

Contributions are accepted under **AGPL-3.0-only** ([LICENSE](LICENSE), [NOTICE](NOTICE)). Upstream SGLang remains under its own license.
