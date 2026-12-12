#!/usr/bin/env bash
set -euo pipefail

# Wrangler reads wrangler.jsonc, including the build command that prepares
# the static assets and applies the FX WOLVER Journal Supabase overlay.
npx --yes wrangler deploy
