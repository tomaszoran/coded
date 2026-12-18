#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PORT="${1:-8000}"

echo "Serving Place With Floor from $ROOT_DIR"
echo "Open: http://localhost:${PORT}/"
cd "$ROOT_DIR"
exec python3 -m http.server "$PORT"
