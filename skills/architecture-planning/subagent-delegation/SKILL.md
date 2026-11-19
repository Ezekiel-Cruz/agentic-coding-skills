---
name: subagent-delegation
description: >-
  Delegate large Tier 2/3 information gathering or isolated small-task slices to
  scoped worker subagents and synthesize results cleanly back to the Head AI planner.
---

# Subagent Delegation & Head-AI Synthesis (`/subagent-delegation`)

*Isolate context on big tasks, forbid parallel write collisions, and keep planning & final integration with the Head AI.*

## 1. Eligibility Gate & Native Tool Routing
Apply **Ponytail Tier 1 Skip**: **never** spawn subagents for `<3` files, trivial fixes, or tightly coupled single-file state. Delegate only when work splits cleanly into `2+` independent read domains (`10+` unfamiliar files) or `2+` disjoint small-task slices / `3+` unrelated failures:
1. **1–4 Gatherers or Disjoint Slice Writers (`invoke_subagent`):** Use `research` for parallel read-only discovery and `self` (`Workspace: "share"` or `"branch"`, or exclusive file allowlists) for isolated small-task coding.
2. **Code-Driven `10+` File Loops / Pipelines:** Prefer `run_workflow` for deterministic fan-out/aggregate scripts.
3. **Full Shared-Board Swarms:** Defer to `/teamwork` (`swarm`) rather than reinventing coordinator state.

## 2. Head-AI Mission Brief (Anti-"Telephone Game" Contract)
The Head Planner passes **file/symbol pointers** (seeding with `graphify-out/GRAPH_REPORT.md` / `graphify query` hits when indexed), never raw parent chat history or vague summaries:
- **Scope & Contract:** Exact goal, seam/contract (`file:line`), and out-of-bounds areas (`Do/Don't`).
- **Write Lock:** Explicit `Read-only` tag OR mutually exclusive file paths / isolated `Workspace` (`share` or `branch`).
- **Verification & Output Cap:** Exact check command (`pytest -q <file>`, `vitest run <path>`, `tsc --noEmit`) and a **strict `<= 25`-line return packet** (`path:line — change/finding — command result` + `CONFUSION`/`BLOCKED` blockers, zero filler narration).

## 3. Worker Execution & Head-AI Synthesis
1. **Worker Bounds:** Complete only the assigned slice/query; if shared contracts or missing requirements block progress, emit `BLOCKED` back to the Head AI instead of modifying unowned files.
2. **Head-AI Merge & Verify:** Head AI reconciles worker packets/branches, deletes disposable raw dumps from reasoning, runs the integrated verification command, and gates completion via [`workflow-architecture-context`](../workflow-architecture-context/SKILL.md) Checkpoint B / [`/qa`](../../qa-debugging/SKILL.md).
