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

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js 18 or newer is required to validate the Worker." >&2
  exit 1
fi

# The uploaded archive is the source of truth; extract it without changing its contents.
unzip -o "$ARCHIVE" -d .

for required in public/index.html public/_worker.js public/terminal/index.html tests/worker; do
  if [[ ! -e "$required" ]]; then
    echo "Required project path is missing from the archive: $required" >&2
    exit 1
  fi
done

# Keep the original site files intact; stage a copy as the Workers entrypoint.
cp public/_worker.js ./worker.js

# Wrangler must not publish the Pages-specific _worker.js file as a public asset.
printf '%s\\n' '_worker.js' > public/.assetsignore

# Validate syntax and run the project's Worker API regression tests before deployment.
node --check ./worker.js
for test_file in tests/worker/*.test.mjs; do
  echo "Running $test_file"
  node "$test_file"
done

# Keep dashboard-configured variables while deploying the Worker and static assets.
npx wrangler deploy --keep-vars
