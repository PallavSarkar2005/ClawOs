# 02 — Folder Structure

Responsibilities derived from directory layout and source usage. Paths are relative to the repository root.

---

## Repository Root

```
ClawOs/
├── .github/workflows/     # CI pipelines
├── backend/               # Express API, AI runtime, Prisma
├── frontend/              # React SPA (Vite)
├── docs/                  # PRD + this project-analysis
├── docker-compose.yml     # Dev Postgres (pgvector) + Redis
├── README.md
├── .gitignore
└── package-lock.json      # Minimal root lockfile
```

| Path | Responsibility |
|------|----------------|
| `.github/workflows/` | GitHub Actions CI (unit, integration, e2e, quality gate) |
| `backend/` | Entire server: HTTP API, agents, tools, workflows, DB |
| `frontend/` | Client SPA: pages, components, API clients |
| `docs/` | Product PRD (`PRD.md`) and generated analysis |
| `docker-compose.yml` | Local infra: Postgres:5433, Redis:6379 |

---

## Backend (`backend/`)

```
backend/
├── prisma/                # Schema, migrations, pgvector init
├── plugins/               # Hot-loadable tool plugins
├── scripts/               # Env, test DB, preflight helpers
├── src/                   # Application source
├── tests/                 # Integration + E2E + helpers
├── uploads/               # Runtime uploads (gitignored content)
├── workspaces/            # Per-project filesystem sandboxes
├── coverage/              # c8 output (generated)
├── docker-compose.test.yml
├── package.json
└── .env.example
```

### `backend/src/`

| Folder | Responsibility |
|--------|----------------|
| `agents/` | Legacy / specialized agent modules (router, research, writer, websearch, etc.) |
| `autonomy/` | Autonomous Software Engineer: planner, execution, approvals, improvement loops |
| `config/` | Env validation (`env.js`), AI provider defaults (`ai.config.js`) |
| `context/` | Context engine: ranking, compression, budget, cache, sources |
| `controllers/` | Express controllers for route handlers |
| `database/` | Prisma client / DB access helpers |
| `intelligence/` | Repository indexing, symbols, graphs, architecture, navigation |
| `knowledge/` | Knowledge engine: hybrid search, graph, embeddings, evaluation |
| `memory/` | Memory CRUD, embeddings, documents, chunking, workers |
| `middleware/` | Auth, rate limit, Zod validate, multer uploads |
| `observability/` | Traces, spans, metrics, alerts, replay, bridges |
| `repositories/` | Data-access helpers (where used outside memory repos) |
| `routes/` | 19 Express routers mounted in `app.js` |
| `runtime/` | Multi-agent coordinator, planner, LLM client, state machine |
| `services/` | Domain services (auth, git, terminal, projects, LLM providers) |
| `tools/` | Tool SDK, registry, executor, categories, MCP, plugins |
| `utils/` | Shared utilities (e.g. `safe-exec`) |
| `validators/` | Zod schemas for request validation |
| `workflows/` | Workflow DAG engine, nodes, scheduler, triggers, sandbox |
| `__tests__/` | Unit tests colocated under src |
| `app.js` | Express app wiring (helmet, CORS, routes) |
| `server.js` | HTTP + WebSocket server entry |

### `backend/src/tools/`

| Path | Responsibility |
|------|----------------|
| `sdk/define-tool.js` | Tool definition helper |
| `engine/` | Registry, executor, permissions, cache, self-correct, observability |
| `categories/` | Built-in tools: filesystem, terminal, git, browser, memory, documents, workspace, preview |
| `mcp/client.js` | MCP server connection from `OPENCLAW_MCP_SERVERS` |
| `plugins/loader.js` | Load tools from `backend/plugins/` |

### `backend/src/workflows/`

| Path | Responsibility |
|------|----------------|
| `engine/runtime.js` | Workflow execution loop |
| `engine/state-machine.js` | Status transitions |
| `engine/concurrency.js` | Worker pools / limits |
| `nodes/handlers.js` | Per-node-type handlers |
| `dag/graph.js` | DAG adjacency / cycles |
| `expression/engine.js` | Conditions / expressions |
| `scheduler/` | Cron / one-shot schedules |
| `triggers/` | Webhook and event triggers |
| `security/sandbox.js` | Custom script isolation |
| `templates/` | Template catalog |

### `backend/src/autonomy/`

| Path | Responsibility |
|------|----------------|
| `engine.js` | Long-running autonomous sessions |
| `planner/` | Master plan + task decompose |
| `execution/` | Task runner |
| `loops/improvement.js` | Build → test → review cycles |
| `agents/registry.js` | 13 specialist agent types |
| `approval/gate.js` | Human approvals |
| `decision/`, `quality/`, `review/`, `testing/`, `git/` | Supporting autonomy subsystems |

### `backend/prisma/`

| Path | Responsibility |
|------|----------------|
| `schema.prisma` | 106 models |
| `migrations/` | SQL migrations including pgvector indexes |
| `init-pgvector.sql` | `CREATE EXTENSION vector` for Compose |

### `backend/tests/`

| Path | Responsibility |
|------|----------------|
| `setup/` | Test env + DB bootstrap |
| `helpers/` | Auth, API, fixtures, mock LLM, temp FS/git, Redis soft-check |
| `integration/` | HTTP + subsystem integration tests |
| `e2e/` | Five scenario suites |
| `reports/` | Generated report artifacts |

---

## Frontend (`frontend/`)

```
frontend/
├── public/
├── src/
│   ├── api/           # Domain API modules
│   ├── assets/
│   ├── components/    # Shared + feature UI
│   ├── context/       # Auth + Preferences
│   ├── design/        # Tokens
│   ├── layouts/       # DashboardLayout (present; pages often embed Sidebar)
│   ├── pages/         # Route-level screens
│   ├── routes/        # AppRoutes + ProtectedRoute
│   ├── services/      # Axios client
│   ├── index.css
│   ├── App.jsx
│   └── main.jsx
├── dist/              # Build output
├── eslint.config.js
├── package.json
└── vite.config.*
```

| Folder | Responsibility |
|--------|----------------|
| `src/api/` | Thin wrappers: chat, memory, knowledge, workflows, projects, autonomy, observability, etc. |
| `src/services/` | Shared Axios instance + 401 refresh |
| `src/pages/` | Full screens mapped in `AppRoutes.jsx` |
| `src/components/ui/` | Design-system primitives (Button, Modal, …) |
| `src/components/chat/` | Execution timeline / inspectors |
| `src/components/workspace/` | IDE: explorer, Monaco, terminal, preview |
| `src/components/intelligence/` | Repo intelligence panel |
| `src/components/observability/` | Trace/metric panels |
| `src/components/autonomy/` | Mission-control panels |
| `src/components/workflows/` | Workflow builder styles/assets |
| `src/context/` | Global client state |
| `src/routes/` | Routing + auth gates |

---

## Docs (`docs/`)

| Path | Responsibility |
|------|----------------|
| `docs/PRD.md` | Product requirements / vision document |
| `docs/project-analysis/` | This analysis set |

---

## Runtime Data Directories

| Path | Responsibility |
|------|----------------|
| `backend/uploads/` | Avatars / documents (served under `/uploads` with auth) |
| `backend/workspaces/<id>/` | Project sandbox files on disk |
| `backend/coverage/` | Coverage reports from c8 |
