---
name: architect
description: >-
  Master Architecture & Planning workflow orchestrating codebase structure
  auditing (codebase-audit-architecture), AI architectural mental model &
  subagent workflow orchestration (workflow-architecture-context), requirement
  grilling & seam-first specs (grill-and-spec), and proportional 3-tier task
  breakdown (task-breakdown-plan). Invoke via /architect or when starting
  architecture reviews, workflow design, or implementation planning.
---

# Workflow: Architecture, Context & Planning (`/architect`)

*Map the structure first, anchor the architectural invariants second, lock the seam spec third, slice proportional tasks & subagent checkpoints fourth.*

## Workflow Execution Steps
Execute the matching phase(s) based on the user's request, loading sub-skill details only as needed:

### Step 1: Audit Current Structure (`codebase-audit-architecture`)
- **Map-First Discovery (98% Token Savings):** Inspect top 2–3 directory levels, root manifests (`package.json`, `pyproject.toml`), and `git log --stat -n 10 --oneline` before reading source files (delegate to a read-only `research` subagent if scanning $10+$ unfamiliar files).
- **Deep vs. Shallow Module Audit:** Apply the Deletion & Seam Tests (*1 adapter = hypothetical; 2+ = real*), 4-tier Dependency Deepening, entry-point boundaries, and *Design It Twice* interface comparison.
- **Output:** `<20-line` Mermaid C4 container/module flowchart + Top 3–5 Structural Bottlenecks table.
- *Reference:* [`./codebase-audit-architecture/SKILL.md`](./codebase-audit-architecture/SKILL.md)

### Step 2: Anchor AI Architectural Mental Model (`workflow-architecture-context`)
- **3-Block Anchor, Phase Context & Spikes:** Establish (1) **Bird's-Eye Data Flow**, (2) **Codemap & Negative Boundaries**, and (3) **Plan-to-Execution Traceability**. Respect phase boundaries (`Continue -> /clear -> Subagent pointers -> /compact`), and isolate uncertain logic/layouts in disposable prototypes before shipping.
- *Reference:* [`./workflow-architecture-context/SKILL.md`](./workflow-architecture-context/SKILL.md)

### Step 3: Grill Requirements, Domain Model & Lock Seam Spec (`grill-and-spec`)
- **Fact Lookup & Glossary Check:** Verify repo files, `GLOSSARY.md`/`GLOSSARY-MAP.md`, and `docs/adr/` before asking; challenge term drift actively.
- **1–3 Prerequisite Questions Max:** Resolve design-tree branches one round at a time until confidence >=95%; output `<120-line` spec (`Goal`, `Domain`, `YAGNI Cuts`, `TDD Seams`, qualified `ADR`).
- *Reference:* [`./grill-and-spec/SKILL.md`](./grill-and-spec/SKILL.md)

### Step 4: Proportional Tracer-Bullet Breakdown (`task-breakdown-plan`)
- **Tier 1 (<3 files):** Zero plan files, zero subagents; 3 inline bullets and execute.
- **Tier 2 (3–7 files):** Inline File Map + end-to-end **Tracer-Bullet Slices** (or **Expand–Contract** for wide refactors) + **Unbiased QA Subagent Gate**.
- **Tier 3 (8+ files / new subsystem):** Dedicated plan artifact + user sign-off + per-slice execution with **Unbiased Spec & QA Subagent verification**.
- *Reference:* [`./task-breakdown-plan/SKILL.md`](./task-breakdown-plan/SKILL.md)
