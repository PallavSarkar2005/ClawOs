# 16 — Environment Variables

Sources: `backend/.env.example`, `backend/src/config/env.js`, rate-limit middleware, embedding/LLM services, tools, CI workflow, frontend `import.meta.env`.

---

## Required (fail-fast at boot)

| Variable | Purpose | Required | Default |
|----------|---------|----------|---------|
| `DATABASE_URL` | Postgres connection | Yes | — |
| `JWT_SECRET` | Access token signing (≥32, not weak) | Yes | — (auto-gen via ensure-env) |
| `JWT_REFRESH_SECRET` | Refresh signing (≠ JWT_SECRET) | Yes | — |
| `ENCRYPTION_KEY` | Encrypt integration secrets (≥32) | Yes | — |

---

## Network / App

| Variable | Purpose | Required | Default |
|----------|---------|----------|---------|
| `NODE_ENV` | Mode | Optional | `development` |
| `PORT` | HTTP port | Optional | `5000` |
| `APP_URL` | Frontend URL / referer | Optional | first CORS origin or `http://localhost:5173` |
| `CORS_ORIGINS` | Comma-separated allowlist | Optional | `http://localhost:5173` |
| `COOKIE_SECURE` | Force secure cookies | Optional | true in production |
| `ACCESS_TOKEN_TTL` | Access JWT TTL | Optional | `15m` |
| `REFRESH_TOKEN_TTL_DAYS` | Refresh lifetime days | Optional | `7` |
| `WORKSPACE_ROOT` | Override workspace dir | Optional | `backend/workspaces` |

---

## Rate Limiting

| Variable | Purpose | Default |
|----------|---------|---------|
| `RATE_LIMIT_WINDOW_MS` | Global window | 900000 (15m) |
| `RATE_LIMIT_MAX` | Global max | 300 |
| `RATE_LIMIT_DISABLED` | Disable all | false (auto in test) |
| `RATE_LIMIT_CHAT_MAX` | Chat/min | 30 |
| `RATE_LIMIT_AI_MAX` | AI/min | 20 |
| `RATE_LIMIT_MEMORY_MAX` | Memory/min | 60 |
| `RATE_LIMIT_UPLOAD_MAX` | Upload/min | 20 |
| `RATE_LIMIT_TERMINAL_MAX` | Terminal/min | 30 |
| `RATE_LIMIT_GIT_MAX` | Git/min | 40 |
| `RATE_LIMIT_WORKSPACE_MAX` | Workspace/min | 120 |
| `RATE_LIMIT_DOCUMENT_MAX` | Document/min | 40 |

---

## LLM / Embeddings

| Variable | Purpose | Required | Default / notes |
|----------|---------|----------|-----------------|
| `OPENROUTER_API_KEY` | OpenRouter | Optional* | Used by openrouter service / embeddings |
| `GROQ_API_KEY` | Groq | Optional* | Groq provider |
| `OPENAI_API_KEY` | OpenAI embeddings/LLM | Optional | Embedding provider option |
| `GEMINI_API_KEY` / `GOOGLE_API_KEY` | Gemini embeddings | Optional | |
| `OLLAMA_API_KEY` | Ollama auth stub | Optional | `ollama` |
| `OLLAMA_BASE_URL` | Ollama host | Optional | `http://127.0.0.1:11434` |
| `EMBEDDING_PROVIDER` | Embedding provider | Optional | `openrouter` |
| `EMBEDDING_MODEL` | Embedding model | Optional | provider-specific / text-embedding-3-small |
| `OPENCLAW_MOCK_LLM` | Mock LLM in tests/CI | Optional | set in CI |
| `GITHUB_TOKEN` | GitHub workflow node | Optional | handlers.js |

\*User integrations may also store encrypted keys in DB via Settings UI.

---

## Terminal / Runs

| Variable | Purpose | Default |
|----------|---------|---------|
| `TERMINAL_MAX_SESSIONS` | Max PTY/user | 5 |
| `TERMINAL_IDLE_MS` | Idle timeout | 30m |
| `TERMINAL_CMD_TIMEOUT_MS` | Cmd timeout | 5m |
| `TERMINAL_MEMORY_MB` | Memory hint | 512 |
| `RUN_TIMEOUT_MS` | Code run timeout | 10m |
| `COMSPEC` / `SHELL` | Shell binary | OS defaults |
| `PATH`, `PATHEXT`, `SYSTEMROOT`, `HOME`, `USERPROFILE`, `TEMP`, `TMP`, `LANG` | Passed into sandboxed exec | Process env |

---

## Tools / MCP / Observability

| Variable | Purpose | Default |
|----------|---------|---------|
| `OPENCLAW_MCP_SERVERS` | MCP server config JSON/string | — |
| `OBS_DEBUG` | Verbose obs bridge logs | unset |
| `REDIS_URL` | Redis (tests/optional) | `redis://127.0.0.1:6379` |

---

## Frontend

| Variable | Purpose | Required | Default |
|----------|---------|----------|---------|
| `VITE_API_URL` | API base URL | Optional | `http://localhost:5000/api` |

---

## CI-Only (workflow)

Set in `.github/workflows/ci.yml`: test JWT/encryption secrets, `CORS_ORIGINS`, `RATE_LIMIT_DISABLED`, `OPENCLAW_MOCK_LLM`, `DATABASE_URL`, `REDIS_URL`, `COVERAGE_THRESHOLD`.
