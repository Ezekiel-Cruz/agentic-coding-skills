# Backend, Database, Workers, Security & Release (`backend-cloud/` — `/backend` & `/ship`)

A 5-part backend & release engineering suite distilled from the highest-starred backend, FastAPI, PostgreSQL, distributed resilience, AppSec, and CI/CD repositories on GitHub.

---

## Included Skills & Architecture Flow

```mermaid
flowchart LR
    A["1. backend-api-cloud<br/>(Handler -> Service -> Repo, FastAPI/Pydantic v2 & Cloud)"] --> B["2. database-postgres<br/>(Indexing, Single-Head Alembic, Cursor Pagination & RLS)"]
    B --> C["3. backend-workers-resilience<br/>(Transactional Outbox, Idempotency Leases, Workers & Redis)"]
    C --> D["4. backend-security-hardening<br/>(BOLA/IDOR, Webhooks, SSRF & OWASP Guards)"]
    D --> E["5. release-deploy (/ship)<br/>(CI/CD, Flags, Migration Order, Rollback & Live Verify)"]
```

| Order | Skill Folder | Upstream Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1** | [`backend-api-cloud`](./backend-api-cloud/SKILL.md) | `fastapi/fastapi` (~105k+ ⭐ `.agents/skills/fastapi`), `affaan-m/ECC` (`backend-patterns`, ~129k+ ⭐), `addyosmani/agent-skills`, `google/skills`, `cloudflare/skills` | Enforces **Handler $\rightarrow$ Service $\rightarrow$ Repository** separation, FastAPI `Annotated` dependencies + Pydantic v2 schemas, synchronous vs. async SQLAlchemy session fidelity, cross-layer contract sync, and unified Gemini SDK in **~31 lines**. |
| **2** | [`database-postgres`](./database-postgres/SKILL.md) | `supabase/agent-skills` (`supabase-postgres-best-practices`) & `microsoft/postgres-skills` | Distills 30+ reference files into the **9 critical SQL/Postgres rules**: FK indexing, `timestamptz`/`numeric`/`jsonb` types, single-head Alembic migrations, N+1 elimination, cursor pagination, no HTTP/SMTP inside DB transactions, `FOR UPDATE SKIP LOCKED`, and cached `(SELECT auth.uid())` RLS policies in **~31 lines**. |
| **3** | [`backend-workers-resilience`](./backend-workers-resilience/SKILL.md) | `wshobson/agents` (~40k+ ⭐ distributed systems & resilience), `affaan-m/ECC`, & `stripe/ai` | Compresses 500+ line distributed systems guides into **~30 lines**: **Transactional Outbox** (atomic DB state + outbox insert), **`FOR UPDATE SKIP LOCKED` + lease expiry (`locked_until`)**, `idempotency_key` deduplication, exponential backoff with jitter + DLQ, and Redis cache-aside stampede protection. |
| **4** | [`backend-security-hardening`](./backend-security-hardening/SKILL.md) | `addyosmani/agent-skills` (`security-and-hardening`), `trailofbits/skills` (~7k+ ⭐), `affaan-m/ECC` (`security-review`), `stripe/ai` | Prevents the #1 AI-generated backend vulnerabilities: **BOLA/IDOR** (scoping every query by principal/tenant), cryptographic webhook signature verification (`timingSafeEqual`), SSRF private-IP blocking, and LLM/auth rate-limiting in **~25 lines**. |
| **5** | [`release-deploy`](./release-deploy/SKILL.md) *(1-Word `/ship`)* | `addyosmani/agent-skills` (`ci-cd-and-automation`, `shipping-and-launch`) | Enforces shift-left CI/CD + OIDC auth, feature flags, safe Expand $\rightarrow$ Deploy $\rightarrow$ Contract migration ordering, `/health`+`/ready` checks, pre-armed rollback triggers, and live smoke verification in **~28 lines**. |
