# Environment Variables

Complete reference for every environment variable used by OpenClaw / ClawOS (backend, frontend, Docker Compose, Prisma, CI, and OS-inherited sandbox env).

**Templates**

| File | Purpose |
|------|---------|
| [`.env.example`](../../.env.example) | Full catalog with placeholders |
| [`.env.development.example`](../../.env.development.example) | Local development defaults |
| [`.env.production.example`](../../.env.production.example) | Production-safe defaults |
| [`.env.prod.example`](../../.env.prod.example) | Alias of production template (back-compat) |
| [`backend/.env.example`](../../backend/.env.example) | Backend-only local `.env` |
| [`frontend/.env.example`](../../frontend/.env.example) | Vite `VITE_*` vars |

**Quick start**

```powershell
# Windows
Copy-Item .env.development.example .env
```

```bash
# Linux / macOS
cp .env.development.example .env
```

Production:

```powershell
Copy-Item .env.production.example .env
```

```bash
cp .env.production.example .env
```

Then edit secrets. Backend local runs also use `backend/.env` (`npm run ensure-env` can generate JWT / encryption secrets).

### Production Compose (root `.env`)

`docker compose -f docker-compose.prod.yml` reads the **repository root** `.env` (not `backend/.env`).

1. Copy `.env.production.example` → `.env` (or reuse an existing root `.env`).
2. Set required secrets: `POSTGRES_PASSWORD`, `JWT_SECRET`, `JWT_REFRESH_SECRET`, `ENCRYPTION_KEY`.
3. Prefer copying JWT / encryption secrets from `backend/.env` when they are already strong — do not regenerate unless missing.
4. Leave root `DATABASE_URL` empty for Compose. The backend container URL is built as:

   `postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@postgres:5432/${POSTGRES_DB}?schema=public`

5. `backend/.env` stays for local `npm run dev` (host Postgres on port 5433). Do not point it at the Compose service hostname `postgres` unless you intend to.

**Postgres password / volume note:** `POSTGRES_PASSWORD` is applied only when the `postgres_prod_data` volume is first created. Changing the password in `.env` later without recreating that volume causes `P1000` auth failures. Fix by aligning `.env` with the existing volume password, or recreate the volume (`docker compose -f docker-compose.prod.yml down -v` — destructive).

**Local HTTP Compose validation:** use `APP_URL` / `CORS_ORIGINS` = `http://127.0.0.1:8080` (not `localhost`), `COOKIE_SECURE=false`, `COOKIE_SAME_SITE=lax`.

---

## Required (fail-fast)

These are validated in `backend/src/config/env.js`. The process will not start if they are missing, shorter than 32 characters, equal to a known weak default, or if `JWT_SECRET === JWT_REFRESH_SECRET`.

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `DATABASE_URL` | Prisma / Postgres connection string | Backend, Prisma | **Yes** | — | `postgresql://postgres:postgres@localhost:5433/clawos?schema=public` | Never commit real credentials. In prod Compose this is built from `POSTGRES_*`. |
| `JWT_SECRET` | Signs access JWTs | Backend auth | **Yes** | — | random ≥32 chars | Rotate on compromise. Must differ from refresh secret. |
| `JWT_REFRESH_SECRET` | Signs refresh JWTs | Backend auth | **Yes** | — | different random ≥32 chars | Must not equal `JWT_SECRET`. |
| `ENCRYPTION_KEY` | Encrypts integration API keys at rest | Backend crypto | **Yes** | — | random ≥32 chars | Losing this key permanently loses decryptability of stored secrets. |
| `POSTGRES_PASSWORD` | Postgres password for prod Compose | Docker Postgres | **Yes** (prod Compose) | — | strong password | Required by `docker-compose.prod.yml` (`:?` interpolation). |

---

## Database

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `DATABASE_URL` | See above | Backend / Prisma | Yes | — | see above | Prefer URL-encoded passwords. |
| `POSTGRES_USER` | Postgres role name | Docker Compose | Optional | `openclaw` (prod) / `postgres` (dev) | `openclaw` | |
| `POSTGRES_PASSWORD=your_secure_password_here` | Prefer a strong unique value. Applied only on first volume init — see Production Compose note above. |
| `POSTGRES_DB` | Database name | Docker Compose | Optional | `openclaw` / `clawos` | `openclaw` | |
| `POSTGRES_HOST_PORT` | Host→container port for dev Postgres | `docker-compose.yml` | Optional | `5433` | `5433` | Not published in prod Compose. |
| `TEST_DATABASE_URL` | Preferred DB URL for tests | Test setup | Optional | falls back to `DATABASE_URL` or clawos_test URL | `postgresql://postgres:postgres@127.0.0.1:5434/clawos_test?schema=public` | CI / local only. |
| `TEST_DB_HOST` | Host for ensure-test-db wait loop | `ensure-test-db.js` | Optional | `127.0.0.1` | `127.0.0.1` | |
| `TEST_DB_PORT` | Port for ensure-test-db | `ensure-test-db.js` | Optional | `5434` | `5434` | Matches `docker-compose.test.yml`. |

---

## Redis

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `REDIS_URL` | Redis connection URL | Tests, prod Compose backend | Optional | `redis://127.0.0.1:6379` | `redis://redis:6379` | Prefer internal Docker DNS in prod; do not publish Redis ports publicly. |
| `REDIS_HOST_PORT` | Host port for local Redis | `docker-compose.yml` | Optional | `6379` | `6379` | Dev only. |

---

## Authentication

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `JWT_SECRET` | Access token HMAC secret | Auth service | Yes | — | ≥32 random | |
| `JWT_REFRESH_SECRET` | Refresh token HMAC secret | Auth service | Yes | — | ≥32 random | |
| `ENCRYPTION_KEY` | AES key for stored secrets | Crypto service | Yes | — | ≥32 random | |
| `ACCESS_TOKEN_TTL` | Access JWT lifetime | Auth / cookies | Optional | `15m` | `15m` | Keep short in production. |
| `REFRESH_TOKEN_TTL_DAYS` | Refresh cookie / token days | Auth / cookies | Optional | `7` | `7` | |

---

## Security / cookies / CORS

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `COOKIE_SECURE` | Set `Secure` flag on auth cookies | Cookie util | Optional | `true` if `NODE_ENV=production`, else `false` | `true` | Must be `true` behind HTTPS. |
| `COOKIE_SAME_SITE` | Cookie `SameSite` attribute | Cookie util | Optional | `strict` (prod) / `lax` (dev) | `strict` | Use `strict` for same-site HTTPS. |
| `CORS_ORIGINS` | Comma-separated browser origin allowlist | Express CORS / Helmet `connectSrc` | Optional | `APP_URL` or `http://localhost:5173` | `https://your-domain.com` | Production rejects `localhost` and `*`. |
| `APP_URL` | Canonical frontend URL; OpenRouter referer | Backend, embeddings | Optional | first CORS origin | `https://your-domain.com` | |

---

## Backend runtime

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `NODE_ENV` | Runtime mode | Entire backend | Optional | `development` | `production` | Affects cookies, CORS checks, auth debug paths. |
| `HOST` | Listen address | `server.js` | Optional | `0.0.0.0` | `0.0.0.0` | |
| `PORT` | HTTP / WS port | `server.js` / env.js | Optional | `5000` | `5000` | |
| `WORKSPACE_ROOT` | Per-user workspace filesystem root | FS / terminal / git | Optional | `backend/workspaces` | `/app/workspaces` | Must be writable by the process user. |
| `SKIP_DB_MIGRATE` | Skip `prisma migrate deploy` in container entrypoint | `docker-entrypoint.sh` | Optional | `false` | `false` | Emergency only — schema drift risk. |

---

## Rate limiting

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `RATE_LIMIT_WINDOW_MS` | Global limiter window | Rate-limit middleware | Optional | `900000` (15m) | `900000` | |
| `RATE_LIMIT_MAX` | Global max requests / window | Rate-limit middleware | Optional | `300` | `300` | |
| `RATE_LIMIT_DISABLED` | Disable all rate limits when `true` | Rate-limit middleware | Optional | `false` (auto in `NODE_ENV=test`) | `false` | Never enable in public production. |
| `RATE_LIMIT_CHAT_MAX` | Chat routes / window | Rate-limit middleware | Optional | `30` | `30` | |
| `RATE_LIMIT_AI_MAX` | AI routes / window | Rate-limit middleware | Optional | `20` | `20` | |
| `RATE_LIMIT_MEMORY_MAX` | Memory routes | Rate-limit middleware | Optional | `60` | `60` | |
| `RATE_LIMIT_UPLOAD_MAX` | Upload routes | Rate-limit middleware | Optional | `20` | `20` | |
| `RATE_LIMIT_TERMINAL_MAX` | Terminal routes | Rate-limit middleware | Optional | `30` | `30` | |
| `RATE_LIMIT_GIT_MAX` | Git routes | Rate-limit middleware | Optional | `40` | `40` | |
| `RATE_LIMIT_WORKSPACE_MAX` | Workspace routes | Rate-limit middleware | Optional | `120` | `120` | |
| `RATE_LIMIT_DOCUMENT_MAX` | Document routes | Rate-limit middleware | Optional | `40` | `40` | |

---

## AI providers

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `OPENROUTER_API_KEY` | OpenRouter LLM / embeddings fallback | `openrouter.js`, embeddings | Optional* | — | `sk-or-...` | Prefer Settings UI encrypted storage for multi-tenant. |
| `GROQ_API_KEY` | Groq LLM | `groq.js` | Optional* | — | `gsk_...` | |
| `OPENAI_API_KEY` | OpenAI embeddings / compatible APIs | Embeddings | Optional | — | `sk-...` | |
| `GEMINI_API_KEY` | Gemini embeddings | Embeddings | Optional | — | | Alias pair with `GOOGLE_API_KEY`. |
| `GOOGLE_API_KEY` | Alternate Gemini key | Embeddings | Optional | — | | Used if `GEMINI_API_KEY` unset. |
| `OLLAMA_API_KEY` | Ollama auth stub | Embeddings | Optional | `ollama` | `ollama` | |
| `OLLAMA_BASE_URL` | Ollama HTTP base | Embeddings / agents | Optional | `http://127.0.0.1:11434` | `http://host.docker.internal:11434` | |
| `OPENCLAW_MOCK_LLM` | Mock LLM + embeddings for tests | Test helpers | Optional | unset / `false` | `true` (CI) | Must stay `false` in real deployments. |

\*At least one provider key (env or per-user integration) is needed for live inference.

---

## Embeddings

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `EMBEDDING_PROVIDER` | Default embedding backend | `embedding.service.js` | Optional | `openrouter` | `openrouter` \| `openai` \| `gemini` \| `ollama` \| `local` | Overridable per-user settings. |
| `EMBEDDING_MODEL` | Default embedding model | Embeddings | Optional | provider-specific | `text-embedding-3-small` | |

---

## MCP / integrations

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `OPENCLAW_MCP_SERVERS` | JSON array of MCP server configs for auto-connect | MCP client | Optional | — | `[{"id":"x","name":"x","command":"..."}]` | Do not embed secrets in process-visible JSON if avoidable. |
| `GITHUB_TOKEN` | Fallback token for GitHub workflow nodes | Workflow handlers | Optional | — | `ghp_...` | Prefer node-level config when possible. |

---

## Terminal / file storage / runs

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `WORKSPACE_ROOT` | Workspace root directory | FS workspace | Optional | `backend/workspaces` | `/app/workspaces` | Uploads live under `/app/uploads` in Docker (volume). |
| `TERMINAL_MAX_SESSIONS` | Max PTY sessions per user | Terminal service | Optional | `5` | `5` | |
| `TERMINAL_IDLE_MS` | Idle session TTL | Terminal service | Optional | `1800000` | `1800000` | |
| `TERMINAL_CMD_TIMEOUT_MS` | Command timeout | Terminal service | Optional | `300000` | `300000` | |
| `TERMINAL_MEMORY_MB` | `NODE_OPTIONS` max-old-space hint | Terminal service | Optional | `512` | `512` | |
| `RUN_TIMEOUT_MS` | Code-run timeout | Run service | Optional | `600000` | `600000` | |
| `SHELL` | Unix shell binary | Terminal service | Optional | `/bin/bash` | `/bin/bash` | |
| `COMSPEC` | Windows shell | Terminal service | Optional | `cmd.exe` | `cmd.exe` | |

Uploads directory is created by Docker entrypoint (`/app/uploads`, `/app/uploads/documents`, `/app/uploads/cache`). There is no separate `UPLOAD_DIR` env var today.

---

## Observability

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `OBS_DEBUG` | Verbose console warnings from obs bridges | Observability bridges / persist | Optional | unset | `1` | May leak operational details — disable in public prod. |

---

## Frontend (Vite)

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `VITE_API_URL` | Axios / chat API base (`import.meta.env.VITE_API_URL`) | Frontend | Optional | `http://localhost:5000/api` | `/api` (Docker) | Build-time only. Never put secrets in `VITE_*` (they ship to the browser). |
| `FRONTEND_PORT` | Host port for Nginx gateway | `docker-compose.prod.yml` | Optional | `8080` | `8080` | |

---

## Docker / Compose

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `POSTGRES_*` | See Database | Compose | see above | | | |
| `REDIS_URL` | Injected into backend container | Prod Compose | Optional | `redis://redis:6379` | | |
| `FRONTEND_PORT` | Published UI port | Prod Compose | Optional | `8080` | | |
| `VITE_API_URL` | Frontend image build-arg | Frontend Dockerfile | Optional | `/api` | `/api` | |
| `SKIP_DB_MIGRATE` | Skip migrations at container start | Entrypoint | Optional | `false` | | |
| `POSTGRES_HOST_PORT` / `REDIS_HOST_PORT` | Dev published ports | Dev Compose | Optional | `5433` / `6379` | | |

Hardcoded in images / Compose (not user `.env` keys, but set as container env):

- Backend Dockerfile: `NODE_ENV=production`, `HOST=0.0.0.0`, `PORT=5000`, `WORKSPACE_ROOT=/app/workspaces`
- Prod Compose forces `NODE_ENV=production`, `HOST`, `PORT`, and builds `DATABASE_URL` from `POSTGRES_*`

---

## CI / test-only

| Variable | What it does | Component | Required | Default | Example | Security notes |
|----------|--------------|-----------|----------|---------|---------|----------------|
| `OPENCLAW_MOCK_LLM` | Mock LLM in CI | Tests | Optional | `true` in CI | `true` | |
| `RATE_LIMIT_DISABLED` | Disable limits in CI | Tests | Optional | `true` in CI | `true` | |
| `COVERAGE_THRESHOLD` | Documented CI intent | `.github/workflows/ci.yml` | Optional | `40` | `40` | c8 thresholds are also hardcoded in `backend/package.json` (`--lines=40`, etc.). |
| `TEST_*` | See Database | Test scripts | Optional | | | |

---

## OS-inherited (sandbox / terminal)

These are **not** application config keys. They are read from the host process environment and selectively forwarded into sandboxed exec / PTY sessions (`safe-exec`, terminal, git tools). Do not put secrets here.

| Variable | Purpose |
|----------|---------|
| `PATH` | Executable search path |
| `PATHEXT` | Windows executable extensions |
| `SYSTEMROOT` | Windows system root |
| `HOME` / `USERPROFILE` | User home |
| `TEMP` / `TMP` | Temp directories |
| `LANG` | Locale |
| `OPENCLAW_SANDBOX` | Set to `1` **internally** by the terminal service for child processes (not user-configured) |

`safe-exec` explicitly strips `OPENAI_API_KEY`, `GROQ_API_KEY`, `GEMINI_API_KEY`, and `GOOGLE_API_KEY` from child environments.

---

## Validation checklist

| Source | Coverage |
|--------|----------|
| Every `process.env.*` in backend application code | Documented above + present in `.env.example` |
| Every `import.meta.env.*` in frontend | `VITE_API_URL` |
| Prisma `env("DATABASE_URL")` | Documented |
| `docker-compose.prod.yml` interpolations | Present in `.env.production.example` |
| `docker-compose.yml` interpolations | Present in `.env.development.example` |
| JWT / Redis / Postgres / AI / embeddings | Documented |

See also: [Docker deployment](./docker.md).
