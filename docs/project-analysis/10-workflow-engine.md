# 10 — Workflow Engine

**Code:** `backend/src/workflows/`  
**Constants:** `workflows/constants.js`  
**Runtime:** `engine/runtime.js`  
**API:** `/api/workflows/*`  
**UI:** `frontend/src/pages/WorkflowsPage.jsx`

---

## Execution Model

1. Validate DAG (`validation/validator.js`, `dag/graph.js`)
2. Create `WorkflowExecution` (status `QUEUED` → `RUNNING`)
3. Build adjacency + `VariableStore` (`variables/store.js`)
4. Identify ready nodes (predecessors complete; edge conditions pass)
5. Execute wave via worker pool (`engine/concurrency.js`, default concurrency 4)
6. Persist per-node results (`WorkflowExecutionNode`); optional checkpoint each node
7. Handle special nodes: pause, wait, approval, loop, retry
8. Terminal: `COMPLETED` / `FAILED` / `CANCELLED` / `TIMED_OUT`

**SSE events:** `workflow.queued|started|paused|resumed|completed|failed|cancelled`, `workflow.node.*`, `workflow.approval_required`, logs/metrics/checkpoints.

---

## Scheduling

| Mechanism | Implementation |
|-----------|----------------|
| Cron | `WorkflowSchedule.cron` + `scheduler/cron.js` |
| One-shot | `oneShotAt`, `delayMs` |
| Manual | `POST /:id/execute` |
| Webhook | `POST /hooks/:triggerId` (public) + `WorkflowTrigger` |
| Trigger types (constants) | manual, webhook, cron, schedule, repository_change, file_change, git_commit, pr_created, issue_opened, document_uploaded, api_call, agent_completion |

Missed recovery / maxRuns fields exist on schedule model.

---

## Retries

- Per-node `retryPolicy` / `timeoutMs` on `WorkflowNode`
- Node status `RETRYING`
- Defaults: `maxRetries: 2`, node timeout 5m, workflow timeout 30m (`DEFAULT_SETTINGS`)
- Execution-level `POST .../retry` from checkpoint

---

## Parallel Execution

- Topological waves of independent ready nodes
- Worker pool concurrency (workflow settings `concurrency`, default 4)
- Global / per-user concurrency caps in concurrency module (code enforces platform limits)

---

## Conditions

- `condition` node type
- Edge `condition` expressions via `expression/engine.js`
- Branch handles (e.g. true/false) select successor edges

---

## Loops

- `loop` node type
- For-each / iteration with max-iteration guard
- Branch handles for body vs done
- Loop state stored in workflow variables

---

## Approvals

- `approval` node → execution `AWAITING_APPROVAL`
- Emits `workflow.approval_required`
- Resume via `POST /executions/:executionId/approve`
- Timeout support in node/execution settings

Related pause/resume: `pause` / `resume` endpoints set `pauseRequested` and preserve checkpoint.

---

## Node Types (34)

From `NODE_TYPES`:

**Flow:** start, end, condition, loop, delay, timer, wait, approval, retry  

**HTTP:** webhook, http  

**Agents:** coordinator, research_agent, architect_agent, coder_agent, reviewer_agent, tester_agent, llm  

**Intelligence:** workspace_intelligence, knowledge_retrieval, context_retrieval, memory  

**Tools:** tool, terminal, filesystem, git, browser  

**Notify / integrate:** notification, email, slack, discord, github  

**Custom:** custom_script, code  

Handlers: `nodes/handlers.js`. Custom scripts use `security/sandbox.js`.

---

## Variables & Secrets

Scopes: inputs, workflow, outputs, nodes, secrets, env.  
Interpolation into node configs; GitHub node can use `GITHUB_TOKEN` env.

---

## Artifacts & Metrics

- Large outputs → `WorkflowArtifact`
- Metrics → `WorkflowMetric` + stream metric events
- History/export/validate/layout APIs for builder UX

---

## Templates

- `WorkflowTemplate` + `/templates` APIs
- Catalog helper: `templates/catalog.js`
