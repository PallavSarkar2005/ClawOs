# syntax=docker/dockerfile:1
# Production multi-stage build for OpenClaw / ClawOS backend

ARG NODE_VERSION=20

# ─── Stage 1: install production dependencies (incl. native builds) ───
FROM node:${NODE_VERSION}-bookworm-slim AS deps

WORKDIR /app

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    python3 \
    make \
    g++ \
    ca-certificates \
  && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./

# Prefer npm ci for reproducible installs; fall back if lock is out of sync
RUN npm ci --omit=dev \
  || npm install --omit=dev --no-audit --no-fund

# ─── Stage 2: generate Prisma Client ───
FROM deps AS prisma

COPY prisma ./prisma
RUN npx prisma generate

# ─── Stage 3: minimal runtime image ───
FROM node:${NODE_VERSION}-bookworm-slim AS production

WORKDIR /app

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=5000 \
    WORKSPACE_ROOT=/app/workspaces

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    openssl \
    tini \
  && rm -rf /var/lib/apt/lists/* \
  && groupadd --gid 1001 openclaw \
  && useradd --uid 1001 --gid openclaw --shell /usr/sbin/nologin --create-home openclaw \
  && mkdir -p /app/workspaces /app/uploads /app/uploads/documents /app/uploads/cache \
  && chown -R openclaw:openclaw /app

COPY --from=prisma --chown=openclaw:openclaw /app/node_modules ./node_modules
COPY --from=prisma --chown=openclaw:openclaw /app/package.json ./package.json
COPY --from=prisma --chown=openclaw:openclaw /app/prisma ./prisma

COPY --chown=openclaw:openclaw src ./src
COPY --chown=openclaw:openclaw scripts ./scripts
COPY --chown=openclaw:openclaw plugins ./plugins
COPY --chown=openclaw:openclaw docker-entrypoint.sh ./docker-entrypoint.sh

# Strip Windows CRLF so the shebang works under Linux
RUN sed -i 's/\r$//' /app/docker-entrypoint.sh \
  && chmod +x /app/docker-entrypoint.sh

USER openclaw

EXPOSE 5000

HEALTHCHECK --interval=15s --timeout=5s --start-period=40s --retries=5 \
  CMD curl -fsS "http://127.0.0.1:${PORT}/health" || exit 1

ENTRYPOINT ["/usr/bin/tini", "--", "/app/docker-entrypoint.sh"]
CMD ["node", "src/server.js"]
