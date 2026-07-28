# 08 — AI Architecture

ClawOS implements a layered AI operating system: **coordinator runtime**, **specialist agents**, **memory/knowledge/context**, **tools**, **workflows**, **workspace intelligence**, **observability**, and **autonomy**.

---

## High-Level Flow

```
User message / goal / workflow trigger
        |
        v
+-------------------+
| Auth + rate limit |
+---------+---------+
          v
+-------------------+     +------------------+
| Context Engine    |<----| Memory / RAG     |
| (rank/compress)   |<----| Knowledge        |
+---------+---------+<----| Intelligence     |
          v               +------------------+
+-------------------+
| Planner           |  -> task DAG / plan JSON
+---------+---------+
          v
+-------------------+
| Coordinator /     |  -> AgentSteps (topo / waves)
| Autonomy Engine   |
+---------+---------+
          v
+-------------------+
| Tool Platform     |  -> filesystem, terminal, git, ...
+---------+---------+
          v
+-------------------+
| Observability     |  -> traces, costs, alerts
+-------------------+
```

---

## Coordinator (Runtime)

**Path:** `backend/src/runtime/coordinator.js` (+ `planner.js`, `state-machine.js`, `persistence.js`, `stream.js`)

- Accepts chat messages via `/api/runtime/message` and SSE `/message/stream`
- Builds plan (intent → tasks with dependencies)
- Executes agents in dependency order / parallel waves
- Tracks tokens, cost, cancel/retry
- Persists `AgentExecution` / `AgentStep` / tool calls

**Runtime agents** (`runtime/agents/`): `base`, `architect`, `coder`, `tester`, `reviewer`, `research`

**LLM client:** `runtime/llm.client.js` — OpenRouter / Groq / Ollama (+ mock via `OPENCLAW_MOCK_LLM`)

---

## Planner

| Planner | Path | Role |
|---------|------|------|
| Runtime planner | `runtime/planner.js` | Chat orchestration plan |
| Autonomy master | `autonomy/planner/master.js` | Goal → ExecutionPlan |
| Autonomy decompose | `autonomy/planner/decompose.js` | Task breakdown |

---

## Agents

### Legacy / utility (`src/agents/`)
coordinator, router, chain, research, writer, tools, tool-router, memory-search, memory, websearch

### Autonomy specialists (`autonomy/agents/registry.js`) — 13 types
planner, researcher, architect, backend_engineer, frontend_engineer, database_engineer, devops_engineer, security_engineer, qa_engineer, reviewer, documentation_writer, release_manager, project_manager

Aliases: `research`→researcher, `coder`→backend_engineer, `tester`→qa_engineer

Each agent gets tool allow-lists (`TOOLS_CODE`, `TOOLS_READ`, `TOOLS_FULL`) and max tool rounds.

---

## Memory

**Path:** `backend/src/memory/`

- CRUD + scoring (importance, frequency, decay)
- Embeddings via `embedding.service.js` (default OpenRouter `text-embedding-3-small`)
- Document parse/chunk/index workers
- Collections + edges + access logs
- API: `/api/memory`

---

## Context Engine

**Path:** `backend/src/context/`

- Multi-source retrieval (memory, knowledge, repository, conversation, documents)
- **Ranking:** multi-factor scores (`ranking.js`) — similarity, recency, importance, frequency, confidence, agent/project relevance, pinned, collection weight, execution success
- **Compression:** `compression.js`
- **Budget:** token allocation `budget.js`
- Cache + session persistence
- API: `/api/context`; surfaced in Chat ContextInspector

---

## Knowledge Engine & Retrieval

**Path:** `backend/src/knowledge/`

- Hybrid search (semantic + BM25-style keyword)
- Vector store on Postgres/pgvector
- Graph engine, chunking, embedding sync/backfill
- Citations + retrieval inspector + evaluation metrics
- API: `/api/knowledge`

---

## Ranking & Compression

| Concern | Implementation |
|---------|----------------|
| Ranking | `context/ranking.js` + `ContextScore` model |
| Compression | `context/compression.js` + `CompressionHistory` |
| Dropped items | Tracked on context sessions for inspectability |

---

## Workspace Intelligence

**Path:** `backend/src/intelligence/`

- Indexer + language parsers
- Symbol/reference/dependency graphs
- Architecture / quality / impact / dead-code analysis
- Navigation (definition, references, hierarchies)
- NL ask-codebase
- API under `/api/projects/:projectId/intelligence`
- UI: `IntelligencePanel`

---

## Workflow Engine

See [10-workflow-engine.md](./10-workflow-engine.md). Agents and tools appear as node types (`coordinator`, `*_agent`, `llm`, `tool`, etc.).

---

## Observability

**Path:** `backend/src/observability/`

- Tracer + span tree
- Prompt/tool/agent/workflow/knowledge/context/repo traces
- Bridges from coordinator, workflow, tools, LLM, knowledge, context, intelligence, autonomy
- Alerts, metrics aggregation, replay, redaction, retention
- API `/api/observability` + ObservabilityPage

---

## Tool Platform

See [09-tools.md](./09-tools.md). Agents call tools through registry/executor with permissions, timeouts, cache, self-correct.

---

## Autonomous System

**Path:** `backend/src/autonomy/`

**Lifecycle:**
1. Create `ProjectGoal`
2. Plan / decompose → `ExecutionPlan` + tasks
3. Start `AutonomousSession`
4. Runner assigns specialists; shared memory / artifacts
5. Improvement loop: build → test → review → fix (`loops/improvement.js`)
6. Quality gates + optional `AutonomyApproval`
7. Git integration for commits (approval for risky ops)
8. Stream progress; cancel/resume supported

UI: `/autonomy` mission control.

---

## Execution Lifecycle (Chat Runtime)

1. Client opens SSE to `/api/runtime/message/stream`
2. Auth + validation
3. Context pack built (memory/knowledge/repo as configured)
4. Planner produces plan
5. Events: `execution_started`, `plan_created`, `agent_*`, `tool_*`, `metrics`, `context_built`, …
6. Final response event + DB persistence
7. Optional cancel/retry endpoints

---

## Provider Configuration

- Defaults: `config/ai.config.js`
- Per-user: Settings + encrypted Integrations
- Frontend PreferencesContext defaults: OpenRouter + `meta-llama/llama-3.3-70b-instruct`
