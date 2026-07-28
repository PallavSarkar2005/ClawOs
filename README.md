<h1 align="center">OpenClaw</h1>

<p align="center"><strong>AI operating system for multi-agent software engineering</strong></p>

<p align="center">
  Express agent runtime · Prisma + pgvector · React workspace · Docker Compose
</p>

<p align="center">
  <a href="https://github.com/PallavSarkar2005/ClawOs/releases"><img src="https://img.shields.io/badge/release-v1.1.1-blue.svg" alt="Release" /></a>
  <a href="docker-compose.prod.yml"><img src="https://img.shields.io/badge/Docker-Compose-2496ED.svg?logo=docker&logoColor=white" alt="Docker" /></a>
  <a href="https://nodejs.org/"><img src="https://img.shields.io/badge/Node.js-20-339933.svg?logo=nodedotjs&logoColor=white" alt="Node.js" /></a>
  <a href="https://react.dev/"><img src="https://img.shields.io/badge/React-19-61DAFB.svg?logo=react&logoColor=black" alt="React" /></a>
  <a href="https://www.prisma.io/"><img src="https://img.shields.io/badge/Prisma-6-2D3748.svg?logo=prisma&logoColor=white" alt="Prisma" /></a>
  <a href="https://www.postgresql.org/"><img src="https://img.shields.io/badge/PostgreSQL-17%20%2B%20pgvector-4169E1.svg?logo=postgresql&logoColor=white" alt="PostgreSQL" /></a>
  <a href="https://redis.io/"><img src="https://img.shields.io/badge/Redis-7%20(Compose)-DC382D.svg?logo=redis&logoColor=white" alt="Redis" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License" /></a>
  <a href="https://github.com/PallavSarkar2005/ClawOs/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/PallavSarkar2005/ClawOs/ci.yml?branch=main&label=CI" alt="CI" /></a>
  <a href="backend/package.json"><img src="https://img.shields.io/badge/tests-unit%20%7C%20integration%20%7C%20e2e-brightgreen.svg" alt="Tests" /></a>
</p>

**OpenClaw** (repo folder: `ClawOs`) is a full-stack agent platform: a Node/Express backend under `backend/src/` runs chat through `runtime/` (planner + coordinator), tools, workflows, knowledge/memory, autonomy, and observability; a React 19 + Vite SPA under `frontend/` provides dashboard, chat, projects (Monaco + xterm), workflows, memory, autonomy, and settings. Persistence is PostgreSQL 17 with **pgvector** via Prisma. Production traffic enters through the Nginx frontend container, which proxies `/api` and `/ws` to the backend.

---

## Features

Grounded in routes mounted in `backend/src/app.js` and pages under `frontend/src/pages/`.

| Feature | What exists in this repo |
|---------|--------------------------|
| **Multi-agent runtime** | `backend/src/runtime/` — planner + coordinator; agents: research, architect, coder, tester, reviewer. Chat streams via `/api/chat` + `/api/runtime`. |
| **AI chat & skills** | `ChatPage.jsx`, `SkillsPage.jsx` — conversations, skill personas (`/api/skills`), cancel/retry. |
| **Workflow engine** | `backend/src/workflows/` + `WorkflowsPage.jsx` — DAG definitions, node handlers, execute/pause/approve, schedules & webhooks (`/api/workflows`). |
| **Context engine** | `backend/src/context/` — multi-source context build (`/api/context`). |
| **Knowledge (RAG)** | `backend/src/knowledge/` — hybrid/semantic search on pgvector (`/api/knowledge`); UI tabs on `MemoryPage.jsx`. |
| **Memory & documents** | `backend/src/memory/` — memories + PDF/DOCX/TXT ingestion (`/api/memory`, `/api/documents`). |
| **Tool platform** | `backend/src/tools/` — registry, categories (filesystem, git, terminal, …), plugins under `backend/plugins/`, MCP connect (`/api/tools`). |
| **Projects workspace** | Disk workspaces + Monaco (`MonacoWorkspace.jsx`), file APIs (`/api/projects`). |
| **Terminal** | `terminal.service.js` + xterm — PTY over WebSocket from the projects UI. |
| **Git** | `git.service.js` + git tools — status/diff/stage/commit/push/pull from UI and agents. |
| **Workspace intelligence** | `backend/src/intelligence/` — repo index under `/api/projects/:projectId/intelligence` (panel on Projects). |
| **Autonomy** | `backend/src/autonomy/` + `AutonomyPage.jsx` — goals, plans, specialist agents, approvals (`/api/autonomy`). |
| **Observability** | `backend/src/observability/` + `ObservabilityPage.jsx` — traces/spans/prompt & tool traces (`/api/observability`). |
| **Auth** | JWT access + refresh cookies (`/api/auth`) — register, login, reset, verify email. |
| **Docker** | `docker-compose.yml` (Postgres + Redis for local data); `docker-compose.prod.yml` (frontend Nginx + backend + Postgres + Redis). |

**Honest note:** Redis is started by Compose and `REDIS_URL` appears in env templates/tests; there is no Redis client wired into `backend/src` application code yet. Browser-related tools exist under `tools/categories/browser.tools.js` without Playwright/Puppeteer — treat automation depth as limited.

---

## Architecture

```mermaid
flowchart TB
  Browser --> SPA["React 19 + Vite<br/>frontend/src"]
  SPA --> Nginx["Nginx<br/>SPA + /api + /ws proxy"]
  Nginx --> API["Express 5<br/>backend/src/app.js"]
  API --> Runtime["runtime/"]
  API --> Workflows["workflows/"]
  API --> Knowledge["knowledge/ + memory/"]
  API --> Context["context/"]
  API --> Autonomy["autonomy/"]
  API --> Tools["tools/"]
  API --> Intel["intelligence/"]
  API --> Obs["observability/"]
  Runtime --> Tools
  Runtime --> LLM["LLM clients<br/>OpenRouter / Groq / Ollama"]
  Autonomy --> Tools
  API --> PG[("PostgreSQL 17 + pgvector<br/>Prisma")]
  API -.->|"REDIS_URL configured;<br/>client not in app yet"| Redis[("Redis 7")]
```

Production layout matches [`docs/deployment/docker.md`](docs/deployment/docker.md). Diagram asset: [`docs/images/architecture.svg`](docs/images/architecture.svg).

---

## Tech stack

| Layer | In this repository |
|-------|--------------------|
| Frontend | React 19, Vite 8, Tailwind 4, React Router 7, Monaco, xterm.js, Framer Motion, Axios |
| Backend | Node 20 (CI), Express 5, Zod, Helmet, cookie-parser, Multer, `ws`, `node-pty`, OpenAI SDK |
| Data | PostgreSQL 17 (`pgvector/pgvector:pg17`), Prisma 6 |
| AI | OpenRouter / Groq / Ollama via runtime LLM client + settings integrations |
| Infra | Docker Compose; Nginx gateway in prod frontend image; Redis 7 service in Compose |
| Auth | bcryptjs, JWT cookies |
| Tests | Node test runner + c8 — `npm run test:unit` / `test:integration` / `test:e2e` in `backend/` |
| CI | `.github/workflows/ci.yml` |

---

## 🖼️ Screenshots

> Screenshots will be added after the first public production deployment.

Planned captures (see [`docs/images/README.md`](docs/images/README.md)):

| Asset | UI |
|-------|-----|
| `docs/images/hero.png` | Product hero |
| `docs/images/dashboard.png` | `/dashboard` |
| `docs/images/chat.png` | `/chat` |
| `docs/images/workflow.png` | `/workflows` |
| `docs/images/terminal.png` | Projects PTY / xterm |
| `docs/images/projects.png` | `/projects` Monaco workspace |
| `docs/images/observability.png` | `/observability` |

`docs/images/architecture.svg` is already included under [Architecture](#architecture).

---

## 🎥 Demo

> A walkthrough GIF will be added in v1.2.0.

Target file: [`docs/images/demo.gif`](docs/images/demo.gif) (chat → edit in Projects → run a workflow).

---

## Installation

**Prerequisites:** Node.js 20+, npm, Docker.

```powershell
# Windows
git clone https://github.com/PallavSarkar2005/ClawOs.git
cd ClawOs
Copy-Item .env.development.example .env
```

```bash
# Linux / macOS
git clone https://github.com/PallavSarkar2005/ClawOs.git
cd ClawOs
cp .env.development.example .env
```

Env catalogs: [`.env.example`](.env.example), [`docs/deployment/environment.md`](docs/deployment/environment.md). Backend fail-fast secrets: `DATABASE_URL`, `JWT_SECRET`, `JWT_REFRESH_SECRET`, `ENCRYPTION_KEY` (see `backend/src/config/env.js`).

---

## Local development

```bash
# 1) Postgres (host :5433) + Redis (:6379)
docker compose up -d

# 2) API
cd backend
cp .env.example .env
npm install
npm run ensure-env
npx prisma generate
npm run db:migrate
npm run dev
# → http://localhost:5000  (/health, /ready)

# 3) SPA (new terminal)
cd frontend
cp .env.example .env
npm install
npm run dev
# → http://localhost:5173  (VITE_API_URL=http://localhost:5000/api)
```

```bash
cd backend
npm run test:unit   # default npm test
```

---

## Docker deployment

**Data services only (dev):**

```bash
docker compose up -d
```

**Full stack (prod Compose):** frontend Nginx + backend + Postgres + Redis.

```powershell
Copy-Item .env.production.example .env
```

```bash
cp .env.production.example .env
# set POSTGRES_PASSWORD, JWT_SECRET, JWT_REFRESH_SECRET, ENCRYPTION_KEY, APP_URL, CORS_ORIGINS
docker compose -f docker-compose.prod.yml up --build
```

App gateway: `http://127.0.0.1:8080` (default `FRONTEND_PORT`). Details: [`docs/deployment/docker.md`](docs/deployment/docker.md).

---

## Folder structure

```
ClawOs/
├── backend/
│   ├── prisma/              # schema.prisma, migrations, init-pgvector.sql
│   ├── plugins/             # Tool SDK example (example-echo.js)
│   ├── src/
│   │   ├── runtime/         # planner, coordinator, agents, llm.client
│   │   ├── workflows/       # DAG engine + node handlers
│   │   ├── knowledge/       # RAG / pgvector retrieval
│   │   ├── memory/          # memories + document parsing
│   │   ├── context/         # context sessions / ranking
│   │   ├── tools/           # tool registry, MCP, categories
│   │   ├── autonomy/        # autonomous engineer
│   │   ├── intelligence/    # repo indexing
│   │   ├── observability/   # traces / bridges
│   │   ├── routes/          # Express routers mounted in app.js
│   │   ├── services/        # auth, git, terminal, workspace, …
│   │   ├── app.js
│   │   └── server.js
│   ├── tests/               # integration + e2e
│   └── Dockerfile
├── frontend/
│   ├── src/pages/           # Dashboard, Chat, Projects, Workflows, …
│   ├── src/components/      # workspace, observability, autonomy, …
│   ├── nginx.conf           # prod reverse proxy
│   └── Dockerfile
├── docs/
│   ├── deployment/          # docker.md, environment.md
│   ├── images/              # README assets (placeholders)
│   └── project-analysis/    # deep dive (not duplicated here)
├── docker-compose.yml
├── docker-compose.prod.yml
└── .github/workflows/ci.yml
```

---

## Roadmap

Derived from gaps already noted in [`docs/project-analysis/20-future-roadmap.md`](docs/project-analysis/20-future-roadmap.md) — not a marketing backlog.

| | |
|--|--|
| **Done (v1.1.x)** | Runtime, workflows, knowledge/memory, context, tools/MCP, projects IDE, terminal, git, intelligence, autonomy, observability, auth, prod Compose, CI |
| **Next** | Wire Redis client (or drop unused service), raise coverage on auth/sandbox, frontend smoke E2E, OpenAPI from Zod, real README screenshots/GIF |
| **Later** | Stronger script isolation, object storage for uploads/artifacts, unify legacy `src/agents` with `runtime` + autonomy registries |
| **v2 direction** | Stateless API scaling for PTY/jobs, clearer multi-tenant RBAC |

---

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md). Please follow the [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md). Security reports: [`SECURITY.md`](SECURITY.md).

```bash
# typical loop
docker compose up -d
cd backend && npm run dev
cd frontend && npm run dev
cd backend && npm run test:unit
```

---

## License

[MIT](LICENSE) © 2026 Pallav Sarkar
