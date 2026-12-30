# Docker + Nginx Hardening & Zero-Downtime Deploy Kit

A sanitized, production-tested template for hosting multi-container web applications behind a hardened Nginx reverse proxy with PostgreSQL healthchecks, rate limiting, and safe rollout scripts.

## Features
- **Multi-service Docker Compose** with `db` healthchecks and `depends_on: service_healthy`.
- **Hardened Nginx Reverse Proxy** (`nginx/site.conf`) with TLS/HSTS, security headers (`X-Frame-Options`, `X-Content-Type-Options`, `Referrer-Policy`), login rate limiting, and optional internal-only/Basic Auth gating for admin paths.
- **Safe Rollout Script** (`scripts/deploy.sh`) with `.env` backup, fast-forward git pull, background `nohup` build, and post-deploy healthcheck verification.

## Quick Start
```bash
cp .env.example .env
# Edit .env with your secrets
docker compose up -d --build
```
