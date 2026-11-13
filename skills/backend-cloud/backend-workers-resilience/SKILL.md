---
name: backend-workers-resilience
description: >-
  Transactional Outbox, idempotency leases, background worker queues, Redis
  caching, and distributed resilience patterns (distilled from wshobson/agents,
  affaan-m/ECC, and stripe/ai). Activate when building background jobs, async
  workers, email/webhook dispatchers, caching layers, or retry/circuit-breaker
  logic.
---

# Backend Workers, Transactional Outbox, Caching & Resilience Skill

*Commit state and outbox atomically. Make every retry idempotent. Cache with jitter and graceful fallback.*

## 1. Transactional Outbox & Reliable Side Effects (`wshobson/agents`)
1. **Never Fire Unrecoverable Side Effects Mid-Transaction:** Never send emails, webhooks, chat notifications, or billing mutations directly inside an open DB transaction before commit.
2. **Atomic Outbox Pattern:** Insert the domain state change and an `outbox_events` / `background_jobs` row (`status = 'PENDING'`, `payload`, `idempotency_key`) in the **same DB transaction**, commit fast, and let a background worker dispatch the external call asynchronously.

## 2. Idempotent Workers, Lease Locking & Retries (`stripe/ai` + `affaan-m/ECC`)
1. **Crash-Safe Lease Acquisition:** Workers must claim batches using `FOR UPDATE SKIP LOCKED` with a bounded lease (`status = 'PROCESSING'`, `locked_until = now() + interval '5 minutes'`) so stalled jobs from crashed workers can be safely reclaimed after lease expiry.
2. **End-to-End Idempotency:** Deduplicate mutations and jobs using a deterministic `idempotency_key` (`UNIQUE` constraint on `(scope, idempotency_key)`). Re-running a job or retrying a webhook must be a safe no-op if already completed.
3. **Bounded Retries & Dead-Letter Queue (DLQ):** Retry transient network/`5xx`/`429` errors using exponential backoff + full jitter (`base * 2^attempt + random_jitter`). Cap `max_attempts` (e.g., `3–5`), record `last_error`, and transition exhausted jobs to `FAILED` / `DEAD_LETTER` rather than looping infinitely.

## 3. Redis Caching & Rate-Limiting Discipline
1. **Cache-Aside with Stampede Protection:** Use explicit versioned keys (`tenant:{id}:resource:v1`) and bounded TTLs with random jitter (`±10%`) to prevent synchronized cache stampedes.
2. **Write Invalidation & Graceful Degradation:** Invalidate or update cache keys *after* the DB transaction commits. Wrap cache reads/writes in fast timeouts so Redis unavailability degrades gracefully to the database without crashing the API.
