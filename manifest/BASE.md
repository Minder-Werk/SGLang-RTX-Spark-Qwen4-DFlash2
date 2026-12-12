# Pinned SGLang base

| Field | Value |
|---|---|
| Upstream | https://github.com/sgl-project/sglang.git |
| Commit | `a790f5cd1cd386e7e5297197d3b1366f32b56762` |
| Context | Head of PR [#55182](https://github.com/sgl-project/sglang/pull/55182) (“[Feat] model: Qwen4 day-0 support”), recorded 2026-12-12 |
| Pull ref (optional) | `refs/pull/55182/head` |

Install SGLang editable from this **clean** commit first (so `vcs-versioning` writes `0.0.0.dev1+ga790f5cd1`), then apply `patches/series` with `git apply` (do not `git am` / commit the patches into the build tree if you need that version string).

**Risk:** if upstream force-pushes the PR, this SHA may vanish from GitHub. Keep a local mirror or tag before relying on external CI.
