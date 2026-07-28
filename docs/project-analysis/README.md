# ClawOS / OpenClaw — Project Analysis Documentation

**Generated from the actual codebase** (no assumed features).  
**Analysis date:** 2026-07-25  
**Repository:** ClawOs (branded as ClawOS / OpenClaw in code and docs)

This folder contains onboarding-grade technical documentation produced by inspecting `backend/`, `frontend/`, `prisma/`, Docker Compose, GitHub Actions, and tests.

## Document Index

| # | Document | Description |
|---|----------|-------------|
| 01 | [Tech Stack](./01-tech-stack.md) | Every technology and where it is used |
| 02 | [Folder Structure](./02-folder-structure.md) | Major folders and responsibilities |
| 03 | [Features](./03-features.md) | Feature inventory with status, files, APIs |
| 04 | [APIs](./04-apis.md) | HTTP API catalog by route module |
| 05 | [Database](./05-database.md) | Prisma models, relations, indexes |
| 06 | [Frontend Pages](./06-frontend-pages.md) | Routes, pages, hooks, API calls |
| 07 | [Components](./07-components.md) | Reusable UI / workspace components |
| 08 | [AI Architecture](./08-ai-architecture.md) | Agents, memory, context, knowledge, autonomy |
| 09 | [Tools](./09-tools.md) | Tool platform catalog and permissions |
| 10 | [Workflow Engine](./10-workflow-engine.md) | Execution model, scheduling, approvals |
| 11 | [Security](./11-security.md) | Auth, rate limits, sandbox, uploads |
| 12 | [Testing](./12-testing.md) | Unit, integration, E2E, coverage, CI |
| 13 | [DevOps](./13-devops.md) | Docker, Postgres, Redis, Actions |
| 14 | [Architecture](./14-architecture.md) | High-level and subsystem architecture |
| 15 | [Dependencies](./15-dependencies.md) | npm dependency inventory |
| 16 | [Environment Variables](./16-environment-variables.md) | Env var catalog |
| 17 | [Project Statistics](./17-project-statistics.md) | Counts and LOC |
| 18 | [Resume Highlights](./18-resume-highlights.md) | Resume-ready bullets |
| 19 | [Interview Questions](./19-interview-questions.md) | 100 Q&A grounded in this project |
| 20 | [Future Roadmap](./20-future-roadmap.md) | Gaps, debt, improvements |

## Quick Facts

| Metric | Value (source-measured) |
|--------|-------------------------|
| Source folders (excl. node_modules/dist/etc.) | ~133 |
| Source files | ~414 |
| Lines of code (js/jsx/css/prisma/etc.) | ~61,862 |
| Prisma models | 106 |
| Route modules | 19 |
| Registered HTTP route handlers | ~262 |
| Frontend pages | 17 |
| Backend test files | 38 |
| Built-in tool IDs | ~60 across 8 categories |
| Workflow node types | 34 |
| Autonomy agent types | 13 (+ aliases) |

## How to Use

1. New engineers: start with **01**, **02**, **14**, then **03**.
2. API / BE work: **04**, **05**, **11**.
3. FE work: **06**, **07**.
4. AI / agents: **08**, **09**, **10**.
5. Ops / CI: **12**, **13**, **16**.
