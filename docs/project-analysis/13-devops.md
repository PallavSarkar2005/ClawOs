# 13 — DevOps

---

## Docker

### Development (`docker-compose.yml`)

| Service | Image | Host port | Notes |
|---------|-------|-----------|-------|
| postgres | `pgvector/pgvector:pg17` | 5433→5432 | DB `clawos`; mounts `init-pgvector.sql` |
| redis | `redis:7` | 6379 | Optional for app; used in CI |

Volume: `postgres_data`

### Test (`backend/docker-compose.test.yml`)

| Service | Image | Host port |
|---------|-------|-----------|
| postgres-test | `pgvector/pgvector:pg16` | 5434→5432 | DB `clawos_test`, healthcheck |

**No application Dockerfile** found — API/UI run via Node locally; only data services are containerized.

Scripts: `npm run test:db:up` / `test:db:down`

---

## Redis

- Compose service present
- CI starts Redis for integration job
- Soft-checked in preflight / `tests/integration/redis.test.js`
- **Not** a hard dependency: no Redis client in `backend/package.json`
- Default URL convention: `redis://127.0.0.1:6379`

---

## Postgres

- Primary datastore for all Prisma models
- pgvector for embeddings (HNSW/IVFFlat via migrations)
- Dev URL typically points at localhost:5433 when using Compose
- Prisma scripts: `db:generate`, `db:push`, `db:migrate`

---

## Environment Variables

See [16-environment-variables.md](./16-environment-variables.md).  
Bootstrap: `scripts/ensure-env.js` generates strong secrets into `backend/.env` on `prestart`/`predev`.

---

## GitHub Actions

File: `.github/workflows/ci.yml`

| Job | What |
|-----|------|
| lint-and-unit | Backend unit tests + frontend build |
| integration-e2e | Postgres+Redis services, migrate, integration, e2e, coverage |
| quality-gate | Aggregates pass/fail |

Triggers: push/PR to `main`, `master`, `develop`. Concurrency cancel-in-progress.

---

## Deployment

- No in-repo Kubernetes/Terraform/Fly/Heroku configs found
- Documented run path (README): local Node for backend + Vite for frontend + Compose for Postgres/Redis
- Production hardening exists in code (CORS/HSTS/cookie flags) but deployment topology is external to this repo

---

## Ops Scripts

| Script | Purpose |
|--------|---------|
| `ensure-env.js` | Generate/validate secrets |
| `ensure-test-db.js` | Start test Postgres if needed |
| `preflight-tests.js` | Docker/DB/Redis/Prisma readiness |
