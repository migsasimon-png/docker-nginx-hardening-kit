#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${APP_DIR:-/opt/app}"
cd "$APP_DIR"

cp .env ".env.bak_$(date +%Y%m%d_%H%M%S)"
git fetch origin
git pull --ff-only origin main

docker compose up -d --build app
docker compose exec -T app sh -c "npm run migration:run"

for i in $(seq 1 20); do
  if curl -fsS http://127.0.0.1:8085/health >/dev/null 2>&1; then
    echo "Deploy healthy."
    exit 0
  fi
  sleep 3
done

echo "Healthcheck timed out" >&2
exit 1
