# 07 — Components

Reusable UI under `frontend/src/components/`. Props summarized from source usage patterns.

---

## Shell / Global

### Sidebar.jsx
- **Purpose:** App navigation, recent chats/projects, collapse/resize, pins
- **Inputs/props:** `conversations`, `currentConversation`, `onSelectConversation`, `onNewChat`, `onDelete` (optional)
- **Outputs:** Navigation side effects; localStorage for width/collapse/pins
- **API:** Periodic `/dashboard/stats`, `/chat`, `/projects`
- **Usage:** Most protected pages

### Navbar.jsx
- **Purpose:** Landing nav
- **Usage:** LandingPage only

### ToastContainer.jsx
- **Purpose:** Toast stack (success/error/warning/info)
- **Inputs:** Via AuthContext `toasts` / `removeToast`
- **Usage:** App shell

### DashboardLayout.jsx (`layouts/` / components)
- **Purpose:** Sidebar + Outlet pattern with ambient orbs
- **Usage:** Present; primary routes currently mount Sidebar inside pages

---

## UI Kit — `components/ui/index.jsx`

| Component | Props (key) | Purpose |
|-----------|-------------|---------|
| Button | `variant`, `size`, `loading`, children | Actions |
| Card | glass/elevated variants | Containers |
| Badge | color variant | Labels |
| Skeleton / SkeletonText | — | Loading |
| Avatar | size, image/initials | User |
| StatusDot | status | Online/idle/error |
| Tooltip | position | Hints |
| Divider | optional label | Separation |
| Modal | size, open, onClose | Dialogs |
| EmptyState | icon, title, action | Empty views |
| Input | icon | Forms |
| Tabs | items, active | Tab bars |
| Chip | removable | Tags |
| Loader | size | Spinner |
| ThinkingDots | — | AI typing |
| PageWrapper | — | Page enter motion |
| Section | title, description, action | Page sections |

---

## Chat — `components/chat/`

### ExecutionTimeline.jsx
- **Props:** `executionId`, `status`, `plan`, `agents`, `tools`, `logs`, `tokens`, `cost`, `onCancel`, `onRetry`, `onInspect`
- **Usage:** ChatPage during runtime

### ExecutionInspector.jsx
- **Props:** `data`, `onClose`, `onReplay`
- **Usage:** Deep execution modal; can invoke tools replay

### ContextInspector.jsx
- **Props:** `data`, `liveContext`, `onClose`
- **Usage:** Token allocation / citations / dropped context

---

## Workspace — `components/workspace/`

### WorkspaceExplorer.jsx
- **Props:** projects list, selection, search, create/rename/delete/favorite/reorder callbacks
- **Usage:** ProjectsPage

### FileExplorer.jsx
- **Props:** `files`, selection, dirtyMap, create/rename/delete/upload/move handlers
- **Usage:** ProjectsPage file tree

### MonacoWorkspace.jsx (lazy)
- **Props:** tabs, dirtyMap, save/change, AI actions, split view, problems, run/stop, preview
- **Outputs:** Editor edits / save / AI action triggers
- **Usage:** ProjectsPage

### BottomPanel.jsx (lazy)
- **Props:** terminal/logs/diff/problems/ai tabs + projectId/runInfo
- **Usage:** ProjectsPage

### AiExecutionPanel.jsx (lazy)
- **Props:** current/list executions, cancel/select
- **Usage:** ProjectsPage right rail

### LivePreview.jsx (lazy)
- **Props:** `files`, `open`, `onClose`
- **Usage:** Static HTML preview

### XTermTerminal.jsx
- **Purpose:** xterm.js + fit/web-links; WebSocket to backend PTY
- **Usage:** BottomPanel terminal tab

### workspaceUtils.js
- Helpers for tree/path operations

---

## Intelligence — `components/intelligence/`

### IntelligencePanel.jsx
- **Props:** `projectId`, `onOpenFile`
- **Purpose:** Repo intelligence UI (search, status, navigation helpers)
- **Styles:** `intelligence.css`

---

## Observability — `components/observability/ObservabilityPanels.jsx`

Exported panels: MetricCard, StatusPill, LatencyBar, SpanTree, TimelineList, PromptViewer, ContextInspector, KnowledgeInspector, RepositoryInspector, ToolTimeline, WorkflowTimeline, CostDashboard, ErrorExplorer, AlertCenter, ReplayViewer  
**Usage:** ObservabilityPage tabs  
**Styles:** `observability.css`

---

## Autonomy — `components/autonomy/AutonomyPanels.jsx`

Exported: MetricTile, StatusPill, ExecutionGraph, TaskBoard, AgentActivity, ArtifactExplorer, DecisionViewer, ApprovalQueue, BuildTestReview, ProgressTimeline  
**Usage:** AutonomyPage  
**Styles:** `autonomy.css`

---

## Workflows

- Builder UI largely lives in `WorkflowsPage.jsx` with styles in `components/workflows/workflow.css` (page-centric rather than many small components).

---

## Design Tokens — `design/tokens.js`

Exports colors, spacing, radius, transitions, shadows, motionVariants used by pages/components for consistent motion and palette.
