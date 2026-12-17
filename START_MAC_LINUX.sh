#!/usr/bin/env bash
cd "$(dirname "$0")"
PORT=4173
URL="http://127.0.0.1:${PORT}/"
echo "Starting Smart ERP HTML/CSS/JS at ${URL}"
(sleep 1 && (command -v open >/dev/null && open "$URL" || command -v xdg-open >/dev/null && xdg-open "$URL")) >/dev/null 2>&1 &
if command -v python3 >/dev/null 2>&1; then
  python3 -m http.server "$PORT" --bind 127.0.0.1
elif command -v php >/dev/null 2>&1; then
  php -S "127.0.0.1:${PORT}"
else
  echo "Please install python3 or php to serve this folder locally."
  exit 1
fi
