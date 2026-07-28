# 11 — Security

Evidence from `app.js`, `config/env.js`, auth middleware/services, rate limits, upload middleware, sandbox, and tests (`security.test.js`, `safe-exec.test.js`, integration security).

---

## JWT

- Access + refresh secrets: `JWT_SECRET`, `JWT_REFRESH_SECRET` (min 32 chars, not equal, not weak defaults)
- TTL: `ACCESS_TOKEN_TTL` default `15m`; refresh days `REFRESH_TOKEN_TTL_DAYS` default `7`
- Library: `jsonwebtoken`
- Refresh tokens persisted in `RefreshToken` with revoke support
- Middleware: `middleware/auth.middleware.js` verifies signature, loads user, checks `isActive`, optional session binding

---

## Cookies

- `cookie-parser` enabled
- Secure cookies when production or `COOKIE_SECURE=true`
- SameSite: `strict` in prod, `lax` otherwise (`config/env.js`)
- Client: Axios `withCredentials: true`
- Frontend refresh interceptor on 401

---

## Rate Limiting

`express-rate-limit` in `rate-limit.middleware.js`:

| Limiter | Default | Applied to |
|---------|---------|------------|
| authLimiter | 10 / 15m | register/login |
| passwordResetLimiter | 5 / 1h | forgot/reset |
| apiLimiter | `RATE_LIMIT_MAX` / window (300 / 15m) | global |
| chatLimiter | 30/min | chat/runtime |
| aiLimiter | 20/min | AI |
| memoryLimiter | 60/min | memory/knowledge |
| uploadLimiter | 20/min | uploads |
| terminalLimiter | 30/min | terminal |
| gitLimiter | 40/min | git |
| workspaceLimiter | 120/min | workspace |
| documentLimiter | 40/min | documents |

Key: `${userId}:${ip}`. Disabled when `NODE_ENV=test` or `RATE_LIMIT_DISABLED=true`.

---

## Validation

- Zod schemas via `validate.middleware.js`
- Body size limits: 2mb JSON/urlencoded
- Multer MIME/size filters on uploads

---

## Authorization

- Almost all `/api/*` routes use `protect`
- Public exceptions: auth register/login/refresh/forgot/reset/verify; workflow webhook hooks; email verify
- Role field on User (`role`) exists; most ownership checks are user-scoped resource queries

---

## IDOR Protection

- Pattern: controllers filter by `req.user.id` / owner when loading conversations, projects, memories, workflows, executions
- Uploads static path requires auth (`/uploads` behind `protect`)
- Engineers should re-verify on any new resource route

---

## Sandbox / Command Safety

- Workspace path resolution prevents escaping project root (`tools/engine/workspace-path.js`)
- `utils/safe-exec.js` + terminal tools block dangerous command patterns
- Workflow `custom_script` uses `workflows/security/sandbox.js`
- Terminal session caps: `TERMINAL_MAX_SESSIONS`, idle/timeout envs
- Autonomy flags risky ops (force-push, prod deploy) for approval

---

## Upload Protection

- Multer middleware with type filtering (avatars/documents)
- Authenticated static serving; `nosniff`; `Cache-Control: private, no-store`
- Document size limits enforced in FE messaging (e.g. 10MB) and BE middleware

---

## HTTP Hardening

- Helmet CSP, HSTS (prod), referrer policy, CORP
- Permissions-Policy disables camera/mic/geo/payment/usb
- CORS allowlist from `CORS_ORIGINS` (prod forbids localhost/`*`)
- Fail-fast env validation prevents weak secrets at boot
- `ENCRYPTION_KEY` for integration secrets at rest
- Obs redaction module (`observability/redact.js`) for PII in traces

---

## Tests

- `src/__tests__/security.test.js` — env secret rules
- `src/__tests__/auth-cookies.test.js`
- `src/__tests__/safe-exec.test.js`
- `src/__tests__/validation.test.js`
- `tests/integration/security.test.js`
