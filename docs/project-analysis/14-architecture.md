# 14 — Architecture

---

## High-Level Architecture

```
+------------------+          HTTPS/JSON + SSE/WS         +------------------+
|  React SPA       | <----------------------------------> |  Express API     |
|  Vite / Tailwind |          cookies + JWT               |  Node.js         |
+--------+---------+                                      +--------+---------+
         |                                                         |
         | localStorage UI state                                   |
         v                                                         v
+------------------+                                      +------------------+
| Browser          |                                      | PostgreSQL 17    |
| Monaco / xterm   |                                      | + pgvector       |
+------------------+                                      +--------+---------+
                                                                   |
                                                          optional Redis (CI/cache)
```

Monorepo-style layout: `frontend/` + `backend/` + Compose infra. No BFF separate from Express.

---

## Frontend Architecture

- **SPA** with React Router protected/public routes
- **State:** AuthContext + PreferencesContext (no global store lib)
- **Data:** Axios modules per domain; SSE via `fetch` for chat runtime; WS for terminals
- **Code-split:** lazy Monaco, bottom panel, preview, intelligence
- **Design:** Tailwind v4 + CSS tokens + Framer Motion
- **Pages as feature hubs:** large pages (Chat, Projects, Workflows, Memory) compose specialized panels

---

## Backend Architecture

Layering (practical, not strict Clean Architecture):

1. **Routes** → middleware (auth, rate limit, validate, upload)
2. **Controllers** → request/response mapping
3. **Services / engines** → domain logic (auth, terminal, git, runtime, workflows, …)
4. **Repositories / Prisma** → persistence
5. **Workers** → indexing, memory scheduler, knowledge queue

Cross-cutting: observability bridges, tool platform, env fail-fast.

Entry: `server.js` (HTTP + WS) → `app.js` (middleware + routers).

---

## Database Architecture

- Single Postgres database, multi-domain schema (106 models)
- Logical domains: auth, chat, memory, documents, workflows, tools, context, knowledge, intelligence, observability, autonomy, projects
- Vectors colocated via pgvector (not a separate vector service)
- Soft deletes / versioning on selected entities (Memory, Document, Workflow versions)

---

## AI Architecture

See [08-ai-architecture.md](./08-ai-architecture.md).

Summary: Context → Planner → Coordinator/Autonomy → Tools → Observability, with Memory/Knowledge/Intelligence as retrieval backends.

---

## Workflow Architecture

DAG definition (JSON + optional normalized nodes/edges) → validator → runtime waves → node handlers → checkpoints/artifacts → triggers/schedulers.

Integrates agents and tools as first-class node types. See [10-workflow-engine.md](./10-workflow-engine.md).

---

## Observability Architecture

```
Subsystem event --> bridge --> ObsTrace/ObsSpan (+ domain traces)
                              --> metrics / alerts / replay
                              --> Observability API --> UI
```

Bridges: coordinator, workflow, tools, llm, knowledge, context, intelligence, autonomy.

---

## Workspace Architecture

```
Project row (DB)  <-->  workspaces/<projectId>/ (disk)
       |
       +--> files API, Monaco UI
       +--> PTY/WS terminals
       +--> git service
       +--> intelligence indexer
       +--> run service / preview
```

---

## Security Architecture

Defense in depth: env secret strength → Helmet/CORS → rate limits → JWT cookies → Zod → ownership filters → path sandbox → upload auth → optional approval gates for autonomy.
