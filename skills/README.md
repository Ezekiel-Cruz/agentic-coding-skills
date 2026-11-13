# Shared Agentic Coding Skill Sets & Task Workflows

Organized into **6 One-Word Master Slash Commands** (`/architect`, `/design`, `/backend`, `/qa`, `/quality`, `/git`) across **5 Skill Set Folders** and **19 Specialized Sub-Skills** (25 callable skill workflows total). Every project on your machine automatically inherits these via `~/skills`, `~/.gemini/config/skills/`, and `~/.gemini/config/skills.json`.

---

## 1. How to Call Any Task Workflow or Sub-Skill

You can trigger any workflow in two ways:
1. **1-Word Master Slash Command in Chat:** Type **`/architect`**, **`/design`**, **`/backend`**, **`/qa`**, **`/quality`**, or **`/git`** (or any specific sub-skill like `/apple-ui`, `/apple-mobile-responsive`, `/tdd-testing-anti-patterns`, or `/precommit-sonarqube-gate`).
2. **Natural Language:** Ask for the task normally—the agent's semantic router automatically activates the matching `SKILL.md` (~300–380 tokens each).

```mermaid
flowchart TD
    U["User Prompt or 1-Word /command"] --> M1["/architect<br/>(architecture-planning/)"]
    U --> M2["/design<br/>(ui-ux-design/)"]
    U --> M3["/backend<br/>(backend-cloud/)"]
    U --> M4["/qa<br/>(qa-debugging/)"]
    U --> M5["/quality & /git<br/>(code-quality/)"]

    M1 --> S1["/codebase-audit-architecture<br/>/workflow-architecture-context<br/>/grill-and-spec<br/>/task-breakdown-plan"]
    M2 --> S2["/ui-ux-audit-tokens<br/>/apple-ui<br/>/apple-mobile-responsive<br/>/apple-motion-polish"]
    M3 --> S3["/backend-api-cloud<br/>/database-postgres<br/>/backend-workers-resilience<br/>/backend-security-hardening"]
    M4 --> S4["/systematic-debugging<br/>/tdd-testing-anti-patterns<br/>/webapp-qa-testing<br/>/precommit-sonarqube-gate<br/>+ Unbiased QA Subagent Gate"]
    M5 --> S5["/ponytail<br/>/code-simplify<br/>/code-review-standards<br/>/git (Pull, Merge Conflicts & Push)"]
```

---

## 2. Complete Directory & Workflow Map

| 1-Word Master Command | Skill Set Folder | Specialized Sub-Skills (`/<sub-skill>`) | Upstream GitHub Sources | Core Workflow Pipeline |
| :--- | :--- | :--- | :--- | :--- |
| **`/architect`** | **[`architecture-planning/`](./architecture-planning/SKILL.md)**<br/>*([Docs](./architecture-planning/README.md))* | • [`/codebase-audit-architecture`](./architecture-planning/codebase-audit-architecture/SKILL.md)<br/>• [`/workflow-architecture-context`](./architecture-planning/workflow-architecture-context/SKILL.md)<br/>• [`/grill-and-spec`](./architecture-planning/grill-and-spec/SKILL.md)<br/>• [`/task-breakdown-plan`](./architecture-planning/task-breakdown-plan/SKILL.md) | `mattpocock/skills`, `obra/superpowers` (`executing-plans`, `subagent-driven-development`), `matklad` (`ARCHITECTURE.md`), `muratcankoylan/Agent-Skills-for-Context-Engineering`, `addyosmani/agent-skills` | **1. Audit Structure** (98% token savings) $\rightarrow$ **2. Anchor AI Mental Model & Subagent Checkpoints** $\rightarrow$ **3. Grill & Spec** $\rightarrow$ **4. 3-Tier Task Plan** |
| **`/design`** | **[`ui-ux-design/`](./ui-ux-design/SKILL.md)**<br/>*([Docs](./ui-ux-design/README.md))* | • [`/apple-ui`](./ui-ux-design/apple-ui/SKILL.md) *(Main)*<br/>• [`/apple-mobile-responsive`](./ui-ux-design/apple-mobile-responsive/SKILL.md) *(Mobile)*<br/>• [`/apple-motion-polish`](./ui-ux-design/apple-motion-polish/SKILL.md)<br/>• [`/ui-ux-audit-tokens`](./ui-ux-design/ui-ux-audit-tokens/SKILL.md) | `naplesblue/apple-design-skill`, `dickwu/apple-design-skill`, `wondelai/skills` (`ios-hig-design`), `wshobson/agents` (`ios`), `emilkowalski/skills` (`apple-design`, `vaul`), `vercel-labs/agent-skills`, `nextlevelbuilder/ui-ux-pro-max-skill` | **1. Design Tokens & 4 States** $\rightarrow$ **2. Apple HIG & Liquid Glass** $\rightarrow$ **3. iOS Mobile Safe Areas, `100dvh`, Bottom Sheets & `375px` Ergonomics** $\rightarrow$ **4. Spring Motion** (`cubic-bezier(0.32,0.72,0,1)`) |
| **`/backend`** | **[`backend-cloud/`](./backend-cloud/SKILL.md)**<br/>*([Docs](./backend-cloud/README.md))* | • [`/backend-api-cloud`](./backend-cloud/backend-api-cloud/SKILL.md)<br/>• [`/database-postgres`](./backend-cloud/database-postgres/SKILL.md)<br/>• [`/backend-workers-resilience`](./backend-cloud/backend-workers-resilience/SKILL.md)<br/>• [`/backend-security-hardening`](./backend-cloud/backend-security-hardening/SKILL.md) | `fastapi/fastapi` (`.agents/skills/fastapi`), `wshobson/agents`, `affaan-m/ECC`, `supabase/agent-skills`, `microsoft/postgres-skills`, `addyosmani/agent-skills`, `trailofbits/skills`, `google/skills`, `stripe/ai` | **1. Layered API** (`Handler -> Service -> Repo`, FastAPI/Pydantic v2, `google-genai`) $\rightarrow$ **2. Postgres & Alembic** (FK indexes, single-head migrations, short txns) $\rightarrow$ **3. Workers & Caching** (Transactional Outbox, `SKIP LOCKED` leases, Redis jitter) $\rightarrow$ **4. Security** (BOLA, HMAC webhooks, SSRF) |
| **`/qa`** | **[`qa-debugging/`](./qa-debugging/SKILL.md)**<br/>*([Docs](./qa-debugging/README.md))* | • [`/precommit-sonarqube-gate`](./qa-debugging/precommit-sonarqube-gate/SKILL.md) *(Primary Gate)*<br/>• [`/tdd-testing-anti-patterns`](./qa-debugging/tdd-testing-anti-patterns/SKILL.md) *(TDD & Anti-Mock)*<br/>• [`/systematic-debugging`](./qa-debugging/systematic-debugging/SKILL.md)<br/>• [`/webapp-qa-testing`](./qa-debugging/webapp-qa-testing/SKILL.md) | `SonarSource/sonarqube-cli`, `cloudflare/security-audit-skill`, `obra/superpowers` (`test-driven-development`, `testing-anti-patterns`, `condition-based-waiting`, `defense-in-depth`), `mattpocock/skills` (`tdd`), `anthropics/skills`, `testdino-hq/playwright-skill`, `petrkindlmann/qa-skills`, `openai/skills` | **1. 4-Phase Root Cause + Defense-in-Depth** $\rightarrow$ **2. Seam TDD & Zero Mocking Theater** $\rightarrow$ **3. Property & Playwright E2E Tests** $\rightarrow$ **4. Pre-Commit & SonarQube Gate** $\rightarrow$ **5. Unbiased QA Subagent Verification** |
| **`/quality`** & **`/git`** | **[`code-quality/`](./code-quality/SKILL.md)**<br/>*([Docs](./code-quality/README.md))* | • [`/ponytail`](./code-quality/ponytail/SKILL.md) *(Primary Standard)*<br/>• [`/code-review-standards`](./code-quality/code-review-standards/SKILL.md)<br/>• [`/code-simplify`](./code-quality/code-simplify/SKILL.md)<br/>• [`/git`](./code-quality/git-sync-conflicts/SKILL.md) *(Pull, Merge Conflicts & Push)* | `DietrichGebert/ponytail`, `forrestchang/andrej-karpathy-skills`, `addyosmani/agent-skills` (`git-workflow-and-versioning`), `obra/superpowers` (`finishing-a-development-branch`), `aihero` (`resolving-merge-conflicts`), `getsentry/skills`, `affaan-m/ECC` | **1. Karpathy 4 Laws + Ponytail 7-Rung YAGNI** $\rightarrow$ **2. $O(n)$ Efficiency & Refactor** $\rightarrow$ **3. 5-Axis Diff Review** $\rightarrow$ **4. Safe Pull, Merge Conflict Synthesis & Push (`/git`)** |

---

## 3. One-Command Cross-Platform Installation

- **macOS / Linux (Global Install):**
  ```sh
  sh install-skills.sh
  ```
  *(Optional: pass a project path `sh install-skills.sh /path/to/repo` to also link all 25 workflows into `<repo>/.agents/skills/`.)*

- **Windows PowerShell (Global Install):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\install-skills.ps1
  ```
  *(Optional: pass `-ProjectPath C:\path\to\repo` to also copy all 25 workflows into `<repo>\.agents\skills\`.)*
