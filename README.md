# Agentic Coding Skills & Token-Efficiency Rules

Token-efficient engineering rules and **40 modular skills** (**10 One-Word Commands** + **30 Additional Sub-Skills**, plus `4` symlink aliases = **44 `/slash` links**, ~450–690 tokens typical) distilled from top-starred GitHub repositories.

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
Run once to install `~/skills/`, `~/.gemini/config/GEMINI.md`, `~/.gemini/config/skills.json`, and all 40 skills (`44` `/slash` links) into `~/.gemini/config/skills/`:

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
Open any project in your AI IDE/CLI and type `/architect`, `/design`, `/backend`, `/qa`, `/security`, `/quality`, `/git`, `/ship`, `/audit`, or `/debug` (or check `ls ~/.gemini/config/skills`).

---

## 3. Included Skills & Slash Commands (40 Unique Skills; 44 Links)

### 10 One-Word Master Workflows
| Command | Skill Suite | Short Description |
| :--- | :--- | :--- |
| **`/architect`** | [`skills/architecture-planning/`](./skills/architecture-planning/SKILL.md) | Audits codebase structure (Deep vs. Shallow, Design It Twice), anchors phase/spike context & subagent checkpoints, runs active domain modeling + seam specs, red-teams Tier 2/3 specs via adversarial design review, plans tracer-bullet/expand-contract tasks, and delegates large parallel gather/slice workers to synthesize at the Head AI. |
| **`/design`** | [`skills/ui-ux-design/`](./skills/ui-ux-design/SKILL.md) | Designs and audits Apple-grade UIs combining UI/UX Pro Max craft & live review, 2-layer CSS tokens, Cupertino HIG & Liquid Glass, iOS mobile safe areas/bottom sheets, and spring motion. |
| **`/backend`** | [`skills/backend-cloud/`](./skills/backend-cloud/SKILL.md) | Builds and audits server features across layered APIs (`Handler -> Service -> Repo`), PostgreSQL/Alembic tuning, outbox workers/caching, BOLA/webhook security, and hardened multi-stage Docker/Compose setups. |
| **`/qa`** | [`skills/qa-debugging/`](./skills/qa-debugging/SKILL.md) | Enforces `<5s` red-capable repro loops + `<REDACTED>` secrets, vertical seam TDD (zero mocking/tautology), property/contract/a11y/Playwright E2E tests, `<60s` smoke & `k6` load SLOs, dependency & security audits, pre-commit/SonarQube gates, and unbiased QA verification. |
| **`/security`** | [`skills/qa-debugging/security-audit/`](./skills/qa-debugging/security-audit/SKILL.md) | Runs guidance/diff security audits with sandboxed repro safety, entry-point + centralized auth middleware mapping, 4-gate refutation triage, and OWASP 2025 + LLM/MCP/CI security checks. |
| **`/quality`** | [`skills/code-quality/`](./skills/code-quality/SKILL.md) | Enforces Karpathy's 4 Laws & Ponytail 7-Rung YAGNI, O(n) simplification, Two-Axis `Spec` vs `Standards` review + Fowler smells, and safe Git sync/PR summaries. |
| **`/git`** | [`skills/code-quality/git-sync-conflicts/`](./skills/code-quality/git-sync-conflicts/SKILL.md) | Safely pulls/fetches with dirty-worktree protection, resolves merge/rebase conflicts by reading both histories, formats Evidence/Merge-Danger PR bodies, and verifies pre-push gates. |
| **`/ship`** | [`skills/backend-cloud/release-deploy/`](./skills/backend-cloud/release-deploy/SKILL.md) | Sets up fast-before-slow CI/CD workflows (OIDC, pinned SHAs), enforces feature flags + Expand $\rightarrow$ Deploy $\rightarrow$ Contract migration ordering, prepares staged rollouts & rollback triggers, and runs post-deploy health/log checks. |
| **`/audit`** | [`skills/qa-debugging/audit/`](./skills/qa-debugging/audit/SKILL.md) | Runs evidence-backed full-repo & production-readiness audits routing across existing specialists + checking observability, durability/recovery, DX, `file:line` integrity, and `Go \| Conditional Go \| No-Go` scorecards. |
| **`/debug`** | [`skills/qa-debugging/systematic-debugging/`](./skills/qa-debugging/systematic-debugging/SKILL.md) | Enforces pre-restart evidence capture, backward root-cause tracing, `<5s` repro loops, `3–5` ranked hypotheses, Defense-in-Depth, and Rule of 3 + retry-loop stops. |

### 30 Specialized Sub-Skills (plus 4 1-word symlink aliases)

- **Architecture & Planning (`/architect`)**
  - `/codebase-audit-architecture` — Map-first discovery (98% token savings), Deletion & Seam Tests (*2+ adapters = real seam*), 4-tier dependency deepening, entry-point boundaries, and *Design It Twice* comparisons.
  - `/codebase-grounding` — Read-only `How` (runtime flow `file:line`), `Why` (`git log`/ADR intent), `Recall` (interrupted session state recovery), and `<20`-line `Teach` capsules before editing unfamiliar code.
  - `/workflow-architecture-context` — `<60-line` data-flow/boundary anchor, phase-boundary hygiene (`Continue -> /clear -> Subagent pointers -> /compact`), throwaway spike protocol, and 3 zero-bias subagent checkpoints.
  - `/grill-and-spec` — Fact-lookup first, active `GLOSSARY.md`/`GLOSSARY-MAP.md` challenge, 1–3 prerequisite questions per round, and `<120-line` seam-first spec + qualified ADR gate.
  - `/architecture-critic` — Fresh-context adversarial critic for Tier 2/3 specs & ADRs using concrete failure scenarios across SPOFs/cascades, `10x` cliffs, one-way doors, and YAGNI cuts before task slicing.
  - `/task-breakdown-plan` — 3-tier task sizing (`<3` files inline, `3–7` vertical tracer-bullet slices or *Expand–Contract* for wide refactors, `8+` dedicated plan) with verification per slice.
  - `/subagent-delegation` — Dispatches parallel read-only `research` gatherers or write-isolated `self` small-task workers on Tier 2/3 tasks (or routes `run_workflow` / `/teamwork`), keeping `<=25`-line synthesis & final checks with the Head AI.
  - `/icm-workspace` — Folder-driven agent workspaces (`RinDig/icm-architect` ICM: numbered stages, `CONTEXT.md`, stateless Walk Test) for pipelines, knowledge hubs, or docs vaults (never app `src/` trees).
- **UI/UX Design (`/design`)**
  - `/ui-ux-pro-max` *(Pro Craft)* — Design-plan dials (`variance`/`density`), zero-emoji SVG icon rules, `60–75ch`/wrap/RTL rules, form blur/summary/IME `isComposing` safety, `CLS < 0.1`, accessible charts, state priority, and live browser audit across `375 / 768 / 1024 / 1440px`.
  - `/apple-ui` *(Main)* — Cupertino 4-level Light/Dark surfaces, iOS inset grouped lists, restrained Liquid Glass on floating chrome only, concentric radii, and fluid `clamp()` typography.
  - `/apple-mobile-responsive` *(Mobile)* — `100dvh` viewport stability, Dynamic Island/Home Indicator `env(safe-area-inset-*)`, `>= 16px` mobile inputs, bottom tab bars/bottom sheets, and `>= 44x44px` hit targets.
  - `/apple-motion-polish` — Apple sheet/spring easing curves, trigger-anchored `transform-origin`, `:active` tactile press, `scroll-snap` / `overscroll-behavior`, and `prefers-reduced-motion`.
  - `/ui-ux-audit-tokens` — 2-layer Primitive $\rightarrow$ Semantic CSS tokens, compound components over boolean prop bloat, 4 mandatory UI states, and WCAG + mobile readiness audit.
- **Backend & Cloud (`/backend`)**
  - `/backend-api-cloud` — `Handler -> Service -> Repository` layering, FastAPI `Annotated`/Pydantic v2 contracts, sync SQLAlchemy fidelity, outbound timeouts, Cloud Run statelessness, and `google-genai`.
  - `/database-postgres` — FK/filter indexing, strict Postgres types & single-head Alembic migrations, N+1 elimination, keyset cursor pagination, short transactions, and cached RLS policies.
  - `/backend-workers-resilience` — Atomic Transactional Outbox writes, `FOR UPDATE SKIP LOCKED` lease locking, `idempotency_key` deduplication, jittered exponential backoff + DLQ, and Redis cache-aside fallback.
  - `/backend-security-hardening` — BOLA/IDOR principal scoping, mass-assignment allowlists, JWT/session revocation, cryptographic webhook HMAC verification (`timingSafeEqual`), SSRF private-IP blocking, and LLM untrusted-output isolation.
  - `/docker-containers` — `.dockerignore`, pinned multi-stage BuildKit images (`--mount=type=secret`), non-root `USER`, `exec`-form `CMD`, `--cap-drop=ALL`, `$PORT` + `HEALTHCHECK`, health-gated `compose.yaml`, and `trivy image` / `--tail 80` triage.
  - `/release-deploy` *(alias for `/ship`)* — Same shift-left CI/CD, feature-flag & migration sequencing, staged rollout/rollback triggers, and post-deploy live verification skill.
- **QA & Debugging (`/qa`)**
  - `/precommit-sonarqube-gate` — Python (`ruff`, `uv`, `pytest >=80%`) and Next.js/TS (`eslint`, `prettier`, `tsc`, `vitest`, `build`) pre-commit/pre-push checks (`gitleaks`, `trivy`) + SonarQube Clean-As-You-Code & reachability verification.
  - `/tdd-testing-anti-patterns` — Vertical-slice TDD at pre-agreed seams, bans mocking theater, side-channel DB reads, tautological assertions & test-only prod hooks; enforces SDK boundary mocks & condition-based waiting.
  - `/systematic-debugging` *(alias for `/debug`)* — Pre-restart evidence capture, `<5s` red repro loop + flake amplification, backward root-cause tracing, `3–5` ranked hypotheses, Defense-in-Depth, and Rule of 3 + retry-loop hard stop.
  - `/webapp-qa-testing` — Playwright reconnaissance-first E2E (`getByRole`, `@axe-core/playwright` WCAG A/AA, zero `waitForTimeout()`), OpenAPI/Pact contract & `Promise.all` race tests, property-based testing (`hypothesis`/`fast-check`), memory-safe Vitest execution, and 80-line CI failure tailing.
  - `/browser-devtools` — Live Chrome DevTools diagnostics (`ChromeDevTools/chrome-devtools-mcp` + installed `chrome-devtools-plugin` routing): snapshot-first `uid` flow, `filePath`/paginated captures, `get_css_styles`, console/network/cookie/LCP/memory triage.
  - `/load-smoke-testing` — `<60s` non-destructive smoke gates, 6 `k6` profiles (`Smoke | Average | Stress | Spike | Soak | Breakpoint`), `ramping-arrival-rate` open-model throughput, per-tag SLO thresholds, and non-prod target safety.
  - `/dependency-audit` — Ecosystem CVE (`npm audit`/`pip-audit`/`govulncheck`) + `trivy` scans, pinned lockfile hygiene, deprecation/compatibility checks, unused `<50`-line trimming, and batched upgrade smoke tests.
  - `/pii-secret-scan` — `gitleaks` + `trivy` secret scans, `NEXT_PUBLIC_*`/client-bundle leak guards, synthetic `@example.com` fixtures, `<REDACTED>` log/DTO allowlists, and immediate key rotation + `git filter-repo` remediation.
  - `/security-audit` *(alias for `/security`)* — Refutation-first OWASP 2025 + LLM/MCP/CI security audit, entry-point & middleware map, and sandboxed repro safety.
- **Code Quality & Git (`/quality` & `/git`)**
  - `/ponytail` — Karpathy's 4 Laws, Ponytail v5 (`lite|full|ultra`), house-component-over-native ladder, complete caller/test scope, `shortcut:` debt ledger (`git grep`), and lean bloat audit.
  - `/code-simplify` — Replaces O(n²) loops with `Map`/`Set`, enforces `Readonly<T>`, checks Chesterton's Fence (`git log -S`), splits only by job (never line count), and keeps Cognitive Complexity <= 15.
  - `/no-comments` — Diff-scoped pruning of AI narrator comments and commented-out dead code while preserving public docstrings, `shortcut:` debt markers, and proven *why* constraint invariants.
  - `/code-review-standards` — Two-axis review (`Spec` vs `Standards`), load-calibrated concrete checks (no vague worries), Fowler code smell baseline, mechanical-check promotion, and zero-sycophancy handling.
  - `/git-sync-conflicts` *(alias for `/git`)* — Same Git sync, history-first conflict resolution, pre-push gate, and Evidence/Merge-Danger PR summary skill.
  - `/git-commit-message` — Atomic dirty-worktree splitting, repo-matched Conventional Commits (`<= 72`-char subject + Why/What/Impact body + trailers), honest verification claims, pre-push commit manifest, and Keep-a-Changelog tracking.

---

## 4. Detailed Architecture & Upstream Credits

See [`skills/README.md`](./skills/README.md) and each suite's `README.md` (`skills/*/README.md`) for architecture Mermaid flows and upstream GitHub repository attributions.
