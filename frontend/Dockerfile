# syntax=docker/dockerfile:1
# Production multi-stage build: Vite → Nginx

ARG NODE_VERSION=20
ARG NGINX_VERSION=1.27-alpine

# ─── Stage 1: build static assets ───
FROM node:${NODE_VERSION}-bookworm-slim AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci \
  || npm install --no-audit --no-fund

COPY index.html ./
COPY vite.config.js ./
COPY public ./public
COPY src ./src

# Relative API base — browser talks to same origin; nginx proxies /api to backend
ARG VITE_API_URL=/api
ENV VITE_API_URL=${VITE_API_URL}

RUN npm run build

# ─── Stage 2: nginx runtime ───
FROM nginx:${NGINX_VERSION} AS production

# Run as non-root (UID 101 is nginx in official image)
RUN rm -rf /usr/share/nginx/html/* \
  && mkdir -p /var/cache/nginx /var/log/nginx /tmp \
  && chown -R nginx:nginx /var/cache/nginx /var/log/nginx /usr/share/nginx/html /tmp \
  && touch /var/run/nginx.pid \
  && chown nginx:nginx /var/run/nginx.pid

COPY nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/dist /usr/share/nginx/html

USER nginx

EXPOSE 8080

HEALTHCHECK --interval=15s --timeout=5s --start-period=10s --retries=5 \
  CMD wget -qO- http://127.0.0.1:8080/health || exit 1

CMD ["nginx", "-g", "daemon off;"]
