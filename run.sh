#!/bin/bash
cd "$(dirname "$0")"
docker compose up --build -d || exit 1
sleep 4
echo "Open http://localhost:6080 in your browser (click inside the game once so the keyboard works)."
( command -v xdg-open >/dev/null && xdg-open http://localhost:6080 ) || ( command -v open >/dev/null && open http://localhost:6080 ) || true
