# OpenClaw production Docker deployment

This guide covers the production Docker layout for OpenClaw (ClawOS): multi-stage images, Compose networking, environment variables, and local validation.

> **Scope:** containerization only. No cloud provider setup, TLS termination at a public edge, or CI/CD deploy pipelines are included here.

---

## Architecture

```
Browser
   │
   ▼
┌─────────────────────────────┐
│  frontend (Nginx :8080)     │
│  • Vite SPA static files    │
│  • /api  → backend          │
│  • /ws   → backend (WS)     │
│  • /uploads → backend       │
│  • /health (nginx)          │
└─────────────┬───────────────┘
              │  openclaw_net
              ▼
┌─────────────────────────────┐
│  backend (Node :5000)       │
│  • Express API + agent runtime
│  • Prisma → Postgres        │
│  • Redis URL available      │
│  • /health, /ready          │
└───────┬───────────┬─────────┘
        │           │
        ▼           ▼
   PostgreSQL    Redis
   (pgvector)    (AOF)
```

The frontend Nginx gateway is the **only** published host port by default. The API, Postgres, and Redis stay on the internal Docker network. Same-origin `/api` keeps HttpOnly auth cookies working without cross-site cookie gymnastics.

---

## Container layout

| Service    | Image / build              | Role                                      | Host ports      |
|------------|----------------------------|-------------------------------------------|-----------------|
| `frontend` | `./frontend` → Nginx       | SPA + reverse proxy                       | `8080:8080`     |
| `backend`  | `./backend` → Node 20      | API, WS, migrations at boot               | (internal)      |
| `postgres` | `pgvector/pgvector:pg17`   | Primary DB + vector extension             | (internal)      |
| `redis`    | `redis:7-alpine`           | Cache / future job coordination           | (internal)      |

Compose file: [`docker-compose.prod.yml`](../../docker-compose.prod.yml)

Dev-only data services (unchanged): [`docker-compose.yml`](../../docker-compose.yml) and [`backend/docker-compose.test.yml`](../../backend/docker-compose.test.yml).

---

## Volumes

| Volume                 | Mount                         | Purpose                          |
|------------------------|-------------------------------|----------------------------------|
| `postgres_prod_data`   | Postgres data dir             | Persistent database              |
| `redis_prod_data`      | `/data`                       | Redis AOF / RDB                  |
| `backend_workspaces`   | `/app/workspaces`             | Per-user project workspaces      |
| `backend_uploads`      | `/app/uploads`                | Uploaded files                   |

---

## Networks

Single bridge network: `openclaw_net`.

Service DNS names used in URLs:

- `postgres:5432`
- `redis:6379`
- `backend:5000`
- `frontend:8080` (internal)

---

## Environment variables

Copy the example file and edit secrets:

```bash
cp .env.production.example .env
# or: cp .env.prod.example .env
```

### Required

| Variable               | Description                                      |
|------------------------|--------------------------------------------------|
| `POSTGRES_PASSWORD`    | Postgres password                                |
| `JWT_SECRET`           | Access token signing (≥32 chars, not weak)       |
| `JWT_REFRESH_SECRET`   | Refresh signing (≠ `JWT_SECRET`, ≥32 chars)      |
| `ENCRYPTION_KEY`       | Integration secret encryption (≥32 chars)        |

Full catalog: [environment.md](./environment.md).

### Network / cookies

| Variable            | Default (example)            | Notes |
|---------------------|------------------------------|-------|
| `APP_URL`           | `https://your-domain.com`    | Public frontend URL |
| `CORS_ORIGINS`      | `https://your-domain.com`    | Comma-separated; **no** `localhost` or `*` in production |
| `FRONTEND_PORT`     | `8080`                       | Host port mapped to Nginx |
| `COOKIE_SECURE`     | `true`                       | Set `false` only for local HTTP compose validation |
| `COOKIE_SAME_SITE`  | `strict`                     | Use `lax` for local HTTP compose if needed |
| `VITE_API_URL`      | `/api`                       | Build-time; relative path via Nginx |

### Backend (set automatically by Compose)

| Variable        | Value pattern |
|-----------------|---------------|
| `DATABASE_URL`  | `postgresql://USER:PASS@postgres:5432/DB?schema=public` |
| `REDIS_URL`     | `redis://redis:6379` |
| `HOST`          | `0.0.0.0` |
| `PORT`          | `5000` |
| `WORKSPACE_ROOT`| `/app/workspaces` |
| `NODE_ENV`      | `production` |

### Optional LLM keys

`OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `GROQ_API_KEY`, `GEMINI_API_KEY`, `OLLAMA_BASE_URL`, `EMBEDDING_PROVIDER`, `EMBEDDING_MODEL`.

---

## Build instructions

```bash
# From repository root
docker compose -f docker-compose.prod.yml --env-file .env.prod build
```

What each image does:

1. **Backend** — install prod deps (incl. `node-pty` native build) → `prisma generate` → slim runtime as UID 1001 → `tini` + entrypoint runs `prisma migrate deploy` then `node src/server.js`.
2. **Frontend** — `npm ci` → `vite build` with `VITE_API_URL` → copy `dist/` into Nginx Alpine, non-root, listen on `8080`.

---

## Run instructions

```bash
cp .env.production.example .env
# Edit secrets and URLs in .env

docker compose -f docker-compose.prod.yml up --build
```

Compose automatically loads `.env` from the repo root for variable substitution.  
Alternatively keep secrets in `.env.prod` and pass `--env-file .env.prod`.

Detach mode:

```bash
docker compose -f docker-compose.prod.yml up --build -d
```

Open the app: [http://127.0.0.1:8080](http://127.0.0.1:8080)

> Use **`127.0.0.1`**, not `localhost`, when validating with the example CORS settings (production env rejects `localhost` origins).

Stop:

```bash
docker compose -f docker-compose.prod.yml --env-file .env.prod down
```

Wipe volumes (destructive):

```bash
docker compose -f docker-compose.prod.yml --env-file .env.prod down -v
```

---

## Health checks

| Target     | Check                                      | Healthy when        |
|------------|--------------------------------------------|---------------------|
| Backend    | `GET /health` (liveness), `GET /ready` (DB)| HTTP 200            |
| Frontend   | `GET /health` on Nginx                     | JSON `{"status":"ok"}` |
| Postgres   | `pg_isready`                               | accepts connections |
| Redis      | `redis-cli PING`                           | `PONG`              |

Manual checks:

```bash
curl -s http://127.0.0.1:8080/health
curl -s http://127.0.0.1:8080/api/../health   # via gateway → use backend directly on network
docker compose -f docker-compose.prod.yml --env-file .env.prod exec backend curl -s http://127.0.0.1:5000/ready
docker compose -f docker-compose.prod.yml --env-file .env.prod exec redis redis-cli PING
```

Backend liveness is also exposed through the gateway if you add a proxy location; by default probe the backend container on the Compose network. Frontend `/health` is Nginx-local.

To reach backend health via the published UI port without proxying `/health` to Node, exec into the backend container as above. API traffic uses `/api/*` through Nginx.

---

## Security notes

- Containers run as non-root (`openclaw` UID 1001 / `nginx` UID 101).
- Postgres and Redis ports are **not** published to the host in prod Compose.
- Secrets come from environment / `.env.prod` — never bake them into images.
- Set `COOKIE_SECURE=true` and HTTPS URLs before any public deployment.
- Production `CORS_ORIGINS` must not include `localhost` or `*`.

---

## Troubleshooting

### Backend exits: missing / weak secrets

Ensure each of `JWT_SECRET`, `JWT_REFRESH_SECRET`, and `ENCRYPTION_KEY` is ≥32 characters, not a known default, and that the two JWT secrets differ.

### Backend unhealthy: migrations / DB

```bash
docker compose -f docker-compose.prod.yml --env-file .env.prod logs backend
docker compose -f docker-compose.prod.yml --env-file .env.prod logs postgres
```

Confirm `DATABASE_URL` host is `postgres` (service name), not `localhost`.

### CORS / cookies fail in the browser

- Open `http://127.0.0.1:8080` (match `APP_URL` / `CORS_ORIGINS`).
- For HTTP local runs keep `COOKIE_SECURE=false`.
- Prefer relative `VITE_API_URL=/api` so the browser stays same-origin through Nginx.

### Frontend build fails

Check Node lockfile sync in `frontend/`. Rebuild without cache:

```bash
docker compose -f docker-compose.prod.yml --env-file .env.prod build --no-cache frontend
```

### `node-pty` / native module errors

The backend image builds native deps on `bookworm-slim` with `python3`/`make`/`g++`. If the host architecture is unusual, rebuild on the target machine (`--build`).

### Port already in use

Change `FRONTEND_PORT` in `.env.prod`.

### Skip migrations (emergency only)

```bash
# not recommended — set on the backend service
SKIP_DB_MIGRATE=true
```

---

## File reference

| Path | Purpose |
|------|---------|
| `backend/Dockerfile` | Multi-stage backend image |
| `backend/docker-entrypoint.sh` | Migrations + process start |
| `backend/.dockerignore` | Backend build context exclusions |
| `frontend/Dockerfile` | Vite build + Nginx |
| `frontend/nginx.conf` | SPA, cache, gzip, proxy, security headers |
| `frontend/.dockerignore` | Frontend build context exclusions |
| `docker-compose.prod.yml` | Production stack |
| `.env.production.example` | Production env template (canonical) |
| `.env.prod.example` | Production env template (back-compat alias) |
| `.env.development.example` | Development env template |
| `.env.example` | Complete env catalog |
| `docs/deployment/environment.md` | Full environment variable reference |

---

## Remaining deployment tasks (not in this phase)

- TLS certificates / reverse proxy at the edge (Caddy, Traefik, cloud LB)
- Image registry push + version tagging strategy
- Secrets manager integration (no plaintext `.env` on servers)
- Backups for Postgres / volumes
- Horizontal scaling / sticky sessions for WebSockets
- Observability exporters (metrics, log shipping)
- Cloud orchestration (Kubernetes, ECS, etc.)
- Audit remaining Prisma schema drift beyond `KnowledgeJob` / `WorkflowSchedule` (migration `20260726120000_*` added for those) and replace any future `db push` usage with proper migrations before public release
