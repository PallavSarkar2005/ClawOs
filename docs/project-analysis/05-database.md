# 05 — Database (Prisma)

**Source of truth:** `backend/prisma/schema.prisma` (~2400 lines)  
**Provider:** PostgreSQL  
**ORM:** Prisma 6  
**Extension:** pgvector (`CREATE EXTENSION vector` via `init-pgvector.sql` + migrations)  
**Models:** **106**

Below: purpose-oriented inventory. Field-level detail for core models; remaining models summarized with key fields and relations. Always prefer the schema file for exact types.

---

## Auth & Identity

### User
- **Purpose:** Account identity
- **Key fields:** `id` UUID, `name`, `email` unique, `username` unique, `passwordHash`, `githubId`, `avatar`, verification/reset tokens, `role`, `isActive`, timestamps, `lastLogin`
- **Relations:** Owns conversations, memories, skills, workflows, projects, documents, settings, sessions, integrations, autonomy/obs entities
- **Used by:** Auth, all tenant-scoped APIs

### RefreshToken
- **Fields:** `token` unique, `userId`, `expiresAt`, `revoked`
- **Used by:** Token refresh / logout

### Session
- **Fields:** `userId`, `userAgent`, `ipAddress`, `browser`, `os`, `device`, `location`, `lastActive`
- **Used by:** Session list/revoke

---

## Chat

### Conversation
- **Fields:** `title`, `userId`, optional `documentId`
- **Relations:** Messages, Memories, AgentExecutions

### Message
- **Fields:** `role`, `content`, `citations` JSON, `conversationId`

---

## Memory (Phase 1)

### Memory
- **Purpose:** Long-term memory with embeddings + scoring
- **Key fields:** `content`, `contentHash`, `source`, `tags`, `metadata`, `importance`, `confidence`, `frequency`, `decay`, `score`, `pinned`, `scope`, `projectId`, `conversationId`, `agentType`, `workflowId`, `documentId`, `workspaceId`, `embedding` JSON, `embeddingModel`, `embeddingDim`, `version`, `deletedAt`, `lastAccessed`
- **Indexes:** Multiple on owner/scope/pinned/project/contentHash (see schema)
- **Vector:** Migration adds `embeddingVector vector(1536)` + HNSW
- **Relations:** User, Conversation, Document, Collection items, versions, edges, access logs

### MemoryVersion / MemoryEdge / MemoryCollection / MemoryCollectionItem / MemoryAccessLog
- Versioning, graph edges (`fromId`,`toId`,`type`,`weight`), collections, audit access

---

## Skills & Settings

### Skill
- User-defined prompts/personas (`name`, `description`, `prompt`, category, usage)

### Setting
- Per-user preferences JSON (AI, appearance, notifications)

### Integration
- Encrypted provider API keys (`provider`, ciphertext fields)

---

## Documents & Indexing

### Document
- File metadata, `status`, `indexProgress`, `tokenCount`, `chunkCount`, soft delete

### DocumentChunk
- Chunk text, indexes, embedding JSON + vector column via migration

### IndexJob
- Background job: `type`, `status`, `progress`, `retries`, `payload`, `result`

---

## Workflows

| Model | Purpose |
|-------|---------|
| Workflow | Definition DAG JSON, status, variables, share, version |
| WorkflowVersion | Published snapshots |
| WorkflowNode / WorkflowEdge | Normalized node/edge rows |
| WorkflowExecution | Runtime instance: status, checkpoint, metrics, approval flags |
| WorkflowExecutionNode | Per-node run state |
| WorkflowArtifact / WorkflowCheckpoint | Outputs + checkpoints |
| WorkflowTrigger / WorkflowSchedule | Webhooks / cron |
| WorkflowTemplate / WorkflowMetric | Templates + metrics |

**Execution statuses (code):** QUEUED, RUNNING, PAUSED, WAITING, AWAITING_APPROVAL, COMPLETED, FAILED, CANCELLED, TIMED_OUT

---

## Projects / Workspace

| Model | Purpose |
|-------|---------|
| Project | Workspace project |
| ProjectFile | File metadata / content linkage |
| EditorTab | Open tabs |
| ProjectLog | Logs |
| ProjectDiff | AI/edit diffs |
| TerminalSession | PTY sessions |
| CodeRun | Run processes |
| AiExecution | Project-scoped AI edits |

---

## Multi-Agent Runtime

| Model | Purpose |
|-------|---------|
| AgentExecution | Coordinator run: intent, plan, tokens, cost |
| AgentStep | Per-agent task |
| AgentToolCall | Tool calls |
| AgentLog / AgentMetric / AgentStateTransition | Logs, metrics, FSM |

---

## Tool Platform

| Model | Purpose |
|-------|---------|
| Tool | Registry entry (builtin/plugin/mcp) |
| ToolExecution | Invocation record |
| ToolPermission | Grants |
| ToolMetric / ToolLog / ToolUsage | Telemetry |

---

## Context Engine

| Model | Purpose |
|-------|---------|
| ContextSession | Build session + budget |
| RetrievedContext | Candidates |
| ContextScore | Multi-factor scores |
| ContextSummary / CompressionHistory / RankingMetrics | Compression + ranking analytics |

---

## Knowledge Engine

| Model | Purpose |
|-------|---------|
| KnowledgeNode | Hierarchical knowledge units |
| KnowledgeEdge | Graph edges |
| Embedding / EmbeddingVersion | Reusable vectors |
| Retrieval / SearchHistory / Citation | Search provenance |
| KnowledgeCollection / GraphMetrics / KnowledgeJob | Org + jobs |

---

## Workspace Intelligence

| Model | Purpose |
|-------|---------|
| Repository | Indexed repo root |
| RepositoryFile | Files |
| Symbol / Reference / Dependency | Code graph |
| ArchitectureSnapshot / CodeMetric | Analysis |
| ComponentGraph / ApiGraph / CallGraph / ImportGraph | Graph stores |
| WorkspaceMemory / RepoIndexJob | Memory + jobs |

---

## Observability

| Model | Purpose |
|-------|---------|
| ObsTrace / ObsSpan | Trace tree |
| ObsPromptTrace / ObsToolTrace / ObsAgentTrace / ObsWorkflowTrace | Domain traces |
| ObsKnowledgeTrace / ObsContextTrace / ObsRepositoryTrace | Subsystem traces |
| ObsMetric / ObsAlert / ObsReplay | Metrics, alerts, replay |
| ObsExecutionSnapshot / ObsAuditLog | Snapshots + audit |

---

## Autonomy

| Model | Purpose |
|-------|---------|
| ProjectGoal | High-level goal |
| ExecutionPlan / ExecutionTask / TaskDependency | Plan graph |
| AgentAssignment | Agent↔task |
| Decision / AutonomyArtifact | Decisions + artifacts |
| BuildResult / TestResult / ReviewResult | Quality gates |
| AutonomousSession / ImprovementCycle | Long-running loop |
| AutonomyApproval / AutonomyLearning | Approvals + learning store |

---

## Indexes & Vector Notes

- Prisma `@@index` / `@@unique` declared throughout schema (Memory owner scopes, WorkflowExecution status, ObsTrace.traceId unique, etc.).
- Raw SQL migrations add **pgvector** columns and **HNSW / IVFFlat** indexes for cosine/dot similarity on Memory, DocumentChunk, and knowledge embeddings.
- Embedding dimension default in app code: **1536**.

---

## Used-by Map (high level)

| Domain | Primary consumers |
|--------|-------------------|
| Auth models | `auth.service`, auth middleware |
| Memory/Knowledge | memory/knowledge services, chat context, tools |
| Workflow | `workflows/engine`, workflow controllers |
| Runtime agents | `runtime/coordinator`, persistence |
| Tools | tool executor observability sync |
| Intelligence | `intelligence/engine`, indexer |
| Observability | `observability/persist`, bridges |
| Autonomy | `autonomy/engine`, session persist |
