# 12 — Testing

**Runner:** Node.js built-in test runner (`node --test`)  
**Coverage:** `c8` (lines 40%, functions 30%, branches 40%, statements 40%)  
**Package scripts:** `backend/package.json`

---

## Unit Tests

Located under `backend/src/**/__tests__` and `backend/src/__tests__`:

| Area | Files |
|------|-------|
| Security / cookies / validation / safe-exec | `src/__tests__/security.test.js`, `auth-cookies.test.js`, `validation.test.js`, `safe-exec.test.js` |
| Runtime | `src/__tests__/runtime/*.test.js` |
| Tools | `src/__tests__/tools/*.test.js` |
| Context | `src/__tests__/context/*.test.js` |
| Memory | `src/memory/__tests__/memory-engine.test.js` |
| Knowledge | `src/knowledge/__tests__/knowledge-engine.test.js` |
| Workflows | `src/workflows/__tests__/*.test.js` |
| Observability | `src/observability/__tests__/observability.test.js` |
| Intelligence | `src/intelligence/__tests__/intelligence-engine.test.js` |
| Autonomy | `src/autonomy/__tests__/autonomy.test.js` |

Command: `npm run test:unit` (also default `npm test`).

---

## Integration Tests

`backend/tests/integration/` (concurrency 1, timeout 120s):

api, auth, autonomy, concurrency, context, coordinator, failure-recovery, knowledge, memory, observability, performance, redis (soft), security, terminal, tools, workflows, workspace

Helpers: `tests/helpers/*` (auth, api, fixtures, factories, mock-llm, temp-fs/git, redis, harness, report).

Command: `npm run test:integration` (after preflight + test DB).

---

## E2E Tests

`backend/tests/e2e/`:

1. `scenario-1-workspace-chat.test.js`
2. `scenario-2-knowledge.test.js`
3. `scenario-3-workflow.test.js`
4. `scenario-4-autonomy.test.js`
5. `scenario-5-observability.test.js`

Command: `npm run test:e2e`

---

## Coverage

- `npm run test:coverage` runs `test:all` under c8
- Reports: text, lcov, html → `backend/coverage/`
- Thresholds enforced: 40/30/40/40
- CI sets `COVERAGE_THRESHOLD: "40"`

**Note:** Frontend has `npm run lint` but no FE unit/E2E suite in package.json.

---

## CI Pipeline

`.github/workflows/ci.yml`:

1. **lint-and-unit** — Node 20, prisma generate, `test:unit`, frontend install+build; `OPENCLAW_MOCK_LLM`, rate limit disabled
2. **integration-e2e** — Postgres pgvector:16 on 5434 + Redis 7; preflight; migrate/push; integration + e2e + coverage; upload artifacts
3. **quality-gate** — depends on both jobs

---

## Testing Infrastructure

| Piece | Path |
|-------|------|
| Env setup | `tests/setup/env.js` |
| DB setup | `tests/setup/database.js` |
| Ensure test DB | `scripts/ensure-test-db.js` + `docker-compose.test.yml` |
| Preflight | `scripts/preflight-tests.js` |
| Mock LLM | `tests/helpers/mock-llm.js` + env `OPENCLAW_MOCK_LLM` |

**Total test files measured:** 38

---

## Frontend Testing

- ESLint only (`frontend` `npm run lint`)
- No Jest/Vitest/Playwright config found in frontend package
