# Shared Agentic Coding Skill Sets & Task Workflows

Organized into **7 One-Word Master Slash Commands** (`/architect`, `/design`, `/backend`, `/qa`, `/quality`, `/git`, `/ship`) across **5 Skill Set Folders** and **21 Specialized Sub-Skills** (**28 callable `/slash` links total**). Every project on your machine automatically inherits these via `~/skills/`, `~/.gemini/config/skills/`, and `~/.gemini/config/skills.json`.

---

## 1. Where Skills Are Installed & How to Set Up

1. **Clone & Run Global Installer** (writes skills to `~/skills/`, rules to `~/.gemini/config/GEMINI.md`, and slash links to `~/.gemini/config/skills/`):
   - **macOS / Linux:** `sh install-skills.sh` *(or `sh install-skills.sh /path/to/project` to also link into `<project>/.agents/skills/`)*
   - **Windows PowerShell:** `powershell -ExecutionPolicy Bypass -File .\install-skills.ps1` *(or append `-ProjectPath C:\path\to\project`)*
2. **Trigger Any Skill in Chat:**
   - **1-Word Master Slash Command:** `/architect`, `/design`, `/backend`, `/qa`, `/quality`, `/git`, or `/ship`.
   - **Specific Sub-Skill Slash Command:** Any sub-skill below (e.g., `/apple-ui`, `/apple-mobile-responsive`, `/backend-workers-resilience`, `/tdd-testing-anti-patterns`, `/precommit-sonarqube-gate`).
   - **Natural Language:** Ask normally—the semantic router loads only the matching `SKILL.md` (~300–380 tokens each).

```mermaid
flowchart TD
    U["User Prompt or 1-Word /command"] --> M1["/architect<br/>(architecture-planning/)"]
    U --> M2["/design<br/>(ui-ux-design/)"]
    U --> M3["/backend & /ship<br/>(backend-cloud/)"]
    U --> M4["/qa<br/>(qa-debugging/)"]
    U --> M5["/quality & /git<br/>(code-quality/)"]

    M1 --> S1["/codebase-audit-architecture<br/>/workflow-architecture-context<br/>/grill-and-spec<br/>/task-breakdown-plan"]
    M2 --> S2["/ui-ux-pro-max<br/>/ui-ux-audit-tokens<br/>/apple-ui<br/>/apple-mobile-responsive<br/>/apple-motion-polish"]
    M3 --> S3["/backend-api-cloud<br/>/database-postgres<br/>/backend-workers-resilience<br/>/backend-security-hardening<br/>/ship & /release-deploy"]
    M4 --> S4["/systematic-debugging<br/>/tdd-testing-anti-patterns<br/>/webapp-qa-testing<br/>/precommit-sonarqube-gate<br/>+ Unbiased QA Subagent Gate"]
    M5 --> S5["/ponytail<br/>/code-simplify<br/>/code-review-standards<br/>/git & /git-sync-conflicts<br/>/git-commit-message"]
```

---

## 2. Complete Directory & Workflow Map

| 1-Word Master Command | Skill Set Folder | Specialized Sub-Skills (`/<sub-skill>`) | Upstream GitHub Sources | Core Workflow Pipeline |
| :--- | :--- | :--- | :--- | :--- |
| **`/architect`** | **[`architecture-planning/`](./architecture-planning/SKILL.md)**<br/>*([Docs](./architecture-planning/README.md))* | • [`/codebase-audit-architecture`](./architecture-planning/codebase-audit-architecture/SKILL.md)<br/>• [`/workflow-architecture-context`](./architecture-planning/workflow-architecture-context/SKILL.md)<br/>• [`/grill-and-spec`](./architecture-planning/grill-and-spec/SKILL.md)<br/>• [`/task-breakdown-plan`](./architecture-planning/task-breakdown-plan/SKILL.md) | `mattpocock/skills` (`improve-codebase-architecture`, `codebase-design`, `domain-modeling`, `grill-with-docs`, `grilling`, `to-spec`, `to-tickets`, `prototype`, `setup-ts-deep-modules`, `ask-matt`), `obra/superpowers`, `matklad`, `muratcankoylan`, `addyosmani/agent-skills` | **1. Audit Structure & Design It Twice** $\rightarrow$ **2. Anchor Model, Phase Context & Spikes** $\rightarrow$ **3. Grill, Domain Model & Seam Spec** $\rightarrow$ **4. Tracer-Bullet / Expand–Contract Plan** |
| **`/design`** | **[`ui-ux-design/`](./ui-ux-design/SKILL.md)**<br/>*([Docs](./ui-ux-design/README.md))* | • [`/ui-ux-pro-max`](./ui-ux-design/ui-ux-pro-max/SKILL.md) *(Pro Craft)*<br/>• [`/apple-ui`](./ui-ux-design/apple-ui/SKILL.md) *(Main)*<br/>• [`/apple-mobile-responsive`](./ui-ux-design/apple-mobile-responsive/SKILL.md) *(Mobile)*<br/>• [`/apple-motion-polish`](./ui-ux-design/apple-motion-polish/SKILL.md)<br/>• [`/ui-ux-audit-tokens`](./ui-ux-design/ui-ux-audit-tokens/SKILL.md) | `nextlevelbuilder/ui-ux-pro-max-skill`, `naplesblue/apple-design-skill`, `dickwu/apple-design-skill`, `wondelai/skills` (`ios-hig-design`), `wshobson/agents` (`ios`), `emilkowalski/skills` (`apple-design`, `vaul`), `vercel-labs/agent-skills` | **1. Pro Max Direction & Craft** $\rightarrow$ **2. Design Tokens & 4 States** $\rightarrow$ **3. Apple HIG & Liquid Glass** $\rightarrow$ **4. iOS Safe Areas & Bottom Sheets** $\rightarrow$ **5. Spring Motion** |
| **`/backend`** & **`/ship`** | **[`backend-cloud/`](./backend-cloud/SKILL.md)**<br/>*([Docs](./backend-cloud/README.md))* | • [`/backend-api-cloud`](./backend-cloud/backend-api-cloud/SKILL.md)<br/>• [`/database-postgres`](./backend-cloud/database-postgres/SKILL.md)<br/>• [`/backend-workers-resilience`](./backend-cloud/backend-workers-resilience/SKILL.md)<br/>• [`/backend-security-hardening`](./backend-cloud/backend-security-hardening/SKILL.md)<br/>• [`/ship`](./backend-cloud/release-deploy/SKILL.md) & [`/release-deploy`](./backend-cloud/release-deploy/SKILL.md) *(CI/CD & Rollout)* | `fastapi/fastapi` (`.agents/skills/fastapi`), `wshobson/agents`, `affaan-m/ECC`, `supabase/agent-skills`, `microsoft/postgres-skills`, `addyosmani/agent-skills`, `trailofbits/skills`, `google/skills`, `stripe/ai` | **1. Layered API** (`Handler -> Service -> Repo`, FastAPI/Pydantic v2, `google-genai`) $\rightarrow$ **2. Postgres & Alembic** (FK indexes, single-head migrations, short txns) $\rightarrow$ **3. Workers & Caching** (Transactional Outbox, `SKIP LOCKED` leases, Redis jitter) $\rightarrow$ **4. Security** (BOLA, HMAC webhooks, SSRF) $\rightarrow$ **5. CI/CD & Rollout (`/ship`)** |
| **`/qa`** | **[`qa-debugging/`](./qa-debugging/SKILL.md)**<br/>*([Docs](./qa-debugging/README.md))* | • [`/precommit-sonarqube-gate`](./qa-debugging/precommit-sonarqube-gate/SKILL.md) *(Primary Gate)*<br/>• [`/tdd-testing-anti-patterns`](./qa-debugging/tdd-testing-anti-patterns/SKILL.md) *(TDD & Anti-Mock)*<br/>• [`/systematic-debugging`](./qa-debugging/systematic-debugging/SKILL.md)<br/>• [`/webapp-qa-testing`](./qa-debugging/webapp-qa-testing/SKILL.md) | `SonarSource/sonarqube-cli`, `cloudflare/security-audit-skill`, `obra/superpowers` (`test-driven-development`, `testing-anti-patterns`, `condition-based-waiting`, `defense-in-depth`), `mattpocock/skills` (`diagnosing-bugs`, `tdd`), `anthropics/skills`, `testdino-hq/playwright-skill`, `petrkindlmann/qa-skills`, `openai/skills` | **1. `<5s` Loop, Minimize & Defense-in-Depth** $\rightarrow$ **2. Vertical Seam TDD & Anti-Tautology** $\rightarrow$ **3. Property & Playwright E2E Tests** $\rightarrow$ **4. Pre-Commit & SonarQube Gate** $\rightarrow$ **5. Unbiased QA Subagent** |
| **`/quality`** & **`/git`** | **[`code-quality/`](./code-quality/SKILL.md)**<br/>*([Docs](./code-quality/README.md))* | • [`/ponytail`](./code-quality/ponytail/SKILL.md) *(Primary Standard)*<br/>• [`/code-review-standards`](./code-quality/code-review-standards/SKILL.md)<br/>• [`/code-simplify`](./code-quality/code-simplify/SKILL.md)<br/>• [`/git`](./code-quality/git-sync-conflicts/SKILL.md) & [`/git-sync-conflicts`](./code-quality/git-sync-conflicts/SKILL.md) *(Pull, Merge Conflicts & Push)*<br/>• [`/git-commit-message`](./code-quality/git-commit-message/SKILL.md) *(Commit Anatomy & Push Tracking)* | `DietrichGebert/ponytail` v5 (`ponytail`, `ponytail-debt`, `ponytail-audit`, `ponytail-review`), `forrestchang/andrej-karpathy-skills`, `addyosmani/agent-skills`, `obra/superpowers`, `mattpocock/skills` (`code-review`, `retro`, `pr`), `aihero`, `getsentry/skills`, `affaan-m/ECC` | **1. Karpathy + Ponytail v5 (`lite|full|ultra` & `shortcut:` Debt)** $\rightarrow$ **2. $O(n)$ & Split-by-Job** $\rightarrow$ **3. Load-Calibrated `Spec` vs `Standards` Review** $\rightarrow$ **4. Atomic Commits, Tracked Push, Conflicts & PR Merge Danger (`/git`)** |
