---
name: database-postgres
description: >-
  PostgreSQL, Supabase, BigQuery, SQLAlchemy/Alembic migration safety, and SQL
  schema/query optimization rules (distilled from supabase/agent-skills
  supabase-postgres-best-practices and microsoft/postgres-skills). Activate when
  designing database schemas, writing migrations, tuning SQL/ORM queries, or
  configuring Row-Level Security (RLS).
---

# Database, Migration & PostgreSQL Optimization Skill

*Index every filter, bound every read, keep transactions short, and maintain a single migration head.*

## 1. Schema & Alembic Migration Discipline (`supabase-postgres-best-practices`)
1. **Index Foreign Keys & Filter Columns:** Postgres does **not** auto-index foreign keys. Explicitly index every FK and column used in `WHERE`, `JOIN`, or `ORDER BY` (use composite/partial indexes matching query predicates).
2. **Strict Data Types:** Use `timestamptz` (never `timestamp` without time zone), `bigint` or `uuid` (v7 preferred for B-tree locality) for IDs, `numeric` for money/scores (never `float`), and `jsonb` (never `json`).
3. **Zero-Downtime & Single-Head Migrations:**
   - Expand-and-contract in production (`CREATE INDEX CONCURRENTLY`, add nullable column -> backfill in batches -> add `NOT NULL` constraint).
   - Maintain a **single Alembic migration head** (`alembic heads`); never edit migrations already applied to shared `dev`/`main` databases—write a forward corrective migration instead, and keep seed/backfill scripts separate from schema DDL.

## 2. Query Performance & Concurrency
1. **Eliminate N+1 Queries:** Use `selectinload`/`joinedload` or batch reads (`WHERE id = ANY($1)`) instead of querying inside loops.
2. **Cursor Pagination Over `OFFSET`:** Every list query must enforce a bounded `LIMIT`. Use keyset/cursor pagination (`WHERE (created_at, id) < ($1, $2) ORDER BY created_at DESC, id DESC LIMIT $3`) instead of deep `OFFSET` scans.
3. **Short Atomic Transactions:** Wrap multi-write invariants in a transaction, but **never execute external HTTP, SMTP, or LLM calls inside an open DB transaction** (causes connection pool exhaustion and row lock contention).
4. **Safe Concurrent Queue Locking:** Use `FOR UPDATE SKIP LOCKED` when workers claim pending jobs or rows concurrently.

## 3. Database Security & RLS (`microsoft/postgres-skills`)
1. **Parameterized Queries Only:** Never interpolate strings into SQL.
2. **Row-Level Security (RLS):** In Supabase/multi-tenant Postgres, enable RLS on all public tables, wrap `auth.uid()` in `(SELECT auth.uid())` so Postgres caches it per query instead of re-evaluating per row, and default functions to `SECURITY INVOKER`.
