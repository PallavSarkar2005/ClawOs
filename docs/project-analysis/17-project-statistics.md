# 17 — Project Statistics

Measured on 2026-07-25 from the workspace (excluding `node_modules`, `dist`, `coverage`, `uploads`, `workspaces`, `.git`).

| Metric | Count | Method |
|--------|------:|--------|
| Folders | **133** | Recursive directories |
| Files | **414** | Recursive files |
| LOC (js/jsx/css/prisma/sql/yml/json/md/html, excl. package-lock) | **~61,862** | Line count |
| LOC (`.js`/`.jsx` only) | **~54,698** | Line count |
| Prisma models | **106** | `^model ` in schema.prisma |
| Route modules | **19** | `backend/src/routes/*.js` |
| HTTP route handlers | **~262** | `router.(get\|post\|put\|patch\|delete)` |
| Frontend pages (jsx under pages/) | **17** | File count |
| Frontend component files under `components/` | **24** | js/jsx files |
| Backend test files (`*.test.js`) | **38** | File count |
| Tool category files | **8** | `tools/categories/*.js` |
| Built-in tool IDs | **~60** | `id: "..."` in categories |
| Workflow node types | **34** | `NODE_TYPES` keys |
| Autonomy agent types | **13** | `agentDefs` keys (+ 3 aliases) |
| Runtime agent files | **6** | `runtime/agents/*.js` |
| Legacy agent files | **10** | `src/agents/*.js` |
| E2E scenarios | **5** | `tests/e2e/` |
| Integration test files | **17** | `tests/integration/` |
| GitHub workflow files | **1** | `ci.yml` |
| Docker Compose files | **2** | root + test |
| Application Dockerfiles | **0** | Search |

### Frontend routes (configured)

Landing + 6 auth-related + 10 protected app routes (+ `/signup` redirect, `/account` alias) ≈ **17 page components**, **18 path entries** including redirect/fallback.

### Workflows

Workflow **engine** is one platform; user-defined workflow **instances** are data (DB), not a static code count.

### AI agents (code-defined)

| Group | Count |
|-------|------:|
| Autonomy specialists | 13 |
| Runtime specialists | 5 (+ base) |
| Legacy agent modules | 10 |

Do not sum naively — some overlap conceptually (research/coder/tester aliases).
