---
name: backend-api-cloud
description: >-
  Build Handler -> Service -> Repository backend APIs (FastAPI, Pydantic
  v2/Zod), structured errors, timeouts, observability, Cloud Run, Gemini SDK, and LLM evals.
---

# Backend Architecture, API Design, Cloud & AI Reliability Skill

*Thin handlers, pure services, isolated data access, explicit cross-layer contracts, and eval-gated LLM features.*

## 1. Layered Separation
1. **Handler / Router (HTTP Only):** Parse/validate schemas (`Pydantic v2` `ConfigDict(extra="forbid")` or `Zod`), inject via `Annotated[Service, Depends(...)]`, delegate to Service, and return envelope + status. **Zero business logic or SQL/ORM in handlers.**
2. **Service Layer (Domain Logic):** Pure domain rules, permission checks, and transaction/outbox orchestration—testable without spinning up HTTP.
3. **Repository Layer:** Encapsulate SQL/ORM/API calls; preserve repo session parity (never mix `AsyncSession` into sync SQLAlchemy repos or run blocking I/O inside `async def` routes).
4. **Contract Sync:** Keep backend schemas, OpenAPI specs, and client types aligned (`snake_case`/`camelCase` aliases, nullability, enums).

## 2. API Contracts, Timeouts & Observability
1. **Error Envelopes & HTTP Codes:** `{ error: { code, message, requestId } }` with accurate codes (`400` input, `401` unauth, `403` forbidden, `404` missing, `409` conflict, `422` domain, `429` rate limit).
2. **Timeouts & Idempotency:** Set explicit timeouts (`timeout=10.0` / `AbortSignal.timeout`) on every outbound call and idempotency keys on mutating `POST`/`PATCH` routes.
3. **Questions-First Instrumentation:** Name `2–4` on-call questions first (**metrics** = *that* it failed, **traces** = *where*, structured JSON **logs** = *why*); propagate `requestId`/`actorId`/`durationMs` and redact secrets/PII.

## 3. Cloud Run, Gemini SDK & AI Reliability
1. **Unified Gemini SDK & Evals:** Use `google-genai` (Python) or `@google/genai` (JS/TS)—never legacy packages; enforce `responseSchema` for deterministic JSON. Gate prompt/model edits behind golden eval sets + assertion/rubric graders, enforce `timeout` + `max_output_tokens` + fallback routing budgets, and ground RAG citations strictly to retrieved IDs.
2. **Stateless Compute, Config & Drain:** Validate required env/secrets fail-fast at startup (zero silent secret defaults), init/drain DB & SDK pools cleanly in `lifespan` on `SIGTERM`, bind `$PORT`, enforce least-privilege IAM, and offload `>10s` tasks to background workers/Cloud Run Jobs.
