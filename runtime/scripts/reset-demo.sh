#!/usr/bin/env bash
# Full reinstall of the demo stack: wipes database and mail, restarts, reseeds.
# Refuses to run anywhere except a configured demo deployment.
set -euo pipefail

RUNTIME_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$RUNTIME_DIR"

log() { printf '%s\n' "[reset-demo] $*"; }
die() { printf '%s\n' "[reset-demo][ERROR] $*" >&2; exit 1; }

[[ -f .env ]] || die "Missing $RUNTIME_DIR/.env (copy from .env.example and set DEPLOYMENT_MODE=demo)."

set -a
# shellcheck disable=SC1091
. ./.env
set +a

[[ "${DEPLOYMENT_MODE:-}" == "demo" ]] || die "Refusing to reset: DEPLOYMENT_MODE must be 'demo' (got '${DEPLOYMENT_MODE:-unset}')."

for f in env/api.env env/web.env; do
  [[ -f "$f" ]] || die "Missing $f."
  grep -q '^DATABASE_URL=.*@ridematrix-postgres:' "$f" || die "$f: DATABASE_URL must point to ridematrix-postgres."
done

command -v docker >/dev/null 2>&1 || die "docker not found."

log "Stopping stack and removing volumes (database, mail)..."
docker compose down -v --remove-orphans

log "Starting database and mail..."
docker compose up -d postgres mailpit

log "Waiting for PostgreSQL..."
for _ in $(seq 1 60); do
  if docker compose exec -T postgres pg_isready -U "${POSTGRES_USER:-ridematrix}" -d ridematrix >/dev/null 2>&1; then
    break
  fi
  sleep 2
done
docker compose exec -T postgres pg_isready -U "${POSTGRES_USER:-ridematrix}" -d ridematrix >/dev/null 2>&1 \
  || die "PostgreSQL did not become ready."

log "Building and starting API and web (migrations and demo seed run on start)..."
docker compose up -d --build api web

log "Demo reset complete."
