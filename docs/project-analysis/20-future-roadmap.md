# 20 — Future Roadmap

Recommendations derived from gaps and risks observed in the codebase — not from unimplemented PRD wishes treated as done.

---

## Missing / Incomplete Features

| Item | Evidence | Suggestion |
|------|----------|------------|
| Production containerization | No app Dockerfile | Multi-stage Docker images for API + static FE; Compose profile for full stack |
| Redis as real cache | Soft-check only; no Redis client dep | Either remove Redis from Compose/CI or integrate ioredis for context/tool cache |
| Full browser automation | No Playwright/Puppeteer; screenshot tool Partial | Add headless browser or narrow tool catalog |
| OCR pipeline | `documents.ocr` without OCR package | Integrate Tesseract/cloud OCR or mark unsupported |
| Frontend automated tests | Lint/build only | Vitest + RTL; Playwright smoke for auth/chat/projects |
| Structured logging | console + OBS_DEBUG | Pino/Winston with request IDs correlated to ObsTrace |
| Email delivery | verify/reset flows exist | Confirm SMTP provider wiring; avoid logging tokens in prod |
| Horizontal scaling of PTY/jobs | In-memory terminal/job registries | Sticky sessions or external job broker for multi-instance |

---

## Possible Improvements

- OpenAPI/Swagger generated from Zod schemas for the ~262 routes
- Stricter TypeScript migration (or JSDoc) for runtime/workflows/tools
- Split mega-pages (Chat/Projects/Workflows/Memory) into smaller feature modules
- Unify legacy `src/agents` with `runtime/agents` + autonomy registry to reduce duplication
- Background job runner abstraction (BullMQ/Redis or Postgres SKIP LOCKED) for indexing/schedules
- Per-role RBAC beyond `User.role` string default

---

## Technical Debt

- Dual memory systems (Phase 1 `Memory` vs Phase 5 `KnowledgeNode`) — document migration path / facades
- Large page components with many responsibilities (harder testing)
- README still says some workflow work “in-progress” while engine appears implemented — keep docs synced
- Coverage threshold 40% is a floor; raise for security-critical modules (auth, safe-exec, sandbox)
- Encoding/box-drawing fragility in docs tooling — prefer ASCII diagrams in generated docs

---

## Performance Bottlenecks (likely)

| Area | Why | Mitigation ideas |
|------|-----|------------------|
| Hybrid search + large embeddings | CPU/IO on Postgres | Tune HNSW params; partition by user; cache hot queries |
| Context build per message | Multi-source ranking | Cache ContextSession fragments; async prefetch |
| Repo indexing | Full walks | Incremental watcher already present — ensure always on; exclude node_modules aggressively |
| Workflow fan-out | High concurrency per user | Enforce concurrency keys; queue backpressure |
| Chat SSE + obs persistence | Write amplification | Batch span writes; sample successful spans |
| Monaco + multiple panels | FE weight | Further route-level code splitting |

---

## Security Improvements

- Formal threat model for autonomy git push / custom_script / MCP tools
- Add CSRF strategy review for cookie auth on state-changing routes
- Content scanning for uploaded docs; virus scan hook
- Secret scanning in CI; ensure ensure-env never commits `.env`
- Audit every new GET-by-id for ownership (IDOR checklist)
- Rate-limit workflow webhooks separately; rotate webhook secrets
- Sandbox custom_script with stronger isolation (VM/worker threads / containers)

---

## Scalability Improvements

- Stateless API tier + shared Postgres; externalize PTY to dedicated workers
- Read replicas for observability/search-heavy queries
- Object storage for uploads/artifacts instead of local disk
- Shard workspaces by user/project volumes
- Queue-based autonomy sessions with heartbeat lease (fields already exist: `lastHeartbeatAt`)
- CDN for frontend `dist/`

---

## Suggested Near-Term Priorities

1. App Dockerfiles + deploy docs  
2. Frontend smoke E2E + raise BE coverage on auth/tools sandbox  
3. Clarify Redis role (implement or remove)  
4. Consolidate agent registries  
5. OpenAPI + IDOR audit pass on project/workflow/autonomy routes  
