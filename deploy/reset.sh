#!/usr/bin/env bash
# Nightly reset of the public demo: wipes the database and Redis, then re-seeds. Run from cron.
set -euo pipefail
cd /opt/portfolio/wallet
docker compose down -v
docker compose up -d --wait
echo "$(date -u +%FT%TZ) walletflow demo reset ok"
