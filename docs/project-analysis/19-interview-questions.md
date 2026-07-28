# 19 — Interview Questions (100) — ClawOS / OpenClaw

Answers are grounded in this codebase. Prefer citing paths when interviewing.

---

## Architecture & Product (1–15)

**1. What is ClawOS?**  
An open-source AI agent operating system: Express backend + React SPA to coordinate agents, memory/RAG, workflows, tools, workspace IDE, autonomy, and observability.

**2. Why split frontend and backend?**  
Decoupled deploy/runtime: Vite SPA for UX; Node for long-running agents, PTY, indexing, and Postgres. Matches README architecture.

**3. Where is the API composed?**  
`backend/src/app.js` mounts `/api/*` routers and hardened middleware.

**4. How many Prisma models and why so many?**  
106 models reflecting phased domains (memory, workflows, tools, context, knowledge, intelligence, obs, autonomy) rather than a thin chat schema.

**5. How is vector search done without Pinecone?**  
PostgreSQL **pgvector** extension, `vector(1536)`, HNSW/IVFFlat indexes via migrations + `init-pgvector.sql`.

**6. What is the default LLM stack?**  
OpenRouter default (`meta-llama/llama-3.3-70b-instruct`), plus Groq and local Ollama; configured in `ai.config.js` and user settings.

**7. How does the frontend talk to the API?**  
Axios (`services/api.js`) with credentials; `VITE_API_URL` or `http://localhost:5000/api`; SSE via fetch for runtime streams; WS for terminals.

**8. Is Redis required?**  
No. Compose/CI include Redis; tests soft-check; no Redis client dependency for core path.

**9. Is there a production Dockerfile?**  
Not in-repo. Compose only runs Postgres/Redis (and test Postgres).

**10. What does the coordinator do?**  
Plans tasks, runs specialist agents with tools, streams events, persists `AgentExecution` graph (`runtime/coordinator.js`).

**11. How do workflows differ from the coordinator?**  
Workflows are user-defined DAGs with many node types/schedules/approvals; coordinator is chat-driven multi-agent runtime.

**12. What is autonomy vs chat runtime?**  
Autonomy runs long-lived goals with plans, improvement loops, approvals, builds/tests (`src/autonomy`); chat runtime handles conversational orchestration.

**13. Where is state managed on the frontend?**  
React Context (`AuthContext`, `PreferencesContext`) + local component state; localStorage for UI prefs (sidebar).

**14. Name major cross-cutting concerns.**  
Auth JWT/cookies, rate limits, Zod validation, observability bridges, tool permissions, workspace sandboxing.

**15. What document describes product vision?**  
`docs/PRD.md` (living PRD); runtime truth is the code.

---

## Auth & Security (16–30)

**16. How does authentication work?**  
bcrypt passwords; JWT access + refresh; refresh stored; cookies; `protect` middleware.

**17. Why fail-fast env validation?**  
`config/env.js` refuses missing/weak/duplicate secrets so insecure defaults never boot.

**18. Cookie flags in prod?**  
Secure cookies; SameSite strict in production (`getEnv`).

**19. How are API keys stored?**  
`Integration` model with encryption using `ENCRYPTION_KEY`.

**20. Rate limiting strategy?**  
Global + specialized limiters keyed by `userId:ip`; disabled in tests.

**21. How are uploads protected?**  
Multer filters; `/uploads` behind `protect`; nosniff + no-store cache.

**22. What prevents path traversal in tools?**  
`workspace-path.js` resolves paths inside workspace root.

**23. Command injection mitigations?**  
`safe-exec` + terminal denylist for dangerous patterns; limited env passthrough.

**24. IDOR mitigation pattern?**  
Load resources scoped to `req.user.id` / owner fields.

**25. CSP approach?**  
Helmet CSP in `app.js` with tight defaults; connectSrc includes CORS origins and ws/wss.

**26. Session management features?**  
List/revoke sessions; logout-everywhere; session metadata (UA, IP, device).

**27. Password reset flow?**  
forgot-password → token → reset-password; dedicated rate limiter.

**28. Webhook auth consideration?**  
Workflow hooks `POST /hooks/:triggerId` are public; secured via trigger secrets in model (`webhookSecret`).

**29. How is CORS locked in production?**  
Prod forbids localhost and `*` in `CORS_ORIGINS`.

**30. Where are security unit tests?**  
`src/__tests__/security.test.js`, `safe-exec.test.js`, `auth-cookies.test.js`, integration `security.test.js`.

---

## Database & Prisma (31–40)

**31. ORM choice?**  
Prisma 6 with PostgreSQL.

**32. How are embeddings stored?**  
JSON fields + migrated `vector(1536)` columns for ANN search.

**33. Memory model highlights?**  
Importance/decay/score/pin/scope + embedding metadata + soft delete.

**34. WorkflowExecution purpose?**  
Runtime instance with checkpoint, variables, approval/pause flags, metrics.

**35. ObsTrace vs ObsSpan?**  
Trace is root; spans nest by parentSpanId.

**36. Autonomy key tables?**  
ProjectGoal, ExecutionPlan, ExecutionTask, AutonomousSession, ImprovementCycle, Build/Test/ReviewResult, AutonomyApproval.

**37. How are tool invocations audited?**  
ToolExecution + ToolLog/Usage/Metric models.

**38. Document indexing tables?**  
Document, DocumentChunk, IndexJob.

**39. Intelligence graph tables?**  
Symbol, Reference, Dependency, CallGraph, ImportGraph, ComponentGraph, ApiGraph.

**40. Migration strategy in CI?**  
`prisma generate`, `migrate deploy`, `db push` against test Postgres service.

---

## Frontend (41–50)

**41. React version?**  
19.2.x.

**42. Router setup?**  
`AppRoutes.jsx` with Protected/Public routes.

**43. Chat streaming implementation?**  
`sendMessageStream` using fetch SSE to `/runtime/message/stream`.

**44. IDE stack?**  
Monaco + resizable panels + xterm + project APIs.

**45. Theme system?**  
PreferencesContext applies CSS variables and theme classes (light/dark/system).

**46. Why lazy-load workspace panels?**  
Heavy Monaco/xterm; code-split for initial load.

**47. Memory page roles?**  
Browse/search/graph/collections/docs/status for memory + knowledge APIs.

**48. Observability UI tabs?**  
Overview through alerts/replay — mirrors Obs* models and APIs.

**49. Frontend linting?**  
ESLint flat config with react-hooks + react-refresh; no Prettier.

**50. Auth refresh UX?**  
Axios interceptor queues requests on 401, refreshes, retries; dispatches `auth-expired` on failure.

---

## AI Runtime & Context (51–65)

**51. Runtime agent types?**  
Research, architect, coder, tester, reviewer (+ base).

**52. Autonomy specialists count?**  
13 registered types in `autonomy/agents/registry.js`.

**53. How are agent tools constrained?**  
Allow-lists TOOLS_READ / TOOLS_CODE / TOOLS_FULL per agent.

**54. Context ranking factors?**  
Similarity, recency, importance, frequency, confidence, agent/project relevance, pinned, collection weight, execution success.

**55. Compression purpose?**  
Fit multi-source context into model token budget (`compression.js`, `budget.js`).

**56. Hybrid search meaning here?**  
Combine semantic vector similarity with BM25-style keyword retrieval (`knowledge/`).

**57. Default embedding model?**  
`openai/text-embedding-3-small` via OpenRouter (configurable).

**58. How is LLM mocked in CI?**  
`OPENCLAW_MOCK_LLM` env + mock helper.

**59. Citation support?**  
Message.citations JSON; Citation model in knowledge; document citation engine in memory services.

**60. Context inspectability?**  
ContextSession + RetrievedContext + UI ContextInspector.

**61. Token/cost tracking?**  
AgentExecution fields + ObsPromptTrace + runtime cost module.

**62. Streaming events examples?**  
execution_started, plan_created, agent_*, tool_*, metrics, context_built, execution_completed/failed/cancelled.

**63. Retry semantics?**  
Runtime retry endpoint; workflow node retry policies; tool executor retries/self-correct.

**64. Legacy agents folder role?**  
Older/specialized agent modules (router, writer, websearch, etc.) coexist with runtime/autonomy.

**65. Provider switching?**  
Settings/AI APIs + Preferences; integrations store keys.

---

## Tools, Terminal, Git (66–75)

**66. How is a tool defined?**  
`defineTool` SDK with schema + executor; registered in registry.

**67. MCP support?**  
`tools/mcp/client.js` + `/api/tools/mcp` + `OPENCLAW_MCP_SERVERS`.

**68. Plugin loading?**  
Auto-discover `backend/plugins/`; example `plugin.echo`; reload API.

**69. Terminal transport?**  
node-pty on server; `ws` WebSocket to xterm client.

**70. Git capabilities?**  
status/diff/branch/commit/checkout/merge/push/pull/clone tools + project git routes.

**71. Dangerous tools?**  
Marked `dangerous` (e.g. filesystem.delete); permission checks.

**72. Parallel tool calls?**  
`POST /api/tools/parallel` + executor support.

**73. Browser tools caveat?**  
No Playwright/Puppeteer dependency — treat screenshot/full browser automation as Partial.

**74. Preview tools?**  
start/stop/refresh/health/logs for preview lifecycle.

**75. Workspace intelligence tool?**  
`workspace.intelligence` bridges to intelligence engine.

---

## Workflows (76–85)

**76. How many node types?**  
34 in `NODE_TYPES`.

**77. Parallelism model?**  
Topological waves + worker pool concurrency (default 4).

**78. Approval flow?**  
approval node → AWAITING_APPROVAL → approve API → resume.

**79. Scheduling?**  
WorkflowSchedule cron/one-shot; scheduler modules.

**80. Checkpointing?**  
`checkpointEveryNode` default true; WorkflowCheckpoint model; retry from checkpoint.

**81. Expression engine role?**  
Evaluate edge/node conditions and variable interpolation.

**82. Custom script safety?**  
`workflows/security/sandbox.js`.

**83. Webhook entrypoint?**  
`POST /api/workflows/hooks/:triggerId`.

**84. Template support?**  
WorkflowTemplate + template APIs/catalog.

**85. Frontend builder features?**  
Canvas, edges, inspector, monitor, undo/redo, auto-layout, triggers/metrics tabs (WorkflowsPage).

---

## Observability, Autonomy, Intelligence (86–95)

**86. How do subsystems emit traces?**  
Bridge modules under `observability/bridge/*`.

**87. Replay feature?**  
ObsReplay create/play APIs + UI ReplayViewer.

**88. Alert lifecycle?**  
ObsAlert create → acknowledge → resolve endpoints.

**89. Autonomy improvement loop?**  
build → test → review → fix in `loops/improvement.js`.

**90. Human-in-the-loop in autonomy?**  
`approval/gate.js` + AutonomyApproval + UI ApprovalQueue.

**91. Intelligence navigation APIs?**  
definition, references, peek, call-hierarchy, type-hierarchy, breadcrumbs.

**92. Impact analysis?**  
`intelligence/analysis/impact.js` + `/impact` route.

**93. Architecture snapshots?**  
ArchitectureSnapshot model + architecture analysis module.

**94. Observability redaction?**  
`observability/redact.js` for sensitive data.

**95. Autonomy agents collaboration?**  
Shared memory via `agents/collaboration.js` injected into prompts.

---

## Testing & DevOps (96–100)

**96. Test pyramid in this repo?**  
Unit (src), integration (HTTP/subsystems), e2e scenarios 1–5; frontend lint/build only.

**97. Coverage gate?**  
c8 checks ~40% lines/branches/statements, 30% functions.

**98. CI services?**  
Postgres pgvector:16 and Redis 7 for integration-e2e job.

**99. How is test DB started locally?**  
`npm run test:db:up` → `ensure-test-db.js` + `docker-compose.test.yml` on port 5434.

**100. What would you verify before merging a PR?**  
Unit+integration/e2e green, frontend build, ownership/auth on new routes, workspace path safety for tools, and observability/bridge non-fatal failures (`OBS_DEBUG`).
