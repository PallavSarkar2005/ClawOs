# 15 — Dependencies Inventory

Versions from `backend/package.json` and `frontend/package.json` (semver ranges as declared).

---

## Backend Production

| Package | Version | Purpose | Used where |
|---------|---------|---------|------------|
| `@prisma/client` | ^6.19.3 | ORM client | database access across services |
| `prisma` | ^6.19.3 | Schema/migrate CLI | `prisma/` + npm db scripts |
| `express` | ^5.2.1 | HTTP framework | `app.js`, routes |
| `cors` | ^2.8.6 | CORS | `app.js` |
| `helmet` | ^8.2.0 | Security headers | `app.js` |
| `cookie-parser` | ^1.4.7 | Cookies | `app.js`, auth |
| `express-rate-limit` | ^8.5.2 | Rate limits | middleware |
| `jsonwebtoken` | ^9.0.3 | JWT | auth service/middleware |
| `bcryptjs` | ^3.0.3 | Password hashes | auth |
| `dotenv` | ^17.4.2 | Env load | `config/env.js` |
| `zod` | ^4.4.3 | Validation | validators + middleware |
| `axios` | ^1.18.0 | HTTP client | LLM providers, tools, webhooks |
| `openai` | ^6.42.0 | OpenAI-compatible SDK | LLM/embeddings |
| `multer` | ^2.2.0 | Uploads | upload middleware |
| `mammoth` | ^1.12.0 | DOCX parse | document services |
| `pdf-parse` | ^1.1.1 | PDF parse | document services |
| `node-pty` | ^1.1.0 | PTY | terminal service |
| `ws` | ^8.21.0 | WebSockets | terminal streaming |
| `uuid` | ^14.0.1 | IDs | jobs/entities |

## Backend Dev

| Package | Version | Purpose |
|---------|---------|---------|
| `c8` | ^10.1.3 | Coverage |
| `nodemon` | ^3.1.14 | Dev reload |

---

## Frontend Production

| Package | Version | Purpose | Used where |
|---------|---------|---------|------------|
| `react` / `react-dom` | ^19.2.6 | UI | entire SPA |
| `react-router-dom` | ^7.17.0 | Routing | `AppRoutes.jsx` |
| `axios` | ^1.18.0 | HTTP | `services/api.js`, api modules |
| `tailwindcss` | ^4.3.0 | Styling | CSS + classes |
| `@tailwindcss/vite` | ^4.3.0 | Vite integration | Vite plugin |
| `framer-motion` | ^12.42.2 | Animation | pages |
| `lucide-react` | ^1.18.0 | Icons | pages/components |
| `monaco-editor` | ^0.55.1 | Editor core | workspace |
| `@monaco-editor/react` | ^4.7.0 | React Monaco | MonacoWorkspace |
| `@xterm/xterm` | ^6.0.0 | Terminal | XTermTerminal |
| `@xterm/addon-fit` | ^0.11.0 | Fit addon | terminal |
| `@xterm/addon-web-links` | ^0.12.0 | Links | terminal |
| `react-markdown` | ^10.1.0 | Markdown | chat |
| `remark-gfm` | ^4.0.1 | GFM | chat |
| `react-resizable-panels` | ^4.12.1 | IDE panels | ProjectsPage |

## Frontend Dev

| Package | Version | Purpose |
|---------|---------|---------|
| `vite` | ^8.0.12 | Bundler |
| `@vitejs/plugin-react` | ^6.0.1 | React plugin |
| `eslint` | ^10.3.0 | Lint |
| `@eslint/js` | ^10.0.1 | ESLint base |
| `eslint-plugin-react-hooks` | ^7.1.1 | Hooks rules |
| `eslint-plugin-react-refresh` | ^0.5.2 | Refresh rules |
| `globals` | ^17.6.0 | Globals |
| `@types/react` / `@types/react-dom` | ^19.x | Editor types |

---

## Infrastructure Images (not npm)

| Image | Purpose |
|-------|---------|
| `pgvector/pgvector:pg17` | Dev DB |
| `pgvector/pgvector:pg16` | Test/CI DB |
| `redis:7` | Optional Redis |

---

## Notable Absences

No Redis npm client, no Puppeteer/Playwright, no Winston/Pino, no Prettier, no frontend test runner dependency.
