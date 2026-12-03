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

if [[ ! -f "public/_worker.js" ]]; then
  echo "Expected public/_worker.js was not found in the archive." >&2
  exit 1
fi

# Keep the original site files intact; stage a copy as the Worker entrypoint.
cp public/_worker.js ./worker.js

# Wrangler must not publish the Pages-specific _worker.js file as a public asset.
# The executable Worker is deployed from ./worker.js via wrangler.toml.
printf '%s\n' '_worker.js' > public/.assetsignore

npx wrangler deploy
