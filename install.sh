#!/usr/bin/env bash
# Install the 477 kept skills into ~/workspace/custom-skills
set -euo pipefail
cd "$(dirname "$0")"
DEST="${1:-$HOME/workspace/custom-skills}"
mkdir -p "$DEST"
cp -r skills/. "$DEST/"
# Decode binary assets stored as base64 (png/woff2)
find "$DEST" -name '*.b64' | while read -r f; do
  base64 -d "$f" > "${f%.b64}" && rm "$f"
done
echo "Installed $(ls -d "$DEST"/*/ | wc -l) skills into $DEST"
