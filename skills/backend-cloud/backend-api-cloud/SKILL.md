---
name: backend-api-cloud
description: >-
  Layered backend architecture (Handler -> Service -> Repository), FastAPI &
  Pydantic v2 contracts, observability, and Google Cloud / Gemini SDK standards
  (distilled from fastapi/fastapi, affaan-m/ECC backend-patterns,
  addyosmani/agent-skills, and google/skills). Activate when building or
  refactoring backend routes, services, APIs, Cloud Run, or Gemini integrations.
---

# Backend Architecture, API Design & Cloud Skill

*Thin handlers, pure services, isolated data access, explicit cross-layer contracts.*

## 1. Layered Separation & Framework Idioms (`fastapi/fastapi` + `affaan-m/ECC`)
1. **Handler / Router Layer (HTTP Only):** Parse request, validate schemas (`Pydantic v2` `ConfigDict(extra="forbid")` or `Zod`), inject dependencies via `Annotated[Service, Depends(...)]`, call the service layer, and return HTTP status + response envelope. **Never write business logic or raw SQL/ORM queries inside route handlers.**
2. **Service Layer (Domain Logic):** Pure business rules, permission checks, and transaction/outbox orchestration. Framework-agnostic and testable at the module seam without spinning up an HTTP server.
3. **Repository / Data Layer:** Encapsulates all SQL/ORM/external API calls. Respect existing session models (e.g., keep synchronous SQLAlchemy `Session` consistent; never mix `AsyncSession` into sync repositories or run blocking I/O inside `async def` routes).
4. **Cross-Layer Contract Fidelity:** Keep backend response schemas, OpenAPI types, and frontend API callers strictly synchronized (`snake_case` vs. `camelCase` aliases, nullable fields, enum values).

## 2. API Contracts, Resilience & Observability (`addyosmani/agent-skills`)
1. **Consistent Envelopes & Status Codes:** Return structured errors (`{ error: { code, message, requestId } }`) with accurate HTTP codes (`400` validation, `401` unauthenticated, `403` forbidden, `404` missing, `409` conflict, `422` domain rule, `429` rate-limited).
2. **Timeouts & Idempotency:** Every outbound `fetch`/`httpx`/RPC call must enforce an explicit timeout (`timeout=10.0` / `AbortSignal.timeout`). State-mutating `POST`/`PATCH` routes must enforce idempotency keys.
3. **Questions-First Observability & PII Redaction (`observability-and-instrumentation`):** Name `2–4` on-call questions before instrumenting (**metrics** = *that* something failed, **traces** = *where*, structured JSON **logs** = *why*); propagate `requestId`/`actorId`/`durationMs` correlation IDs and redact tokens, passwords, and PII.

## 3. Cloud Run, Edge & Gemini API Standards (`google/skills` & `cloudflare/skills`)
1. **Unified Gemini SDK:** Always use `google-genai` (Python) or `@google/genai` (TS/JS)—never deprecated legacy packages. Use `responseSchema` for deterministic structured JSON outputs.
2. **Stateless Compute (`cloud-run-basics`):** Manage DB/client pools via lifespan context managers (`lifespan`), bind to `$PORT`, use least-privilege IAM, and offload work >10s to background workers/Cloud Run Jobs.
