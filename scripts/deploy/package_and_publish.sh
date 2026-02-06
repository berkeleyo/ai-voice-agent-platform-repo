#!/usr/bin/env bash
set -euo pipefail

# Package and publish (placeholder)
# Safe defaults, no secrets, placeholders only.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT_ZIP="${1:-package.zip}"

echo "== Packaging =="
cd "$ROOT_DIR"

# Exclude common junk; adjust as needed.
zip -r "$OUT_ZIP" . \
  -x "*.git*" \
  -x "*node_modules/*" \
  -x "*.env*" \
  -x "*dist/*" \
  -x "*build/*" \
  -x "*.DS_Store" \
  -x "*coverage/*"

echo "Created: $ROOT_DIR/$OUT_ZIP"
echo
echo "== Publish =="
echo "Publish intentionally omitted (redacted)."
echo "Typical flow: upload zip -> update runtime package pointer -> restart -> smoke test."
