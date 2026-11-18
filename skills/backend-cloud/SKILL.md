---
name: backend
description: >-
  Master Backend & Cloud workflow (/backend): layered APIs & LLM evals,
  PostgreSQL/Alembic tuning, outbox workers/Redis caching, security hardening, and /ship rollout.
---

# Workflow: Backend Architecture, Database, Workers, Security & Release (`/backend`)

*Thin handlers, pure services, indexed/bounded queries, atomic outbox workers, zero-trust ownership, and reversible rollouts.*

## Workflow Execution Steps
Load each sub-skill as relevant to the layer being built or audited:

1. **Layered API, Cloud & LLM Evals ([`backend-api-cloud`](./backend-api-cloud/SKILL.md)):** Enforce `Handler/Router -> Service -> Repository` boundaries, synced contracts, structured errors, timeouts, idempotent mutations, questions-first observability, Cloud Run statelessness, unified `@google/genai` / `google-genai` SDKs, and eval/budget/grounding discipline.
2. **Database, Migrations & Backfills ([`database-postgres`](./database-postgres/SKILL.md)):** Index FKs and filter columns explicitly, use strict Postgres types (`timestamptz`, `numeric`, `jsonb`), keep a single expand-contract Alembic head, run throttled resumable cursor backfills, eliminate N+1s with cursor pagination, keep external I/O outside txns, and enforce cached RLS.
3. **Workers, Outbox & Caching ([`backend-workers-resilience`](./backend-workers-resilience/SKILL.md)):** Write domain state + outbox rows atomically in one transaction, claim jobs safely with bounded leases, deduplicate via idempotency keys, retry with jittered backoff + DLQ, and degrade cache-aside reads gracefully on Redis failure.
4. **Trust-Boundary Security ([`backend-security-hardening`](./backend-security-hardening/SKILL.md)):** Scope queries to authenticated principals (BOLA/IDOR), pin JWT/session revocation, verify raw webhook HMAC signatures, block SSRF private IPs, guard uploads/rate limits, and isolate LLM/MCP outputs.
5. **Container Packaging & Compose ([`docker-containers`](./docker-containers/SKILL.md)):** Skip unless containerized; author `.dockerignore`, pinned multi-stage BuildKit images (`--mount=type=secret`, non-root `USER`, `exec`-form `CMD`, `$PORT`, `HEALTHCHECK`), health-gated `compose.yaml`, `--cap-drop=ALL`, and `trivy image` / `--tail 80` triage.
6. **CI/CD, Rollout & Incident Recovery ([`release-deploy` / `/ship`](./release-deploy/SKILL.md)):** Enforce fast-before-slow OIDC CI, feature flags, Expand -> Deploy -> Contract migrations, `/health`+`/ready` checks, pre-armed rollback thresholds, post-deploy verification, and mitigate-first incident / DLQ replay discipline.
