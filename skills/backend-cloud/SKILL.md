---
name: backend
description: >-
  Master Backend & Cloud workflow orchestrating layered API architecture
  (backend-api-cloud), PostgreSQL/Alembic schema & query optimization
  (database-postgres), Transactional Outbox, idempotency & Redis caching
  (backend-workers-resilience), OWASP/BOLA/webhook security hardening
  (backend-security-hardening), and CI/CD + staged release readiness
  (release-deploy / /ship). Invoke via /backend or when building,
  refactoring, deploying, or auditing backend APIs, databases, workers, and cloud services.
---

# Workflow: Backend Architecture, Database, Workers, Security & Release (`/backend`)

*Thin handlers, pure services, indexed/bounded queries, atomic outbox workers, zero-trust ownership, and reversible rollouts.*

## Workflow Execution Steps
Execute across the backend layers whenever creating, refactoring, deploying, or auditing server-side features:

1. **Layered API & Cloud Architecture (`backend-api-cloud`):** Enforce `Handler/Router` (HTTP & Pydantic v2 / Zod validation only) -> `Service` (pure domain logic & transaction boundaries) -> `Repository` (isolated SQL/ORM calls; never mix `AsyncSession` into sync SQLAlchemy repos); keep cross-layer contracts synced, use structured error envelopes, outbound timeouts, and unified `google-genai` / `@google/genai` SDKs. See [`./backend-api-cloud/SKILL.md`](./backend-api-cloud/SKILL.md).
2. **Database, Migrations & PostgreSQL Optimization (`database-postgres`):** Explicitly index all foreign keys and filter columns; use `timestamptz`, `uuid`/`bigint`, `numeric`, and `jsonb`; maintain a single Alembic migration head (forward corrective migrations on shared DBs); eliminate N+1 queries, use cursor pagination, and **never run external HTTP/SMTP calls inside an open DB transaction**. See [`./database-postgres/SKILL.md`](./database-postgres/SKILL.md).
3. **Transactional Outbox, Workers & Caching (`backend-workers-resilience`):** Persist domain mutations + outbox/job rows atomically in the same DB transaction; claim worker jobs with `FOR UPDATE SKIP LOCKED` + lease expiration (`locked_until`); enforce deterministic `idempotency_key` deduplication, exponential backoff with jitter + DLQ, and cache-aside with TTL jitter and graceful Redis fallback. See [`./backend-workers-resilience/SKILL.md`](./backend-workers-resilience/SKILL.md).
4. **Security & Trust-Boundary Hardening (`backend-security-hardening`):** Prevent BOLA/IDOR by scoping every query to the authenticated principal (`WHERE id = $1 AND org_id = $current_org`); verify raw webhook HMAC signatures (`timingSafeEqual`) + idempotency keys; block private IPs on outbound fetches (SSRF guard). See [`./backend-security-hardening/SKILL.md`](./backend-security-hardening/SKILL.md).
5. **CI/CD, Release Readiness & Rollout (`release-deploy` / `/ship`):** When configuring CI/CD or deploying, enforce fast-before-slow workflows + OIDC, feature flags, Expand $\rightarrow$ Deploy $\rightarrow$ Contract migration ordering, `/health`+`/ready` checks, pre-armed rollback triggers, and post-deploy smoke/log verification. See [`./release-deploy/SKILL.md`](./release-deploy/SKILL.md).
