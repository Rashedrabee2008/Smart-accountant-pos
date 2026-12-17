#!/usr/bin/env bash
cd "$(dirname "$0")"
PORT="${1:-4173}"
echo "Starting Smart ERP (HTML/CSS/JS) on http://127.0.0.1:$PORT ..."
if command -v open >/dev/null 2>&1; then
  (sleep 1 && open "http://127.0.0.1:$PORT/") &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 1 && xdg-open "http://127.0.0.1:$PORT/") &
fi

if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT" --bind 127.0.0.1
elif command -v npx >/dev/null 2>&1; then
  exec npx --yes serve -l "tcp://127.0.0.1:$PORT" .
else
  echo "Please install Python 3 or Node.js, or open this folder with any static web server."
  exit 1
fi
