# Frontend container

The [backend Compose stack](https://github.com/elleqt/llm-proxy-backend/blob/main/docker-compose.yml) runs PostgreSQL, the gateway and this frontend. Pin the [frontend image](https://hub.docker.com/r/yoonaowo/llm-proxy-frontend/tags) and backend to the same release. The image supports amd64 and arm64. The Compose stack publishes the browser interface on host port 8081 and the separate LLM API on host port 8080.

The [Dockerfile](../Dockerfile) builds static assets with Node.js and serves them as the nginx user on port 8080. Use a dedicated hostname with the app at the site root. The server serves SPA routes through `index.html`, passes `/api/*` to the backend with the URI unchanged and returns 404 for missing versioned assets.

## Runtime configuration

| Variable | Default | Use |
| --- | --- | --- |
| `BACKEND_ORIGIN` | `http://backend:8081` | Origin of the backend's private **web API** listener, without a path. nginx resolves the upstream at request time. |
| `REAL_IP_FROM` | Unset | Comma-separated addresses or CIDRs of reverse proxies authorized to set `X-Forwarded-For`. Invalid entries fail startup. |

Terminate TLS at the public reverse proxy and enable secure cookies on the backend. nginx forwards `Host`, `X-Forwarded-For`, `X-Forwarded-Proto` and `X-Real-IP`. Without configured trusted proxies the client address is the direct peer. Keep the backend web listener private to prevent direct requests with forged client addresses.

## Health, caching and headers

- `GET /healthz` returns `200` when `index.html` is present and `503` otherwise. It checks the static build's availability. To verify the backend is reachable, check a web API request separately.
- Versioned files under `/assets/` have a one-year immutable cache. Other app pages are revalidated, and backend cache headers pass through for API requests.
- The Content Security Policy uses the build-time hash of the pre-paint script. nginx also supplies nosniff, cross-origin opener and referrer policies, framing restrictions and a permissions policy. The TLS edge is responsible for HSTS.
- API requests have a 5-second connect timeout, 120-second send and read timeouts, and a 2 MiB nginx body limit. Backend handlers apply their own limits.

Use `nginx/check-headers.sh http://127.0.0.1:8081` against the running standard Compose frontend. Details are in the [nginx template](../nginx/default.conf.template), [trusted-proxy entrypoint](../nginx/real-ip.sh), [hash generator](../nginx/csp-hash.mjs) and [CI workflow](../.github/workflows/ci.yml).
