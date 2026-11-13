# Agentic Coding Skills & Token-Efficiency Rules

Token-efficient engineering rules and **25 callable `/slash` workflows** (**6 One-Word Master Workflows** + **19 Specialized Sub-Skills**, ~300–380 tokens per skill) distilled from top-starred GitHub repositories.

---

## 1. Where Skills & Rules Live (Folder Map)

| Location | Purpose |
| :--- | :--- |
| [`skills/`](./skills/README.md) | Source of truth for all 5 categorized skill suites and `SKILL.md` files (tracked in Git). |
| [`GEMINI.md`](./GEMINI.md) & [`.agents/rules/token-efficiency.md`](./.agents/rules/token-efficiency.md) | Global & workspace coding rules (**Ponytail 7-Rung YAGNI Ladder**, quiet CLI flags, surgical reads). |
| `~/skills/` | Global installed skill suites created on your machine by the installer scripts. |
| `~/.gemini/config/skills/` & `~/.gemini/config/skills.json` | Global `/slash` command symlinks/copies registered so every project on your machine inherits them automatically. |
| `<project>/.agents/skills/` | Optional project-local links created when passing a repository path to the installer (git-ignored here via [`.gitignore`](./.gitignore)). |

---

## 2. How to Set Up

### Step 1: Clone the Repository
```sh
git clone https://github.com/Ezekiel-Cruz/agentic-coding-skills.git
cd agentic-coding-skills
```

### Step 2: Install Globally on Your Machine
Run once to install `~/skills/`, `~/.gemini/config/GEMINI.md`, `~/.gemini/config/skills.json`, and all 25 `/slash` workflows into `~/.gemini/config/skills/`:

- **macOS / Linux:**
  ```sh
  sh install-skills.sh
  ```
- **Windows PowerShell:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\install-skills.ps1
  ```

### Step 3 (Optional): Link Into a Specific Project Repository
Pass any project path to also populate `<repo>/.agents/skills/` for project-scoped discovery:

- **macOS / Linux:**
  ```sh
  sh install-skills.sh /path/to/your-project
  ```
- **Windows PowerShell:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\install-skills.ps1 -ProjectPath C:\path\to\your-project
  ```

### Step 4: Verify Installation
Open any project in your AI IDE/CLI and type `/architect`, `/design`, `/backend`, `/qa`, `/quality`, or `/git` (or check `ls ~/.gemini/config/skills`).

---

## 3. Included Skills & Slash Commands (25 Total)

### 6 One-Word Master Workflows
| Command | Skill Suite | Short Description |
| :--- | :--- | :--- |
| **`/architect`** | [`skills/architecture-planning/`](./skills/architecture-planning/SKILL.md) | Audits codebase structure, anchors the AI mental model & subagent checkpoints, grills requirements into a seam spec, and creates 3-tier task plans. |
| **`/design`** | [`skills/ui-ux-design/`](./skills/ui-ux-design/SKILL.md) | Designs and audits Apple-grade UIs across 2-layer CSS tokens, Cupertino HIG & Liquid Glass, iOS mobile-responsive safe areas/bottom sheets, and spring motion. |
| **`/backend`** | [`skills/backend-cloud/`](./skills/backend-cloud/SKILL.md) | Builds and audits server features across layered APIs (`Handler -> Service -> Repo`), PostgreSQL/Alembic tuning, outbox workers/caching, and BOLA/webhook security. |
| **`/qa`** | [`skills/qa-debugging/`](./skills/qa-debugging/SKILL.md) | Runs 4-phase root-cause debugging, seam-first TDD (anti-mocking theater), property/Playwright E2E tests, pre-commit/SonarQube gates, and unbiased subagent verification. |
| **`/quality`** | [`skills/code-quality/`](./skills/code-quality/SKILL.md) | Enforces Karpathy's 4 Laws & Ponytail 7-Rung YAGNI, O(n) algorithmic simplification, 5-axis diff review with zero sycophancy, and safe Git sync. |
| **`/git`** | [`skills/code-quality/git-sync-conflicts/`](./skills/code-quality/git-sync-conflicts/SKILL.md) | Safely pulls/fetches with dirty-worktree protection, resolves merge/rebase conflicts by reading both histories, and passes pre-push gates before pushing. |

### 19 Specialized Sub-Skill Commands

- **Architecture & Planning (`/architect`)**
  - `/codebase-audit-architecture` — Map-first repo discovery (98% token savings), Ousterhout's Deletion Test for shallow modules, C4 Mermaid diagram, and bottleneck table.
  - `/workflow-architecture-context` — `<60-line` data-flow/boundary anchor + plan traceability ledger + 3 zero-bias subagent checkpoints (`research`, QA verifier, `browser`).
  - `/grill-and-spec` — Checks repo manifests/docs first, asks 1–3 prerequisite questions per round, and outputs a `<120-line` seam-first spec + 3-line ADR.
  - `/task-breakdown-plan` — 3-tier task sizing (`<3` files inline, `3–7` vertical slices, `8+` dedicated plan) with an explicit verification command per slice.
- **UI/UX Design (`/design`)**
  - `/apple-ui` *(Main)* — Cupertino 4-level Light/Dark surfaces, iOS inset grouped lists, restrained Liquid Glass on floating chrome only, concentric radii, and fluid `clamp()` typography.
  - `/apple-mobile-responsive` *(Mobile)* — `100dvh` viewport stability, Dynamic Island/Home Indicator `env(safe-area-inset-*)`, `>= 16px` mobile inputs, bottom tab bars/bottom sheets, and `>= 44x44px` hit targets.
  - `/apple-motion-polish` — Apple sheet/spring easing curves, trigger-anchored `transform-origin`, `:active` tactile press, `scroll-snap` / `overscroll-behavior`, and `prefers-reduced-motion`.
  - `/ui-ux-audit-tokens` — 2-layer Primitive $\rightarrow$ Semantic CSS tokens, compound components over boolean prop bloat, 4 mandatory UI states, and WCAG + mobile readiness audit.
- **Backend & Cloud (`/backend`)**
  - `/backend-api-cloud` — `Handler -> Service -> Repository` layering, FastAPI `Annotated`/Pydantic v2 contracts, sync SQLAlchemy fidelity, outbound timeouts, Cloud Run statelessness, and `google-genai`.
  - `/database-postgres` — FK/filter indexing, strict Postgres types & single-head Alembic migrations, N+1 elimination, keyset cursor pagination, short transactions, and cached RLS policies.
  - `/backend-workers-resilience` — Atomic Transactional Outbox writes, `FOR UPDATE SKIP LOCKED` lease locking, `idempotency_key` deduplication, jittered exponential backoff + DLQ, and Redis cache-aside fallback.
  - `/backend-security-hardening` — BOLA/IDOR principal scoping on every query, cryptographic webhook HMAC verification (`timingSafeEqual`), SSRF private-IP blocking, and rate/cost limits.
- **QA & Debugging (`/qa`)**
  - `/precommit-sonarqube-gate` — Python (`ruff`, `uv`, `pytest >=80%`) and Next.js/TS (`eslint`, `prettier`, `tsc`, `vitest`, `build`) pre-commit/pre-push checks (`gitleaks`, `trivy`) + SonarQube Clean-As-You-Code & reachability verification.
  - `/tdd-testing-anti-patterns` — Seam-first Red-Green-Refactor, bans "mocking theater" & test-only prod hooks, enforces schema-validated mocks, condition-based waiting, and `git diff` branch audits.
  - `/systematic-debugging` — 4-phase root-cause loop (`Reproduce -> Trace Contract -> Seam Test -> Rule of 3 Hard Stop`), Defense-in-Depth layer validation, and disposable test DB checks.
  - `/webapp-qa-testing` — Playwright reconnaissance-first E2E (`getByRole`, zero `waitForTimeout()`), property-based testing (`hypothesis`/`fast-check`), memory-safe Vitest execution, and 80-line CI failure tailing.
- **Code Quality & Git (`/quality` & `/git`)**
  - `/ponytail` — Karpathy's 4 Coding Laws + Ponytail 7-Rung YAGNI Decision Ladder to eliminate speculative bloat while keeping trust-boundary validation, security, and type safety.
  - `/code-simplify` — Replaces O(n²) loops with `Map`/`Set`, enforces `Readonly<T>`, checks Chesterton's Fence (`git log -S`), and flattens nesting to Cognitive Complexity <= 15.
  - `/code-review-standards` — 5-axis diff review (`Correctness -> Security -> O(n) -> Architecture -> Readability`) tagged `[CRITICAL]`/`[REQUIRED]`/`[OPTIONAL]`, plus zero-sycophancy review handling.
  - `/git-sync-conflicts` *(alias for `/git`)* — Same Git sync, history-first conflict resolution, and pre-push gate skill accessible under its full sub-skill name.

---

## 4. Detailed Architecture & Upstream Credits

See [`skills/README.md`](./skills/README.md) and each suite's `README.md` (`skills/*/README.md`) for architecture Mermaid flows and upstream GitHub repository attributions.
