# Patch series (production)

Base: `sgl-project/sglang` commit `a790f5cd1cd386e7e5297197d3b1366f32b56762`
([sglang#55182](https://github.com/sgl-project/sglang/pull/55182) head as of 2026-12-12).

`series` lists patches applied with `git apply` after an editable install from the clean base (see [../manifest/BASE.md](../manifest/BASE.md)).

## Production series

| Patch | Purpose | Upstream |
|---|---|---|
| `0001-qwen4-streaming-tool-call-args-sglang-55449.patch` | Qwen4 detector streams tool-call arguments; Chat/Responses serving use it | [sglang#55449](https://github.com/sgl-project/sglang/pull/55449) |
| `0002-fa4-auxdata-port-flash-attention-3297.patch` | Pass `None` instead of empty `AuxData` into vendored FA4 JIT entry points (SM120) | Origin [flash-attention#3297](https://github.com/Dao-AILab/flash-attention/pull/3297); SGLang submission [sglang#57392](https://github.com/sgl-project/sglang/pull/57392) |

## Apply

```bash
# From a clone at a790f5cd… with clean working tree matching the base install layout:
./scripts/apply-patches.sh /path/to/sglang
```

## Not included

Experimental Marlin MoE / local env-gate patches are **out of scope** for this public demo series.
