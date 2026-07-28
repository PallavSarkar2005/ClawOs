#!/bin/sh
set -eu

echo "[entrypoint] OpenClaw backend starting..."

if [ -z "${DATABASE_URL:-}" ]; then
  echo "[entrypoint] FATAL: DATABASE_URL is required"
  exit 1
fi

if [ "${SKIP_DB_MIGRATE:-false}" != "true" ]; then
  echo "[entrypoint] Applying Prisma migrations..."
  npx prisma migrate deploy
  echo "[entrypoint] Migrations complete"
else
  echo "[entrypoint] SKIP_DB_MIGRATE=true — skipping migrations"
fi

mkdir -p "${WORKSPACE_ROOT:-/app/workspaces}" /app/uploads /app/uploads/documents /app/uploads/cache

echo "[entrypoint] Launching: $*"
exec "$@"
