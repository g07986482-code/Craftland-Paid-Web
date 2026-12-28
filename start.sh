#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
PORT="${PORT:-${CRAFTLAND_PORT:-8765}}"
HOST="${HOST:-0.0.0.0}"
echo "=== MASTER OFFICIAL — CRAFT PLAY & LIKE SYSTEM ==="
echo "Environment: ${RAILWAY_ENVIRONMENT_NAME:-local}"
echo "Listening on ${HOST}:${PORT}"
if [[ -z "${CRAFTLAND_OWNER_KEY:-}" && -n "${RAILWAY_ENVIRONMENT_NAME:-}${RAILWAY_PROJECT_ID:-}${RAILWAY_SERVICE_ID:-}" ]]; then
  echo "[!] Set CRAFTLAND_OWNER_KEY in Railway Variables before using the dashboard."
fi
exec python3 ui_server.py --host "$HOST" --port "$PORT" --no-browser
