# 01 — Tech Stack

Discovered from `backend/package.json`, `frontend/package.json`, Docker Compose, Prisma schema, CI, and source imports.

---

## Frontend

| Technology | Version / Detail | Where used |
|------------|------------------|------------|
| **React** | `^19.2.6` | SPA UI (`frontend/src/**`) |
| **React DOM** | `^19.2.6` | App bootstrap (`frontend/src/main.jsx`) |
| **Language** | JavaScript (JSX), `"type": "module"` | No TypeScript app sources; `@types/react` for editor tooling only |
| **Build tool** | Vite `^8.0.12` | `frontend/vite.config.*`, scripts `dev` / `build` / `preview` |
| **React plugin** | `@vitejs/plugin-react` `^6.0.1` | Vite React Fast Refresh |
| **Router** | `react-router-dom` `^7.17.0` | `frontend/src/routes/AppRoutes.jsx` |
| **State management** | React Context API | `AuthContext.jsx`, `PreferencesContext.jsx` — no Redux/Zustand |
| **Styling** | Tailwind CSS `^4.3.0` + `@tailwindcss/vite` | `frontend/src/index.css`, component CSS modules |
| **Design tokens** | Custom JS tokens | `frontend/src/design/tokens.js` |
| **Icons** | `lucide-react` `^1.18.0` | Pages and components |
| **Motion** | `framer-motion` `^12.42.2` | Landing, auth, dashboard transitions |
| **HTTP** | `axios` `^1.18.0` | `frontend/src/services/api.js` + `src/api/*` |
| **Markdown** | `react-markdown` + `remark-gfm` | Chat message rendering |
| **Code editor** | Monaco (`monaco-editor`, `@monaco-editor/react`) | Workspace IDE (`MonacoWorkspace.jsx`) |
| **Terminal UI** | `@xterm/xterm` + fit / web-links addons | `XTermTerminal.jsx` |
| **Layout** | `react-resizable-panels` | Projects IDE panels |
| **Lint** | ESLint 10 + react-hooks + react-refresh | `frontend/eslint.config.js` |
| **Prettier** | Not configured | No Prettier config found |

---

## Backend

| Technology | Version / Detail | Where used |
|------------|------------------|------------|
| **Runtime** | Node.js (CI uses 20; README says v18+) | `backend/src/server.js` |
| **Module system** | CommonJS (`"type": "commonjs"`) | Backend sources |
| **Framework** | Express `^5.2.1` | `backend/src/app.js`, routes |
| **Authentication** | JWT (`jsonwebtoken`) + httpOnly cookies | `auth.middleware.js`, `auth.service.js` |
| **Password hashing** | `bcryptjs` | Auth registration / login |
| **Validation** | Zod `^4.4.3` | `validators/`, `validate.middleware.js` |
| **Logging** | `console` (+ optional `OBS_DEBUG`) | No Winston/Pino package; observability via DB traces |
| **Security headers** | `helmet` | `app.js` |
| **CORS** | `cors` with credentials | `app.js` |
| **Cookies** | `cookie-parser` | Refresh / access cookies |
| **Rate limiting** | `express-rate-limit` | `rate-limit.middleware.js` |
| **Uploads** | `multer` | Avatar + document upload middleware |
| **WebSockets** | `ws` | Terminal PTY streaming |
| **PTY** | `node-pty` | Interactive terminals |
| **IDs** | `uuid` | Entity IDs / jobs |
| **HTTP client** | `axios` | LLM providers, webhooks, fetch tools |
| **Config** | `dotenv` + fail-fast `config/env.js` | Startup validation |
| **Hot reload** | `nodemon` (dev) | `npm run dev` |
| **Coverage** | `c8` | `npm run test:coverage` |

---

## Database

| Technology | Detail | Where used |
|------------|--------|------------|
| **Database** | PostgreSQL 17 (dev Compose), PG 16 (tests/CI) | `docker-compose.yml`, CI services |
| **ORM** | Prisma `^6.19.3` + `@prisma/client` | `backend/prisma/schema.prisma`, repositories |
| **Extension** | **pgvector** | `init-pgvector.sql`, knowledge migrations |
| **Vector indexes** | HNSW (cosine), IVFFlat (dot product) | Migrations under `prisma/migrations/` |
| **Embedding storage** | `vector(1536)` + JSON fallback fields | Memory, DocumentChunk, KnowledgeEmbedding |
| **Models** | 106 Prisma models | `schema.prisma` |

---

## AI / ML

| Technology | Detail | Where used |
|------------|--------|------------|
| **LLM SDK** | `openai` `^6.42.0` | OpenAI-compatible clients (OpenRouter etc.) |
| **LLM providers** | OpenRouter (default), Groq, Ollama | `config/ai.config.js`, `services/openrouter.js`, `groq.js`, `ollama.service.js`, `runtime/llm.client.js` |
| **Default chat models** | OpenRouter: `meta-llama/llama-3.3-70b-instruct`; Groq: `llama-3.3-70b-versatile`; Ollama: `llama3` | AI config + settings |
| **Embeddings** | Default provider `openrouter`, model `openai/text-embedding-3-small`, dim 1536 | `memory/services/embedding.service.js` |
| **Alt embedding keys** | OpenAI, Gemini/Google, Ollama | Same embedding service |
| **Vector DB** | PostgreSQL + pgvector (not Pinecone/Qdrant) | Knowledge + memory retrieval |
| **RAG pipeline** | Document parse → chunk → embed → hybrid search → citations | `memory/`, `knowledge/` |
| **Document parse** | `pdf-parse`, `mammoth` (DOCX) | Document services |
| **Web search** | DuckDuckGo-style browser/search tools | `tools/categories/browser.tools.js` |
| **Mock LLM** | `OPENCLAW_MOCK_LLM` in CI | Unit/integration isolation |

---

## Infrastructure

| Technology | Detail | Where used |
|------------|--------|------------|
| **Docker Compose (dev)** | Postgres pgvector:pg17 + Redis 7 | Root `docker-compose.yml` (ports 5433, 6379) |
| **Docker Compose (test)** | Postgres pgvector:pg16 | `backend/docker-compose.test.yml` (port 5434) |
| **Dockerfile** | None found | App not containerized in-repo |
| **Redis** | Optional; no Redis npm client in deps | Compose + CI + soft tests (`tests/helpers/redis.js`) |
| **CI/CD** | GitHub Actions | `.github/workflows/ci.yml` |
| **Testing** | Node.js built-in `node --test` | Unit / integration / E2E scripts |
| **Package managers** | npm (lockfiles present) | Root `package-lock.json` (minimal), backend/frontend installs |

---

## Developer Tools

| Tool | Status | Where |
|------|--------|-------|
| ESLint (frontend) | Configured | `frontend/eslint.config.js` |
| Prettier | Not present | — |
| GitHub Actions | `lint-and-unit`, `integration-e2e`, `quality-gate` | `.github/workflows/ci.yml` |
| Prisma CLI | generate / push / migrate | `backend` npm scripts |
| Env bootstrap | Auto-generate secrets | `backend/scripts/ensure-env.js` |
| Test preflight | Docker/DB/Redis checks | `backend/scripts/preflight-tests.js` |
| Plugin example | Tool SDK sample | `backend/plugins/example-echo.js` |

---

## Cross-cutting Libraries (supporting)

| Lib | Purpose |
|-----|---------|
| `cookie` (transitive via cookie-parser) | Cookie serialization |
| Google Fonts (frontend HTML) | Inter / Plus Jakarta Sans / JetBrains Mono referenced in CSS |

---

## Explicitly Not Present (verified by absence)

- No NestJS / Fastify / Next.js
- No Redux, Zustand, Recoil, TanStack Query
- No Winston / Pino / Bunyan logging package
- No Prettier
- No production Dockerfile
- No separate vector DB product (pgvector only)
- No Redis client dependency in `package.json` (Redis is infrastructure-optional)
