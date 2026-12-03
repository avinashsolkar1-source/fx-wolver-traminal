#!/usr/bin/env bash
set -euo pipefail

ARCHIVE="FXWOLVER_Full_Project_FINAL.zip"

if [[ ! -f "$ARCHIVE" ]]; then
  echo "Missing $ARCHIVE in the repository root." >&2
  exit 1
fi

if ! command -v unzip >/dev/null 2>&1; then
  echo "The unzip command is required to extract the project archive." >&2
  exit 1
fi

# The uploaded archive is the source of truth; extract it without changing its contents.
unzip -o "$ARCHIVE" -d .
npx wrangler deploy
