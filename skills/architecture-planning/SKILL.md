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
- **Deep vs. Shallow Module Audit:** Apply John Ousterhout's Deletion Test to flag shallow pass-through wrappers, high-coupling paths, and missing I/O seams.
- **Output:** `<20-line` Mermaid C4 container/module flowchart + Top 3–5 Structural Bottlenecks table.
- *Reference:* [`./codebase-audit-architecture/SKILL.md`](./codebase-audit-architecture/SKILL.md)

### Step 2: Anchor AI Architectural Mental Model (`workflow-architecture-context`)
- **3-Block Architecture Anchor (`matklad` `ARCHITECTURE.md`):** Establish (1) **Bird's-Eye Data Flow**, (2) **Codemap & Negative Boundaries** (what must never cross layers), and (3) **Cross-Layer Invariants**.
- **Plan-to-Execution Traceability:** Bind every planned slice to `[Spec Seam] -> [Target Files] -> [Verification Gate]` so the AI never drifts while executing its own plan.
- *Reference:* [`./workflow-architecture-context/SKILL.md`](./workflow-architecture-context/SKILL.md)

### Step 3: Grill Requirements & Lock Seam-First Spec (`grill-and-spec`)
- **Zero-Redundancy Check:** Never ask questions the existing repo manifests or `GLOSSARY.md`/`SPEC.md` already answer.
- **1–3 Prerequisite Questions Max:** Resolve design-tree branches one round at a time until intent confidence $\ge 95\%$.
- **Output:** Compact `<120-line` specification (`Goal`, `Domain/Types`, `YAGNI Out-of-Scope Boundaries`, `Pre-Agreed TDD Seams`, `3-line ADR`).
- *Reference:* [`./grill-and-spec/SKILL.md`](./grill-and-spec/SKILL.md)

### Step 4: Proportional Task Breakdown & Subagent Checkpoints (`task-breakdown-plan`)
- **Tier 1 (<3 files):** Zero plan files, zero subagents; state 3 inline bullets and execute directly.
- **Tier 2 (3–7 files):** Inline File Map + 3–6 dependency-ordered vertical slices + **Unbiased Fresh-Context QA Subagent Gate** at completion.
- **Tier 3 (8+ files / new subsystem):** Dedicated plan artifact + user sign-off + per-wave execution with **Unbiased Spec & QA Subagent verification**.
- *Reference:* [`./task-breakdown-plan/SKILL.md`](./task-breakdown-plan/SKILL.md)
