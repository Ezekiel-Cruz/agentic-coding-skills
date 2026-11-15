---
name: database-postgres
description: >-
  Design PostgreSQL, Supabase, BigQuery & SQLAlchemy/Alembic schemas,
  single-head zero-downtime migrations, FK/filter indexes, cursor pagination, N+1 fixes, and RLS policies.
---

# Database, Migration & PostgreSQL Optimization Skill

*Index every filter, bound every read, keep transactions short, and maintain a single migration head.*

## 1. Schema & Zero-Downtime Migrations
1. **Index Foreign Keys & Filters:** Postgres does **not** auto-index FKs—add explicit B-tree/composite/partial indexes matching `WHERE`, `JOIN`, and `ORDER BY` predicates.
2. **Strict Column Types:** Use `timestamptz` (never bare `timestamp`), `bigint` or `uuid` (v7 for B-tree locality), `numeric` for money/scores (never `float`), and `jsonb` (never `json`).
3. **Single-Head Expand-Contract Migrations & Safe Backfills:** Use `CREATE INDEX CONCURRENTLY`; add nullable -> batch backfill -> add `NOT NULL`. Keep **one Alembic head** (`alembic heads`), never edit migrations already applied to shared `dev`/`main` DBs (write forward fixes), and separate seed/backfills from schema DDL. Execute prod backfills via resumable cursor batches (`LIMIT`, throttle sleep, `--dry-run` summary, idempotent re-run) so locks and replication stay flat.

## 2. Query Performance & Transactions
1. **Kill N+1s:** Batch with `selectinload`/`joinedload` or `WHERE id = ANY($1)` instead of per-row queries in loops.
2. **Bounded Keyset Pagination:** Require explicit `LIMIT`; prefer cursor queries (`WHERE (created_at, id) < ($1, $2) ORDER BY created_at DESC, id DESC LIMIT $3`) over deep `OFFSET` scans.
3. **Short Atomic Transactions:** Wrap multi-write invariants in one transaction, **never running external HTTP, SMTP, or LLM calls inside open DB txns** (locks rows/exhausts pools). Claim concurrent jobs via `FOR UPDATE SKIP LOCKED` ([`backend-workers-resilience`](../backend-workers-resilience/SKILL.md)).

## 3. SQL Safety & Row-Level Security (RLS)
1. **Parameterized SQL Only:** Zero string interpolation in queries.
2. **RLS Hygiene:** Enable RLS on multi-tenant/Supabase public tables, wrap `auth.uid()` in `(SELECT auth.uid())` for per-query caching, and default DB functions to `SECURITY INVOKER`.
