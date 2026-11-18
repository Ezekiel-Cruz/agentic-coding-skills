---
name: docker-containers
description: >-
  Author multi-stage Dockerfiles, .dockerignore, BuildKit caches/secrets,
  non-root hardened runtimes, compose.yaml stacks, trivy image scans, and bounded container triage.
---

# Docker Builds, Container Hardening & Compose Skill (`/docker-containers`)

*Ship minimal non-root images, keep secrets out of layers, wire health-gated Compose, and scan before `/ship`.*

**YAGNI Gate:** Skip custom Dockerfiles/Compose when managed runtimes or serverless targets deploy cleanly without containers.

## 1. Multi-Stage Builds, Caching & Layer Secrets
1. **`.dockerignore` First:** Exclude `.git`, `.env*`, `node_modules`, `.venv`, build artifacts, and local docs/tests before `COPY . .`.
2. **Pin & Slim Runtime:** Pin base digests/versions (never `:latest`); build in a full toolchain stage and copy only runtime artifacts into `distroless`, `-slim`, or musl-checked `alpine`.
3. **Cache & Zero Secret Leaks:** Copy lockfiles (`package-lock.json`, `uv.lock`) and install deps before app source, clean pkg caches in the same `RUN`, and use BuildKit `--mount=type=cache` + `--mount=type=secret`—**never** pass credentials via `ARG`, `ENV`, or `COPY`.

## 2. Runtime Hardening, PID 1 & Cloud Parity
1. **Non-Root UID/GID:** Create a dedicated system user/group (`UID >= 1001`) and switch with `USER`—never run runtime processes as `root`.
2. **Signal-Safe Entry & Health:** Use `exec`-form `CMD`/`ENTRYPOINT` (`["app", ...]`) so PID 1 receives `SIGTERM`, bind `0.0.0.0:$PORT` for Cloud Run parity, and define native `HEALTHCHECK` hitting `/health` or `/ready`.
3. **Least-Privilege Flags:** Drop capabilities (`--cap-drop=ALL`, `--security-opt=no-new-privileges:true`) and prefer `--read-only` rootfs with explicit writable `/tmp` mounts.

## 3. Compose Hygiene, Scanning & Triage
1. **Modern `compose.yaml`:** Omit obsolete `version:` keys; gate startup via `depends_on: { db: { condition: service_healthy } }`, named volumes, memory/CPU caps, and externalized secrets.
2. **Scan & Bounded Debug:** Pass `hadolint` (if present) and `trivy image --severity HIGH,CRITICAL --exit-code 1` before [`/ship`](../release-deploy/SKILL.md); triage failures via `docker compose ps`, `docker inspect`, and `docker logs --tail 80` (never infinite log streams).
