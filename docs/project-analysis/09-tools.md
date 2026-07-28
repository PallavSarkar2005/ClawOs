# 09 — Tools

**Platform:** `backend/src/tools/`  
**SDK:** `sdk/define-tool.js`  
**Engine:** registry, executor, permissions, cache, self-correct, workspace-path, observability  
**HTTP:** `/api/tools/*`  
**Plugins:** `backend/plugins/` + `plugins/loader.js`  
**MCP:** `mcp/client.js` (`OPENCLAW_MCP_SERVERS` + API connect)

---

## Lifecycle

1. Define tool (`id`, `name`, `description`, `category`, JSON `schema`, `executor`, flags)
2. Register in registry
3. Validate args
4. Check permissions / dangerous flags
5. Execute with timeout + retries (+ optional self-correct)
6. Optional cache
7. Persist ToolExecution / metrics; bridge to observability

**Safety:** workspace path jail (`engine/workspace-path.js`); command denylist via `utils/safe-exec.js` and terminal tools; `dangerous` tool flag.

---

## Filesystem (`categories/filesystem.tools.js`)

| Tool ID | Purpose | Notes |
|---------|---------|-------|
| `filesystem.read` | Read file | Max chars limit |
| `filesystem.write` | Write/overwrite | Workspace-scoped |
| `filesystem.edit` | Search/replace edit | |
| `filesystem.rename` | Rename/move | |
| `filesystem.delete` | Delete | Dangerous |
| `filesystem.search` | Grep/regex search | |
| `filesystem.tree` | Directory tree | |
| `filesystem.diff` | Diff two files | |
| `filesystem.batch` | Batch ops | |
| `filesystem` | Composite/legacy | |

**Permissions:** project/workspace path must resolve inside workspace root.

---

## Terminal (`categories/terminal.tools.js`)

| Tool ID | Purpose |
|---------|---------|
| `terminal.execute` | Run shell command (sandboxed) |
| `terminal.stream_logs` | Buffered logs |
| `terminal.stop` | Stop job/PTY |
| `terminal.restart` | Re-run last |
| `terminal.history` | Recent history |
| `terminal` | Composite |

**Permissions:** blocked dangerous patterns; session/job tracking; timeouts from `TERMINAL_*` env.

---

## Git (`categories/git.tools.js`)

| Tool ID | Purpose |
|---------|---------|
| `git.status` | Status |
| `git.diff` | Diff |
| `git.branch` | Branches |
| `git.commit` | Commit |
| `git.checkout` | Checkout |
| `git.merge` | Merge |
| `git.push` | Push |
| `git.pull` | Pull |
| `git.clone` | Clone |
| `git` | Composite |

---

## Workspace (`categories/workspace.tools.js`)

| Tool ID | Purpose |
|---------|---------|
| `workspace.projects` | List/select projects |
| `workspace.files` | File ops at workspace layer |
| `workspace.tabs` | Editor tabs |
| `workspace.layout` | Layout state |
| `workspace.search` | Search workspace |
| `workspace.intelligence` | Intelligence bridge |
| `workspace` | Composite |

---

## Browser / Search (`categories/browser.tools.js`)

| Tool ID | Purpose | Status |
|---------|---------|--------|
| `search.web` | Web search | Implemented in tools layer |
| `browser.search` | Search alias | |
| `browser.fetch` | Fetch URL content | |
| `browser.crawl` | Crawl | Partial depth vs full browser automation |
| `browser.screenshot` | Screenshot-named | **Partial** — no Playwright/Puppeteer dep |
| `browser.extract` | Extract content | |
| `browser` / `search` | Composite | |

---

## Knowledge / Memory (`categories/memory.tools.js`)

| Tool ID | Purpose |
|---------|---------|
| `memory.search` | Search memories |
| `memory.store` | Create |
| `memory.update` | Update |
| `memory.delete` | Delete |
| `memory.graph` | Graph ops |
| `memory.collections` | Collections |
| `memory` | Composite |

---

## Documents (`categories/documents.tools.js`)

| Tool ID | Purpose |
|---------|---------|
| `documents.search` | Search docs |
| `documents.upload` | Upload |
| `documents.parse` | Parse PDF/DOCX |
| `documents.ocr` | OCR-named | **Partial** if no OCR engine package |
| `documents.chunk` | Chunk |
| `documents.embed` | Embed |
| `documents` | Composite |

---

## Preview (`categories/preview.tools.js`)

| Tool ID | Purpose |
|---------|---------|
| `preview.start` | Start preview |
| `preview.stop` | Stop |
| `preview.refresh` | Refresh |
| `preview.health` | Health |
| `preview.logs` | Logs |
| `preview` | Composite |

---

## Plugin Example

| Tool ID | Purpose |
|---------|---------|
| `plugin.echo` | Echo args + timestamp (`plugins/example-echo.js`) |

---

## MCP Tools

Dynamically registered from connected MCP servers. Managed via:

- `GET/POST /api/tools/mcp`
- `DELETE /api/tools/mcp/:id`
- Env `OPENCLAW_MCP_SERVERS`

---

## Permissions Model

- Category / tool-level checks in `engine/permissions.js`
- DB model `ToolPermission` for grants
- Autonomy agents receive allow-lists (read vs code vs full)
- Destructive tools marked `dangerous`

---

## Count

~60 built-in tool IDs across 8 category files (+ plugin/MCP dynamic tools).
