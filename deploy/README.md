# Live demo deployment

Public demo at https://wallet.elifbarlik.dev (Swagger UI at `/swagger`). Fictional money only.

- `compose.yml`: API + PostgreSQL + Redis + payment simulator; memory/CPU/pid limits, read-only filesystems, no host ports.
- `wallet.caddy`: vhost for the shared Caddy (64 KB body cap, TLS). Per-IP rate limits come from the API itself (`Proxy__TrustForwardedHeaders`).
- `reset.sh`: wipes and re-seeds the database; run nightly from cron.
- Secrets live only in `/opt/portfolio/wallet/.env` on the server (generated with `scripts/init-env.sh`, never committed).

Visitors register their own user via `POST /api/v1/auth/register`; everything is wiped at 03:30 UTC.
