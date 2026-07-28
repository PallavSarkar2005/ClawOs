# 04 — APIs

Base URL: `/api` (frontend default `http://localhost:5000/api`).  
Global middleware: Helmet, CORS (credentials), JSON/urlencoded (2mb), cookie-parser, `apiLimiter()`.  
Unless noted, endpoints require `protect` (JWT via cookie or `Authorization` header).

Validation: many routes use `validate(zodSchema, source)` from `middleware/validate.middleware.js`.  
Rate limiters: `authLimiter`, `passwordResetLimiter`, `chatLimiter`, `memoryLimiter`, `uploadLimiter`, etc.

Static: `GET /uploads/*` — **authenticated** static files.

Route registration: `backend/src/app.js`.

---

## Auth — `/api/auth` (`auth.routes.js`)

| Method | Route | Auth | Purpose |
|--------|-------|------|---------|
| POST | `/register` | Public + authLimiter | Create user |
| POST | `/login` | Public + authLimiter | Login, set cookies |
| POST | `/logout` | protect | Logout session |
| POST | `/logout-everywhere` | protect | Revoke all |
| POST | `/refresh` | Public (refresh cookie) | Rotate tokens |
| GET | `/me` | protect | Current user |
| PUT | `/profile` | protect + multer avatar | Update profile |
| PUT | `/change-password` | protect | Change password |
| POST | `/forgot-password` | passwordResetLimiter | Request reset |
| POST | `/reset-password` | passwordResetLimiter | Apply reset token |
| GET | `/verify-email` | Public | Verify email token |
| DELETE | `/account` | protect | Delete account |
| GET | `/sessions` | protect | List sessions |
| DELETE | `/sessions/:sessionId` | protect | Revoke one |
| DELETE | `/sessions` | protect | Revoke others |

**DB:** User, RefreshToken, Session.

---

## Chat — `/api/chat` (`chat.routes.js`)

| Method | Route | Auth | Purpose |
|--------|-------|------|---------|
| POST | `/conversation` | protect + chatLimiter | Create conversation |
| GET | `/conversation` | protect + chatLimiter | List conversations |
| POST | `/message` | protect + chatLimiter + validate | Send message (legacy/simple path) |
| GET | `/:conversationId` | protect + validate | List messages |
| DELETE | `/conversation/:id` | protect + validate | Delete conversation |

**DB:** Conversation, Message.

---

## Runtime — `/api/runtime` (`runtime.routes.js`)

| Method | Route | Auth | Purpose |
|--------|-------|------|---------|
| POST | `/message` | protect + chatLimiter + validate | Coordinator message |
| POST | `/message/stream` | protect + chatLimiter + validate | SSE stream coordinator |
| GET | `/executions` | protect | List agent executions |
| GET | `/executions/:id` | protect + validate | Execution detail |
| GET | `/executions/:id/stream` | protect + validate | Stream execution events |
| POST | `/executions/:id/cancel` | protect + validate | Cancel |
| POST | `/executions/:id/retry` | protect + validate | Retry |

**DB:** AgentExecution, AgentStep, AgentToolCall, …

---

## AI — `/api/ai` (`ai.routes.js`)

| Method | Route | Auth | Purpose |
|--------|-------|------|---------|
| GET | `/models` | protect (typical) | List models per provider |
| POST | `/provider` | protect | Set active provider |

*(Exact middleware mirrors other authenticated routers; see `ai.routes.js`.)*

---

## Skills — `/api/skills` (`skill.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/` | List skills |
| POST | `/` | Create skill |
| DELETE | `/:id` | Delete skill |

**DB:** Skill.

---

## Memory — `/api/memory` (`memory.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/stats` | Memory stats |
| GET | `/history` | Access history |
| POST | `/search` | Semantic search |
| POST | `/context` | Build context pack |
| GET/POST | `/collections` | List/create collections |
| PATCH/DELETE | `/collections/:id` | Update/delete |
| POST | `/collections/:id/items` | Add item |
| DELETE | `/collections/:id/items/:memoryId` | Remove item |
| GET/POST | `/relationships` | List/create edges |
| DELETE | `/relationships/:id` | Delete edge |
| GET | `/graph/:id` | Traverse graph |
| GET/POST | `/documents`… | Document upload/list/chunks/reindex |
| GET | `/jobs`, `/jobs/:jobId` | Index jobs |
| GET/POST | `/` | List/create memories |
| DELETE | `/` | Delete all |
| GET/PATCH/DELETE | `/:id` | CRUD one |
| POST | `/:id/pin` | Pin |
| POST | `/:id/reembed` | Re-embed |

Limiter: `memoryLimiter` (+ `uploadLimiter` on upload). **DB:** Memory*, Document*, IndexJob.

---

## Knowledge — `/api/knowledge` (`knowledge.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| POST | `/search`, `/search/hybrid`, `/search/semantic` | Search modes |
| GET | `/search/history` | History |
| GET | `/graph/:id`, `/graph-metrics` | Graph |
| GET/POST | `/collections` | Collections |
| GET | `/pinned`, `/archived` | Filters |
| POST | `/memories/:id/reinforce` | Reinforce |
| GET | `/index/status` | Index status |
| POST | `/index/optimize` | Optimize indexes |
| GET | `/embeddings/status` | Embedding status |
| POST | `/embeddings/backfill` | Backfill |
| GET | `/inspector/:id` | Inspect retrieval |
| POST | `/evaluate` | Eval quality |
| GET | `/nodes`, `/nodes/:id` | Nodes |

---

## Context — `/api/context` (`context.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| POST | `/preview`, `/rank`, `/compress`, `/allocation` | Context ops |
| POST | `/debug/retrieval` | Debug |
| GET | `/sessions`, `/sessions/:id` | Sessions |
| POST | `/sessions/:id/replay` | Replay |
| GET | `/cache` | Cache stats |
| POST | `/cache/invalidate` | Invalidate |

---

## Workflows — `/api/workflows` (`workflow.routes.js`)

| Method | Route | Auth notes | Purpose |
|--------|-------|------------|---------|
| GET | `/meta/node-types` | protect | Node type catalog |
| GET/POST | `/templates` | protect | Templates |
| POST | `/templates/:templateId/create` | protect | Instantiate |
| POST | `/import` | protect | Import JSON |
| POST | `/hooks/:triggerId` | **Public webhook** | Fire trigger |
| GET | `/executions/:executionId` | protect | Status |
| GET | `/executions/:executionId/stream` | protect | SSE |
| POST | `/executions/:executionId/{pause,resume,cancel,retry,approve}` | protect | Control |
| GET/POST | `/` | protect | List/create |
| GET/PUT/PATCH/DELETE | `/:id` | protect | CRUD |
| POST | `/:id/{clone,publish,validate,layout,execute}` | protect | Lifecycle |
| GET | `/:id/{export,executions,history,metrics,schedules,triggers}` | protect | Meta |
| POST | `/:id/{schedules,triggers}` | protect | Create schedule/trigger |

**DB:** Workflow*, WorkflowExecution*, WorkflowTrigger, WorkflowSchedule, …

---

## Tools — `/api/tools` (`tools.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/catalog`, `/`, `/active`, `/metrics` | Catalog / list / metrics |
| GET | `/executions`, `/executions/:id` | Execution history |
| POST | `/executions/:id/replay`, `/cancel` | Replay / cancel |
| POST | `/parallel` | Parallel invoke |
| POST | `/plugins/reload` | Reload plugins |
| GET/POST | `/mcp` | List / connect MCP |
| DELETE | `/mcp/:id` | Disconnect |
| GET | `/:id` | Tool detail |
| POST | `/:id/invoke` | Invoke tool |

---

## Autonomy — `/api/autonomy` (`autonomy.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/dashboard`, `/agents`, `/history` | Overview |
| POST/GET | `/goals` | Goals |
| GET/PATCH | `/goals/:id` | Goal detail/update |
| POST | `/goals/:id/plan` | Plan |
| POST | `/decompose`, `/execute` | Decompose / start session |
| GET | `/sessions`, `/sessions/:id`, `/sessions/:id/progress` | Sessions |
| GET | `/sessions/:id/stream` | SSE |
| POST | `/sessions/:id/{cancel,resume}` | Control |
| GET | `/artifacts`, `/artifacts/:id` | Artifacts |
| GET | `/decisions`, `/approvals` | Decisions / approvals |
| POST | `/approvals/:id/resolve` | Resolve approval |
| GET | `/builds`, `/tests`, `/reviews` | Quality artifacts |

---

## Observability — `/api/observability` (`observability.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/dashboard`, `/search`, `/metrics`, `/logs`, `/alerts` | Ops views |
| POST | `/alerts/:id/{acknowledge,resolve}` | Alert lifecycle |
| GET | `/traces/:traceId`, `/timeline`, `/stream`, `/export` | Trace |
| POST | `/traces/:traceId/replay` | Create replay |
| GET | `/replays`, `/replays/:id` | Replays |
| POST | `/replays/:id/play` | Play |
| POST | `/actions` | Record user action |
| POST | `/maintenance` | Maintenance |

---

## Intelligence — `/api/projects/:projectId/intelligence` (`intelligence.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/status` | Index status |
| POST | `/index` | Trigger index |
| GET | `/graphs`, `/symbols`, `/metrics`, `/debt`, `/architecture` | Analysis |
| GET/POST | `/search`, `/ask`, `/impact` | Query |
| GET | `/definition`, `/references`, `/peek`, `/call-hierarchy`, `/type-hierarchy`, `/breadcrumbs` | Navigation |
| POST | `/rename` | Rename symbol |
| GET/POST | `/memory` | Workspace memory |
| GET | `/observability` | Intel metrics |

---

## Projects — `/api/projects` (`project.routes.js`)

Large surface (~85 handlers) covering:

- Project CRUD + reorder
- File CRUD, rename, move, upload
- Logs, executions, diffs (accept/reject)
- AI edit
- Problems
- Workspace sync / detect type
- Runs start/stop/list
- Layout get/save
- Terminals list/create/delete + WS URL
- Git status/diff/stage/commit/checkout/push/pull

**Auth:** protect + workspace/git/terminal limiters as applied in the route file.  
**DB:** Project*, TerminalSession, CodeRun, ProjectDiff, AiExecution.

---

## Documents — `/api/documents` (`document.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/` | List |
| POST | `/upload` | Upload |
| DELETE | `/:id` | Delete |

---

## Dashboard — `/api/dashboard` (`dashboard.routes.js`)

| Method | Route | Purpose |
|--------|-------|---------|
| GET | `/stats` | Aggregate counts |
| GET | `/activity` | Activity feed |

---

## Settings / Integrations / Data

**Settings** (`settings.routes.js`): GET/PUT `/api/settings`  
**Integrations** (`integrations.routes.js`): list/connect/test/disconnect  
**Data** (`data.routes.js`): export account/conversations/memories; delete bulk data; clear cache  

**DB:** Setting, Integration (+ cascading user data ops).

---

## Request / Response Conventions (observed)

- JSON bodies; errors as `{ message }` (and validation `{ errors: [{ path, message, code }] }`).
- Streaming endpoints use SSE (`text/event-stream`) for runtime/workflows/autonomy/observability.
- Auth cookies: access + refresh (names set in auth service); `withCredentials: true` on client.
- Ownership: controllers load resources by id **and** `userId` / `ownerId` from `req.user` (IDOR mitigation pattern — verify per controller when changing code).

---

## Count

- **19** route modules mounted in `app.js`
- **~262** `router.(get|post|put|patch|delete)` registrations measured across `backend/src/routes/`
