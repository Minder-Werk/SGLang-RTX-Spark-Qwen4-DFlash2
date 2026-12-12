# Contributing

This repository is the **public contribution front-door** for the shareable SGLang RTX Spark / SM12.1 Qwen4 demo surface.

## How to contribute

1. Open a PR **here**.
2. CodeRabbit + CI run (boundary check, patch `git apply --check`).
3. After merge to `main`, maintainers may mirror the change into internal packaging as needed (see [docs/sync-model.md](docs/sync-model.md)).

You do **not** need access to any internal research repository.

## What to change here

| Welcome | Out of scope |
|---|---|
| Dockerfile / compose / docs for the demo | Model weights, host evidence, live-site operators |
| Production patch series (`patches/series`) | Experimental / A/B-only patches |
| Lock pins, model ID/digest docs | Secrets, private prompts, live service ports |
| CodeRabbit / public CI templates | Internal repo paths, hostnames, or control-plane config |

## Local checks before PR

```bash
bash scripts/check-boundary.sh .
# optional: clone sglang @ commit in manifest/BASE.md and
#   git apply --check patches/<each from series>
```

## CodeRabbit (public Free OSS)

Reviews run automatically on PRs (including drafts). Config lives in [`.coderabbit.yaml`](.coderabbit.yaml) (assertive profile, path guidance, pre-merge checks).

Useful mentions on a PR:

| Command | Effect |
|---|---|
| `@coderabbitai review` | Full review now |
| `@coderabbitai summary` | Refresh high-level summary |
| `@coderabbitai resolve` | Resolve addressed review threads |
| `@coderabbitai fix comments` | Propose fixes for open comments |
| `@coderabbitai pause` / `resume` | Pause or resume auto-review |

Skip noise with title keywords `[skip review]` or `[cr skip]` when intentional. Do not commit weights, evidence dumps, or secrets — custom pre-merge checks treat those as errors.

## License

Contributions are accepted under **AGPL-3.0-only** (see [LICENSE](LICENSE) and [NOTICE](NOTICE)). Upstream SGLang code remains under its own license.
