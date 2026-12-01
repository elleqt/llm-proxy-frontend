# syntax=docker/dockerfile:1

# The static build is the same for every target platform, so it runs once on the
# builder's native platform; only the nginx stage below is per target.
FROM --platform=$BUILDPLATFORM node:22-alpine@sha256:1314fb30ec37592d5845e5a160d522c0e680972aa534549940b8d73bde88481a AS build
WORKDIR /src
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
# Version shown in the UI footer; CI passes the tag / edge-<sha>. "dev" for local builds.
ARG APP_VERSION=dev
ENV VITE_APP_VERSION=$APP_VERSION
RUN npm run build \
 && node nginx/csp-hash.mjs dist/index.html nginx/default.conf.template /tmp/default.conf.template

# The alpine variant is required: the compose healthcheck calls BusyBox wget.
FROM nginx:1.31-alpine@sha256:7fc0fb4af7bf006aeb31aea88069976060f8f0a0a86b667126742cc17f4e31ae
# Unprivileged: no `user` switch, pid file in /tmp, and the paths nginx and the
# entrypoint's template step write to owned by the nginx user.
RUN sed -i -e '/^user /d' -e 's#^pid .*#pid /tmp/nginx.pid;#' /etc/nginx/nginx.conf \
 && rm /etc/nginx/conf.d/default.conf \
 && chown -R nginx:nginx /var/cache/nginx /etc/nginx/conf.d
COPY --from=build /tmp/default.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /src/dist /usr/share/nginx/html
COPY --chmod=755 nginx/real-ip.sh /docker-entrypoint.d/40-real-ip.sh

# BACKEND_ORIGIN: scheme://host[:port] of the backend's web listener, no path.
# REAL_IP_FROM (unset by default): comma-separated addresses/CIDRs of the
# reverse proxies in front of this container, trusted for X-Forwarded-For.
# The application is served at the site root; the base path is fixed at "/"
# (mount it on its own host name, or behind a proxy that strips a prefix).
ENV BACKEND_ORIGIN=http://backend:8081 \
    NGINX_ENTRYPOINT_LOCAL_RESOLVERS=1 \
    NGINX_ENVSUBST_FILTER=^(BACKEND_ORIGIN|NGINX_LOCAL_RESOLVERS)$

USER nginx
EXPOSE 8080
HEALTHCHECK --interval=10s --timeout=3s --retries=3 \
  CMD ["wget", "-qO-", "http://127.0.0.1:8080/healthz"]
