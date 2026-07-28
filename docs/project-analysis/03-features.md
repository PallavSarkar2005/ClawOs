# 03 — Features

Status values: **Implemented** | **Partial**. Only features evidenced in code are listed.

---

## Authentication

| Field | Detail |
|-------|--------|
| **Description** | Register/login, JWT access + refresh cookies, sessions, password reset, email verify, account delete |
| **How it works** | Credentials hashed with bcrypt; JWT issued; refresh tokens stored; `protect` middleware loads user; session revoke endpoints |
| **Files** | `backend/src/routes/auth.routes.js`, `controllers/*auth*`, `services/auth.service.js`, `middleware/auth.middleware.js`, `frontend/src/context/AuthContext.jsx`, auth pages |
| **DB tables** | `User`, `RefreshToken`, `Session` |
| **API** | `/api/auth/*` |
| **Frontend** | `/login`, `/register`, `/forgot-password`, `/reset-password/:token`, `/verify-email` |
| **AI agents** | None |
| **Dependencies** | `bcryptjs`, `jsonwebtoken`, `cookie-parser` |
| **Testing** | `tests/integration/auth.test.js`, `src/__tests__/auth-cookies.test.js` |
| **Status** | Implemented |

---

## Project / Workspace Management

| Field | Detail |
|-------|--------|
| **Description** | Create projects, file tree CRUD, layout persistence, runs, logs, diffs |
| **How it works** | Project metadata in Postgres; files on disk under `workspaces/`; sync/detect type; layout JSON saved |
| **Files** | `routes/project.routes.js`, `services/fs-workspace.service.js`, `frontend/src/pages/ProjectsPage.jsx`, `api/projectApi.js` |
| **DB** | `Project`, `ProjectFile`, `EditorTab`, `ProjectLog`, `ProjectDiff`, `CodeRun`, `TerminalSession`, `AiExecution` |
| **API** | `/api/projects/*` |
| **Frontend** | `/projects` |
| **Status** | Implemented |

---

## AI Chat + Multi-Agent Runtime

| Field | Detail |
|-------|--------|
| **Description** | Conversations with coordinator runtime, SSE streaming, cancel/retry |
| **How it works** | Message → planner → agent steps (topo order) → tools → streamed events → final reply |
| **Files** | `routes/chat.routes.js`, `routes/runtime.routes.js`, `runtime/coordinator.js`, `runtime/planner.js`, `frontend/pages/ChatPage.jsx`, `api/chatApi.js` |
| **DB** | `Conversation`, `Message`, `AgentExecution`, `AgentStep`, `AgentToolCall`, `AgentLog`, `AgentMetric`, `AgentStateTransition` |
| **API** | `/api/chat/*`, `/api/runtime/*` |
| **Frontend** | `/chat` |
| **AI agents** | Runtime: research, architect, coder, tester, reviewer (+ base); legacy `src/agents/*` |
| **Testing** | `tests/integration/coordinator.test.js`, `src/__tests__/runtime/*`, e2e scenario-1 |
| **Status** | Implemented |

---

## Repository Indexing / Workspace Intelligence

| Field | Detail |
|-------|--------|
| **Description** | Index repo files/symbols/deps; go-to-def; impact; architecture; ask codebase |
| **How it works** | Indexer + parsers → graphs; APIs under `/intelligence`; UI panel on projects |
| **Files** | `src/intelligence/*`, `routes/intelligence.routes.js`, `components/intelligence/IntelligencePanel.jsx` |
| **DB** | `Repository`, `RepositoryFile`, `Symbol`, `Reference`, `Dependency`, graphs, `ArchitectureSnapshot`, `CodeMetric`, `WorkspaceMemory`, `RepoIndexJob` |
| **API** | `/api/projects/:projectId/intelligence/*` |
| **Frontend** | Embedded in `/projects` |
| **Testing** | `intelligence/__tests__/intelligence-engine.test.js` |
| **Status** | Implemented |

---

## Knowledge Search (RAG v2)

| Field | Detail |
|-------|--------|
| **Description** | Hybrid/semantic search, graph, citations, embedding backfill, index optimize |
| **How it works** | Embeddings in pgvector; hybrid retrieval; retrieval/citation logs |
| **Files** | `src/knowledge/*`, `routes/knowledge.routes.js`, Memory page knowledge tabs, `api/knowledgeApi.js` |
| **DB** | `KnowledgeNode`, `KnowledgeEdge`, `Embedding`, `Retrieval`, `Citation`, `SearchHistory`, `KnowledgeCollection`, `KnowledgeJob`, … |
| **API** | `/api/knowledge/*` |
| **Frontend** | `/memory` (knowledge views) |
| **Testing** | knowledge unit + integration + e2e scenario-2 |
| **Status** | Implemented |

---

## Memory System

| Field | Detail |
|-------|--------|
| **Description** | Persistent memories with importance/decay, collections, graph edges, pin, re-embed |
| **How it works** | CRUD + scoring + embedding search; workers for indexing/decay |
| **Files** | `src/memory/*`, `routes/memory.routes.js`, `MemoryPage.jsx` |
| **DB** | `Memory`, `MemoryVersion`, `MemoryEdge`, `MemoryCollection*`, `MemoryAccessLog` |
| **API** | `/api/memory/*` |
| **Frontend** | `/memory` |
| **Status** | Implemented |

---

## Document Ingestion

| Field | Detail |
|-------|--------|
| **Description** | Upload PDF/DOCX/TXT, chunk, embed, reindex jobs |
| **How it works** | Multer upload → parse → chunk → index job → DocumentChunk embeddings |
| **Files** | memory document services, `routes/document.routes.js`, `DocumentsPage.jsx` |
| **DB** | `Document`, `DocumentChunk`, `IndexJob` |
| **API** | `/api/documents/*`, `/api/memory/documents/*` |
| **Frontend** | `/documents`, `/memory` |
| **Dependencies** | `pdf-parse`, `mammoth`, `multer` |
| **Status** | Implemented |

---

## Workflow Builder & Engine

| Field | Detail |
|-------|--------|
| **Description** | Visual DAG workflows, 34 node types, execute/pause/approve, schedules, webhooks |
| **How it works** | Definition JSON → validator → runtime topo waves → node handlers → checkpoints |
| **Files** | `src/workflows/*`, `routes/workflow.routes.js`, `WorkflowsPage.jsx`, `api/workflowApi.js` |
| **DB** | `Workflow*`, `WorkflowExecution*`, triggers, schedules, metrics, templates |
| **API** | `/api/workflows/*` |
| **Frontend** | `/workflows` |
| **Testing** | workflow unit/integration + e2e scenario-3 |
| **Status** | Implemented |

---

## Observability Dashboard

| Field | Detail |
|-------|--------|
| **Description** | Distributed traces, spans, prompt/tool traces, alerts, replay, metrics |
| **How it works** | Bridges emit traces during coordinator/workflow/tools/LLM; UI searches and inspects |
| **Files** | `src/observability/*`, `routes/observability.routes.js`, `ObservabilityPage.jsx` |
| **DB** | `ObsTrace`, `ObsSpan`, `ObsPromptTrace`, `ObsToolTrace`, … `ObsAlert`, `ObsReplay` |
| **API** | `/api/observability/*` |
| **Frontend** | `/observability` |
| **Testing** | observability unit/integration + e2e scenario-5 |
| **Status** | Implemented |

---

## Autonomous Engineer

| Field | Detail |
|-------|--------|
| **Description** | Goals → plans → multi-agent execution → build/test/review loops → approvals |
| **How it works** | Autonomy engine + 13 specialist agents + quality gates + artifact/decision persistence |
| **Files** | `src/autonomy/*`, `routes/autonomy.routes.js`, `AutonomyPage.jsx` |
| **DB** | `ProjectGoal`, `ExecutionPlan`, `ExecutionTask`, `AutonomousSession`, `ImprovementCycle`, `BuildResult`, `TestResult`, `ReviewResult`, `AutonomyApproval`, … |
| **API** | `/api/autonomy/*` |
| **Frontend** | `/autonomy` |
| **AI agents** | planner, researcher, architect, backend/frontend/database/devops/security/qa engineers, reviewer, documentation_writer, release_manager, project_manager |
| **Testing** | autonomy unit/integration + e2e scenario-4 |
| **Status** | Implemented |

---

## Terminal

| Field | Detail |
|-------|--------|
| **Description** | PTY sessions via WebSocket; tool-based command execution with sandboxing |
| **How it works** | `node-pty` sessions; WS URL from project API; dangerous command blocks in tools/`safe-exec` |
| **Files** | `services/terminal.service.js`, project routes, `XTermTerminal.jsx`, `tools/categories/terminal.tools.js` |
| **DB** | `TerminalSession` |
| **API** | Project terminal endpoints + tool invoke |
| **Frontend** | Projects bottom panel |
| **Testing** | `tests/integration/terminal.test.js` |
| **Status** | Implemented |

---

## File Explorer + Code Editor

| Field | Detail |
|-------|--------|
| **Description** | Tree explorer, Monaco multi-tab edit, dirty state, auto-save, split view |
| **Files** | `FileExplorer.jsx`, `MonacoWorkspace.jsx`, project file APIs |
| **Frontend** | `/projects` |
| **Status** | Implemented |

---

## Plugin System

| Field | Detail |
|-------|--------|
| **Description** | Load tools from `backend/plugins/` via Tool SDK; reload API |
| **Files** | `tools/plugins/loader.js`, `plugins/example-echo.js`, tools routes `plugins/reload` |
| **DB** | `Tool` (`source` plugin) |
| **Status** | Implemented (example plugin shipped) |

---

## MCP (Model Context Protocol)

| Field | Detail |
|-------|--------|
| **Description** | Connect MCP servers; expose as tools |
| **How it works** | Config via env `OPENCLAW_MCP_SERVERS` and/or API connect endpoints |
| **Files** | `tools/mcp/client.js`, tools routes `/mcp` |
| **Status** | Implemented |

---

## Context Engine

| Field | Detail |
|-------|--------|
| **Description** | Multi-source retrieval, 10-factor ranking, compression, token budget allocation |
| **Files** | `src/context/*`, `routes/context.routes.js`, chat ContextInspector |
| **DB** | `ContextSession`, `RetrievedContext`, `ContextScore`, `ContextSummary`, `CompressionHistory`, `RankingMetrics` |
| **API** | `/api/context/*` |
| **Status** | Implemented |

---

## Knowledge Graph / Memory Graph

| Field | Detail |
|-------|--------|
| **Description** | Edges between memories/knowledge nodes; traverse APIs; Memory page graph view |
| **Files** | memory relationships routes; knowledge graph engine |
| **DB** | `MemoryEdge`, `KnowledgeEdge` |
| **Status** | Implemented |

---

## Tool Calling Platform

| Field | Detail |
|-------|--------|
| **Description** | Registry + schema validation + permissions + parallel invoke + cache + observability |
| **Files** | `src/tools/**`, `routes/tools.routes.js` |
| **DB** | `Tool`, `ToolExecution`, `ToolPermission`, `ToolMetric`, `ToolLog`, `ToolUsage` |
| **API** | `/api/tools/*` |
| **Status** | Implemented |

---

## Skills

| Field | Detail |
|-------|--------|
| **Description** | User-defined system prompts / personas selectable in chat |
| **Files** | `routes/skill.routes.js`, `SkillsPage.jsx` |
| **DB** | `Skill` |
| **Frontend** | `/skills` |
| **Status** | Implemented |

---

## Integrations & Settings

| Field | Detail |
|-------|--------|
| **Description** | Encrypted API keys for providers; AI/appearance/notification prefs; data export |
| **Files** | settings/integrations/data routes; `SettingsPage.jsx`; `PreferencesContext.jsx` |
| **DB** | `Setting`, `Integration` |
| **Frontend** | `/settings`, `/account` |
| **Status** | Implemented |

---

## Dashboard

| Field | Detail |
|-------|--------|
| **Description** | Aggregated stats, activity, quick actions |
| **Files** | `routes/dashboard.routes.js`, `DashboardPage.jsx` |
| **Frontend** | `/dashboard` |
| **Status** | Implemented |

---

## Live Preview

| Field | Detail |
|-------|--------|
| **Description** | Preview static HTML from project files; preview tools for start/stop/health |
| **Files** | `LivePreview.jsx`, `tools/categories/preview.tools.js` |
| **Status** | Implemented (preview tools depend on run/workspace plumbing) |

---

## Browser / Web Tools

| Field | Detail |
|-------|--------|
| **Description** | Web search, fetch, crawl, extract, screenshot-named tools |
| **Files** | `tools/categories/browser.tools.js` |
| **Status** | **Partial** — search/fetch-style tools present; full browser automation fidelity varies by tool implementation (no Playwright/Puppeteer dependency in package.json) |

---

## Git Integration

| Field | Detail |
|-------|--------|
| **Description** | Status/diff/stage/commit/checkout/push/pull from UI and tools; autonomy git helper |
| **Files** | `services/git.service.js`, project git routes, `git.tools.js`, `autonomy/git/integration.js` |
| **Status** | Implemented |

---

## AI Code Edit / Diffs

| Field | Detail |
|-------|--------|
| **Description** | AI edit proposals with accept/reject diffs in workspace |
| **Files** | project AI/diff endpoints; `BottomPanel` diffs tab |
| **DB** | `ProjectDiff`, `AiExecution` |
| **Status** | Implemented |
