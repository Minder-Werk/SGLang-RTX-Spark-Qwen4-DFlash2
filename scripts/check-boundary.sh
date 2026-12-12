#!/usr/bin/env bash
# Fail if the tree looks unsafe to publish (weights, secrets, host/private fingerprints).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-$ROOT}"

die() { echo "boundary FAIL: $*" >&2; exit 1; }
ok() { echo "boundary OK: $*"; }

[[ -d "$TARGET" ]] || die "not a directory: $TARGET"

if find "$TARGET" \( -name '*.safetensors' -o -name '*.gguf' -o -name '.env' \) ! -path '*/.git/*' -print -quit | grep -q .; then
  die "found weight binary or .env under $TARGET"
fi

if [[ -d "$TARGET/patches/experimental" ]] || [[ -d "$TARGET/evidence" ]] || [[ -d "$TARGET/research" ]]; then
  die "forbidden directory present (experimental patches, evidence, or research)"
fi

EXCLUDES=(
  --exclude-dir=.git
  --exclude=check-boundary.sh
  --exclude=maintainer-private-sync.md
  --exclude=export-to-public.sh
  --exclude=import-from-public.sh
  --exclude=promote-patches-to-build.sh
  --exclude=refresh-from-build.sh
  --exclude=private-export-public-demo.yml
  --exclude=private-import-from-public.yml
)

# Intentional detectors for host/private fingerprints that must never ship publicly.
# Patterns stay in this script only — do not document concrete hostnames in docs.
# shellcheck disable=SC2068
if grep -RInE '~/aios|/home/spark|\bDBVDW\b|C:\\AIOS|:8011\b|AIOS-local-inference|aios-build@|AIOS issue #|AIOS_EXP_|Minder-Werk/AIOS' "$TARGET" ${EXCLUDES[@]} 2>/dev/null; then
  die "host/private fingerprints present (see grep hits above)"
fi

if grep -RInE 'Infisical|supabase\.co/.{8,}' "$TARGET" ${EXCLUDES[@]} --exclude='*.lock.txt' 2>/dev/null; then
  die "private service URLs present (see grep hits above)"
fi

ok "$TARGET"
