#!/usr/bin/env bash
# sync-app.sh — Build localbolt canonical web app and copy dist into public/app/
#
# Integration boundary: localbolt-web does NOT contain app behavior.
# This script builds localbolt's web/ package and copies the static output
# into public/app/ so Astro can serve it as a sub-path.
#
# Usage: npm run sync-app
# Called automatically by: npm run build

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WEB_ROOT="$(dirname "$SCRIPT_DIR")"

# Resolve localbolt repo — check common locations
if [ -n "${LOCALBOLT_PATH:-}" ]; then
  LOCALBOLT_DIR="$LOCALBOLT_PATH"
elif [ -d "$WEB_ROOT/../bolt-ecosystem/localbolt" ]; then
  LOCALBOLT_DIR="$WEB_ROOT/../bolt-ecosystem/localbolt"
elif [ -d "$WEB_ROOT/../localbolt" ]; then
  LOCALBOLT_DIR="$WEB_ROOT/../localbolt"
else
  echo "[sync-app] ERROR: Cannot find localbolt repo."
  echo "  Set LOCALBOLT_PATH env var or ensure it exists at ../bolt-ecosystem/localbolt"
  exit 1
fi

LOCALBOLT_WEB="$LOCALBOLT_DIR/web"
TARGET="$WEB_ROOT/public/app"

echo "[sync-app] localbolt repo: $LOCALBOLT_DIR"
echo "[sync-app] building localbolt web app..."

# Build localbolt
(cd "$LOCALBOLT_WEB" && npm run build)

# Copy dist → public/app/
rm -rf "$TARGET"
mkdir -p "$TARGET"
cp -r "$LOCALBOLT_WEB/dist/"* "$TARGET/"

echo "[sync-app] synced $(find "$TARGET" -type f | wc -l | tr -d ' ') files to public/app/"
echo "[sync-app] done"
