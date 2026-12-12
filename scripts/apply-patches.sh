#!/usr/bin/env bash
# Apply patches/series to an SGLang working tree at the pinned base.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PATCH_DIR="$ROOT/patches"
SERIES="$PATCH_DIR/series"
TARGET="${1:-}"

if [[ -z "$TARGET" ]]; then
  echo "usage: $0 /path/to/sglang" >&2
  exit 2
fi

if [[ ! -d "$TARGET/.git" && ! -f "$TARGET/.git" ]]; then
  echo "error: $TARGET does not look like a git checkout" >&2
  exit 1
fi

if [[ ! -f "$SERIES" ]]; then
  echo "error: missing $SERIES" >&2
  exit 1
fi

cd "$TARGET"
while IFS= read -r patch || [[ -n "$patch" ]]; do
  [[ -z "$patch" || "$patch" =~ ^# ]] && continue
  echo "Applying $patch"
  git apply --whitespace=nowarn "$PATCH_DIR/$patch"
done <"$SERIES"

echo "OK: applied $(grep -cve '^#\|^$' "$SERIES" || true) patch(es) from series"
