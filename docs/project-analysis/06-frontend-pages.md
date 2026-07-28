# 06 — Frontend Pages

Routing source: `frontend/src/routes/AppRoutes.jsx`  
Auth gates: `ProtectedRoute`, `PublicRoute` in `routes/ProtectedRoute.jsx`

| Route | Page file | Auth | Purpose |
|-------|-----------|------|---------|
| `/` | `LandingPage.jsx` | Public | Marketing landing |
| `/login` | `LoginPage.jsx` | PublicOnly | Login |
| `/register` | `RegisterPage.jsx` | PublicOnly | Register + password strength |
| `/signup` | Navigate → `/register` | — | Alias |
| `/forgot-password` | `ForgotPasswordPage.jsx` | PublicOnly | Reset request |
| `/reset-password/:token` | `ResetPasswordPage.jsx` | PublicOnly | Reset apply |
| `/verify-email` | `VerifyEmailPage.jsx` | Public | Email verify |
| `/dashboard` | `DashboardPage.jsx` | Protected | Home dashboard |
| `/chat` | `ChatPage.jsx` | Protected | Multi-agent chat |
| `/memory` | `MemoryPage.jsx` | Protected | Memory + knowledge UI |
| `/workflows` | `WorkflowsPage.jsx` | Protected | Workflow builder |
| `/settings` | `SettingsPage.jsx` | Protected | Settings (9 tabs) |
| `/account` | `SettingsPage.jsx` (`defaultTab=profile`) | Protected | Account center |
| `/documents` | `DocumentsPage.jsx` | Protected | Document upload |
| `/projects` | `ProjectsPage.jsx` | Protected | IDE workspace |
| `/skills` | `SkillsPage.jsx` | Protected | Skills store |
| `/observability` | `ObservabilityPage.jsx` | Protected | Traces / metrics |
| `/autonomy` | `AutonomyPage.jsx` | Protected | Autonomous engineer |
| `*` | Navigate → `/` | — | Fallback |

---

## Page Details

### LandingPage (`/`)
- **Components:** Navbar, Framer Motion sections
- **API:** None (static marketing)
- **Purpose:** Product pitch + CTA to signup

### LoginPage (`/login`)
- **Hooks/context:** `useAuth().login`
- **API:** `POST /auth/login` via AuthContext
- **Purpose:** Authenticate → `/dashboard`

### RegisterPage (`/register`)
- **Context:** `useAuth().register`
- **Purpose:** Signup with strength meter; auto-login

### ForgotPasswordPage / ResetPasswordPage / VerifyEmailPage
- **Context:** `forgotPassword`, `resetPassword`, `verifyEmail`
- **API:** `/auth/forgot-password`, `/auth/reset-password`, `/auth/verify-email`

### DashboardPage (`/dashboard`)
- **Components:** Sidebar, Avatar UI
- **API:** `/dashboard/stats`, `/dashboard/activity`, `/chat`, `/projects`, `/documents`, `/memory`
- **Purpose:** Stats, quick actions, recent items

### ChatPage (`/chat`)
- **Components:** Sidebar, MessageBubble, WelcomeScreen, ExecutionTimeline, ExecutionInspector, ContextInspector
- **API (chatApi + others):** create/list conversations, `sendMessageStream` → `/runtime/message/stream`, executions cancel/retry, skills, workflows, documents, settings/provider
- **Purpose:** SSE multi-agent chat with inspectors

### MemoryPage (`/memory`)
- **API:** `memoryApi.js` + `knowledgeApi.js` (CRUD, search, graph, documents, index/embedding status)
- **Views:** browse, search, graph, collections, status, timeline, documents
- **Purpose:** Memory + RAG v2 console

### WorkflowsPage (`/workflows`)
- **API:** `workflowApi.js` (CRUD, execute, pause/resume/approve, templates, schedules, triggers, metrics, node types)
- **Purpose:** Visual DAG editor + monitor

### SettingsPage (`/settings`, `/account`)
- **Context:** Auth + Preferences
- **API:** settings, integrations, data export/delete, sessions, AI models, profile/password
- **Tabs:** profile, security, AI, sessions, appearance, notifications, integrations, data, danger

### SkillsPage (`/skills`)
- **API:** `skillApi.js`
- **Purpose:** Manage custom skills

### DocumentsPage (`/documents`)
- **API:** `documentApi.js` upload/list/delete
- **Purpose:** Ingest docs for vector store

### ProjectsPage (`/projects`)
- **Components:** WorkspaceExplorer, FileExplorer, MonacoWorkspace, BottomPanel, AiExecutionPanel, LivePreview, IntelligencePanel (lazy)
- **API:** `projectApi.js` (~47 calls: files, git, terminal WS, runs, diffs, layout, AI edit)
- **Purpose:** Browser IDE

### ObservabilityPage (`/observability`)
- **Components:** ObservabilityPanels.*
- **API:** `observabilityApi.js`
- **Tabs:** overview, timeline, trace, spans, prompts, context, knowledge, repository, workflow, tools, metrics, cost, errors, replay, alerts

### AutonomyPage (`/autonomy`)
- **Components:** AutonomyPanels.*
- **API:** `autonomyApi.js`
- **Tabs:** mission, planner, graph, agents, tasks, artifacts, decisions, approvals, builds, reviews, timeline
- **Purpose:** Mission control; polls progress (~4s)

---

## Shared Client Infrastructure

| Piece | Path | Role |
|-------|------|------|
| Axios + refresh | `services/api.js` | `VITE_API_URL` or `http://localhost:5000/api`; 401 refresh queue |
| Auth state | `context/AuthContext.jsx` | User, toasts, auth methods |
| Preferences | `context/PreferencesContext.jsx` | AI/appearance/notifications; CSS vars |
| Env | `import.meta.env.VITE_API_URL` | Only FE env var used in committed code |
