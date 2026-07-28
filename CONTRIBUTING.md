# Contributing to OpenClaw

Thanks for helping improve **OpenClaw** (`ClawOs`). By contributing you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).

## Setup

Needs **Node.js 20+**, npm, and Docker.

```bash
git clone https://github.com/PallavSarkar2005/ClawOs.git
cd ClawOs
```

```powershell
# Windows
Copy-Item .env.development.example .env
```

```bash
# Linux / macOS
cp .env.development.example .env
```

```bash
docker compose up -d

cd backend
cp .env.example .env
npm install
npm run ensure-env
npx prisma generate
npm run db:migrate
npm run dev
```

```bash
cd frontend
cp .env.example .env
npm install
npm run dev
```

- SPA: `http://localhost:5173`
- API: `http://localhost:5000`

Env details: [`docs/deployment/environment.md`](docs/deployment/environment.md).

## Branch naming

| Prefix | Example |
|--------|---------|
| `feature/` | `feature/workflow-schedule-docs` |
| `fix/` | `fix/project-file-idor` |
| `docs/` | `docs/readme-compose` |
| `test/` | `test/knowledge-unit` |
| `chore/` | `chore/ci-cache` |

## Commit conventions

Prefer [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add workflow webhook secret rotation docs
fix: block unowned project file reads
docs: correct prod Compose port
test: cover context ranking empty sources
```

Do not commit `.env` or secrets.

## Code style

- Match the file you edit — CommonJS in `backend/`, ESM JSX in `frontend/`.
- Keep PRs scoped; no drive-by refactors.
- Prefer existing Zod validators and `protect` middleware patterns.
- UI: follow current Tailwind / page structure; do not invent a new design system.

```bash
cd frontend && npm run lint
```

## Running tests

From `backend/` (scripts in `backend/package.json`):

| Command | Use |
|---------|-----|
| `npm run test:unit` | Unit suite (also `npm test`) |
| `npm run test:integration` | Integration (DB/services) |
| `npm run test:e2e` | E2E scenarios |
| `npm run test:all` | Preflight + unit + integration + e2e |

CI: [`.github/workflows/ci.yml`](.github/workflows/ci.yml).

## Pull request workflow

1. Open or link an issue for non-trivial work.
2. Branch from `main`.
3. Fill [`.github/pull_request_template.md`](.github/pull_request_template.md).
4. Ensure unit tests (and relevant suites) pass.
5. Update docs only when commands, env, or behavior change.

Issue templates: [bug](.github/ISSUE_TEMPLATE/bug_report.md) · [feature](.github/ISSUE_TEMPLATE/feature_request.md).

Security vulnerabilities → [SECURITY.md](SECURITY.md) (not public issues).
