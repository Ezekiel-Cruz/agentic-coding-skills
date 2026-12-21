# Architecture, Context & Planning Skill Set (`architecture-planning/` — `/architect`)

Token-efficient skills for reading & auditing existing codebase structures, anchoring how the AI understands and retains the architecture & plan across turns, grilling ambiguous requirements, and generating proportional implementation plans with unbiased subagent checkpoints.

Distilled from top-rated GitHub repositories: **`obra/superpowers`** (~131k+ stars: `executing-plans`, `subagent-driven-development`, `brainstorming`, `writing-plans`), **`addyosmani/agent-skills`** (~16k+ stars: `planning-and-task-breakdown`), **`mattpocock/skills`** (~14.7k+ stars: `improve-codebase-architecture`, `codebase-design`, `domain-modeling`, `grill-with-docs`, `grilling`, `to-spec`, `to-tickets`, `prototype`, `setup-ts-deep-modules`, `ask-matt`), **`matklad`'s `ARCHITECTURE.md` standard**, **`muratcankoylan/Agent-Skills-for-Context-Engineering`**, and **`ailandingpage/codebase-cartographer`**.

---

## 1. Included Skills & Execution Order (`/architect`)

```mermaid
flowchart LR
    A["1. codebase-audit-architecture<br/>(Map & Audit Current Structure)"] --> B["2. workflow-architecture-context<br/>(AI Mental Model & Subagent Workflow)"]
    B --> C["3. grill-and-spec<br/>(Interview & Seam-First Spec)"]
    C --> D["4. architecture-critic<br/>(Fresh-Context Red-Team & One-Way Doors)"]
    D --> E["5. task-breakdown-plan<br/>(3-Tier Proportional Plan)"]
    E --> F["6. subagent-delegation<br/>(Parallel Gatherers, Slice Writers & Head-AI Merge)"]
```

| Skill Folder | Command / Name | Upstream Sources | Role | When It Activates |
| :--- | :--- | :--- | :--- | :--- |
| **[`SKILL.md`](./SKILL.md)** *(Master Router)* | **`/architect`** | Orchestrates all 8 architecture & planning skills | **Router** | Starting any architecture review, feature design, workflow design, or implementation plan |
| **[`codebase-audit-architecture/`](./codebase-audit-architecture/SKILL.md)** | `/codebase-audit-architecture` | `mattpocock/skills` (`improve-codebase-architecture`, `codebase-design`, `setup-ts-deep-modules`), `Graphify-Labs/graphify`, `ailandingpage/codebase-cartographer` | **Discovery & Modules** | Graph-first discovery (`graphify-out/` when present), reading, mapping, deepening modules, comparing interfaces (*Design It Twice*), or auditing repo structure |
| **[`codebase-grounding/`](./codebase-grounding/SKILL.md)** | `/codebase-grounding` | `poteto/pstack` (`how`, `why`, `recall`, `teach`) | **How / Why / Recall** | Read-only pre-edit flow tracing (`file:line`), `git log`/ADR intent lookup, and recovering interrupted multi-day task state |
| **[`workflow-architecture-context/`](./workflow-architecture-context/SKILL.md)** | `/workflow-architecture-context` | `matklad` (`ARCHITECTURE.md`), `muratcankoylan`, `obra/superpowers`, `mattpocock/skills` (`ask-matt`, `prototype`) | **Context & Checkpoints** | Anchoring how the AI understands the architecture & plan, phase-boundary hygiene, throwaway spikes, and unbiased subagents |
| **[`grill-and-spec/`](./grill-and-spec/SKILL.md)** | `/grill-and-spec` | `mattpocock/skills` (`grill-with-docs`, `grilling`, `domain-modeling`, `to-spec`), `addyosmani/agent-skills` (`interview-me`) | **Grilling & Spec** | Fact lookup, active domain modeling (`GLOSSARY.md`/ADRs), design-tree grilling, and seam-first specs |
| **[`architecture-critic/`](./architecture-critic/SKILL.md)** | `/architecture-critic` | `NickFlach/adversarial-design-review`, `psenger/ai-agent-skills` (ATAM/Pre-Mortem), `j-wang/adversarial-review-skill` | **Design Critic** | Red-teaming Tier 2/3 specs, ADRs, or system diagrams in a fresh subagent context for SPOFs, `10x` cliffs, one-way doors, and YAGNI before slicing tasks |
| **[`task-breakdown-plan/`](./task-breakdown-plan/SKILL.md)** | `/task-breakdown-plan` | `obra/superpowers` (`brainstorming`, `writing-plans`), `mattpocock/skills` (`to-tickets`), `addyosmani/agent-skills` | **Execution Plan** | Breaking specs into proportional plans, vertical tracer-bullet slices, characterization tests, or *Expand–Contract* refactors |
| **[`subagent-delegation/`](./subagent-delegation/SKILL.md)** | `/subagent-delegation` | `obra/superpowers` (`dispatching-parallel-agents`), `muratcankoylan` (`multi-agent-patterns`) | **Head-AI Delegation** | Tier 2/3 tasks spanning `10+` discovery files, `2+` disjoint small-task slices, or `3+` independent failures needing parallel subagent workers & Head-AI merge |
| **[`icm-workspace/`](./icm-workspace/SKILL.md)** | `/icm-workspace` | `RinDig/icm-architect` (ICM methodology) | **ICM Workspaces** | Scaffolding or restructuring agent pipelines, knowledge bundles, record libraries, or messy docs/ops folders with numbered stages, `CONTEXT.md`, and stateless Walk Test *(never app `src/` trees)* |

---

## 2. How the AI Understands Architecture & Where Subagents Prevent Bias

### A. How the AI Understands & Retains the Architecture and Plan (`workflow-architecture-context`)
Long conversations suffer from "lost-in-the-middle" context drift. [`workflow-architecture-context`](./workflow-architecture-context/SKILL.md) forces the agent to anchor a compact `<60-line` mental model (`ARCHITECTURE.md` or inline Architecture Anchor) with 3 blocks:
1. **Bird's-Eye Data Flow:** Exact request trace (`Client UI -> API Router/Schema -> Service -> Repository/Model -> DB`).
2. **Codemap & Negative Boundaries:** What lives in each directory and **what must NEVER cross boundaries** (e.g., *"No SQL in routers; no `AsyncSession` in synchronous SQLAlchemy repos"*).
3. **Plan-to-Execution Traceability Ledger (`executing-plans`):** Binds every task slice to `[Spec Seam] -> [Target Files] -> [Verification Gate]`. Before editing each file, the agent re-checks the active slice and invariants so it never drifts from the plan it made.

### B. Where to Add Subagents so QA & Reviews Are Unbiased (`subagent-driven-development`)
Main agents suffer from **author confirmation bias** (rationalizing shortcuts they just wrote). We place subagents (`invoke_subagent`) at **3 high-ROI checkpoints** (and block them on Tier 1 `<3-file` edits to save tokens):
1. **Checkpoint A — Read-Heavy Discovery (`research` Subagent in `/architect`):** Used when scanning $10+$ unfamiliar files so raw grep/file noise stays out of the main coding context.
2. **Checkpoint B — Unbiased Spec & QA Verifier (`research` or `self` Subagent in `/qa` & `/quality`):** After completing any Tier 2 ($3–7$ files) or Tier 3 ($8+$ files) feature, the main agent spawns a fresh subagent passing **ONLY** the original spec + `git diff` (without the author's chain-of-thought excuses) to run a **Two-Stage Check**: (1) **Spec Compliance** and (2) **QA/SonarQube/Security Gate**.
3. **Checkpoint C — Live UI Verification (`browser` Subagent in `/design` & `/qa`):** Verifies live DOM accessibility trees, responsive layouts, and interactive flows (`Model: "flash"`).
