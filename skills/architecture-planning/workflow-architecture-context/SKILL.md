---
name: workflow-architecture-context
description: >-
  How the AI understands, retains, and executes architecture and plans
  (matklad ARCHITECTURE.md + muratcankoylan Context Engineering + obra/superpowers
  executing-plans & subagent-driven-development), plus unbiased subagent
  orchestration. Activate when designing workflows, anchoring architectural
  context, executing multi-step plans, or delegating unbiased QA/review subagents.
---

# AI Architecture Mental Model, Plan Execution & Unbiased Subagent Workflow

*Anchor invariants first, trace every task slice to the spec, and verify with a fresh-context subagent.*

## 1. How the AI Understands & Retains the Architecture (`matklad` `ARCHITECTURE.md` + Context Engineering)
To prevent "lost-in-the-middle" context drift across long tasks, build and reference a compact `<60-line` mental model (`ARCHITECTURE.md` or inline Architecture Anchor) containing 3 mandatory blocks:
1. **Bird's-Eye Data Flow:** 1-line pipeline tracing how a request/action moves through layers (`Client UI -> API Router/Schema -> Service -> Repository/Model -> DB`).
2. **Codemap & Negative Boundaries:** Map top-level directories and state explicitly **what must NEVER cross boundaries** (e.g., *"No SQL/ORM in routers; no `AsyncSession` in synchronous SQLAlchemy repos; no raw hex colors outside CSS tokens"*).
3. **Plan-to-Execution Traceability Ledger (`executing-plans`):** When executing a plan the AI created, bind each slice to `[Spec Requirement] -> [Target Files] -> [Verification Command]`. Re-read the active slice and architectural invariants before editing each file so implementation never drifts from the plan.

## 2. End-to-End Task Workflow Pipeline
Route multi-phase engineering work through the 5 Master Workflows in strict order:
`1. /architect (Map, Spec & Plan)` $\rightarrow$ `2. /backend or /design (Build)` $\rightarrow$ `3. /qa (Test, Pre-Commit & SonarQube)` $\rightarrow$ `4. /quality (Diff Review & Simplify)`

## 3. Where to Add Subagents for Zero Bias & High ROI (`subagent-driven-development`)
Main agents suffer from **author confirmation bias** (rationalizing shortcuts they just wrote) and **context pollution** (filling memory with raw search logs). Spawn subagents (`invoke_subagent`) **only** at these 3 high-ROI checkpoints:
1. **Checkpoint A — Read-Heavy Discovery (`research` Subagent in `/architect`):**
   - *When:* Auditing unfamiliar subsystems or grepping across $10+$ files.
   - *Why:* Keeps file-search noise out of the main coding context; the subagent returns only the `<30-line` Codemap & seam summary.
2. **Checkpoint B — Unbiased Spec & QA Verifier (`research` or `self` Subagent in `/qa` & `/quality`):**
   - *When:* After completing any **Tier 2 ($3–7$ files)** or **Tier 3 ($8+$ files)** implementation.
   - *Zero-Bias Prompt Rule:* Pass the subagent **ONLY**: (1) the original user requirement/spec, (2) the `git diff` / modified file paths, and (3) the test/SonarQube checklist—**never pass the main agent's chain-of-thought excuses**.
   - *Two-Stage Check:* The subagent independently grades **Stage 1: Spec Compliance** (missing requirements or YAGNI bloat) and **Stage 2: QA/Code Quality** (cross-layer bugs, BOLA security, $O(n^2)$ loops, SonarQube rules).
3. **Checkpoint C — Live UI & E2E Verification (`browser` Subagent in `/design` & `/qa`):**
   - *When:* Verifying rendered DOM states, responsive layout, and interactive flows in a live browser (`Model: "flash"`).
- **Anti-Bloat Guardrail (When NOT to Spawn a Subagent):** Never spawn subagents for **Tier 1 (`<3` files)** trivial fixes or tightly coupled sequential edits where handoff overhead exceeds the task size.
