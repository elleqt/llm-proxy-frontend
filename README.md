# llm-proxy frontend

Web interface for [llm-proxy](https://github.com/elleqt/llm-proxy-backend). Users manage API keys and view usage. Administrators manage providers, access and spend limits.

## Docker Compose

The frontend runs as part of the [backend Compose stack](https://github.com/elleqt/llm-proxy-backend/blob/main/docker-compose.minimal.yml). Use the same image tag for both services and open <http://localhost:8081>.

```yaml
services:
  frontend:
    image: yoonaowo/llm-proxy-frontend:0.8.11
    environment:
      BACKEND_ORIGIN: http://backend:8081
    ports:
      - "8081:8080"
```

## Environment variables

| Variable | Default | Purpose |
| --- | --- | --- |
| `BACKEND_ORIGIN` | `http://backend:8081` | Backend web API origin without a path |
| `REAL_IP_FROM` | unset | Comma-separated proxy addresses or CIDRs trusted for `X-Forwarded-For` |
| `VITE_BACKEND_ORIGIN` | `http://localhost:8081` | Backend origin for the Vite dev server |
| `VITE_MOCK_API` | unset | Set to `1` to use the mock API during development |
