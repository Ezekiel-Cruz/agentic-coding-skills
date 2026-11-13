---
name: task-breakdown-plan
description: >-
  Proportional 3-tier task sizing and zero-context implementation planning
  (distilled from obra/superpowers brainstorming/writing-plans and
  addyosmani/agent-skills planning-and-task-breakdown). Activate when breaking
  down a feature or spec into an implementation plan or task list.
---

# Proportional Task Breakdown & Execution Planning

*Scale planning ceremony to task size. Never write implementation code during the planning phase.*

## 1. The 3-Tier Sizing Gate (Anti-Token-Burner Rule)
Before writing a plan, classify the task into one of three tiers so small tasks never trigger heavy planning bloat:
- **Tier 1: Spike / Trivial (<3 files, clear fix):** Write **zero** plan files. State a 3-bullet inline approach and execute immediately.
- **Tier 2: Bounded Feature (3–7 files, single module):** Output a compact inline **File Map + 3–6 Checkbox Slices** directly in chat.
- **Tier 3: Architectural / Cross-Cutting (8+ files or new subsystem):** Generate a dedicated plan artifact (or `tasks/plan.md`) and pause for user sign-off before coding.

## 2. Anatomy of a Tier 2 / Tier 3 Plan (`writing-plans`)
Write tasks assuming the executing agent has zero prior context:
1. **Explicit File Map:** List exact paths to `Create`, `Modify`, or `Delete` and each file's single responsibility.
2. **Ordered Vertical Slices (2–5 Min Tasks):** Break work into dependency-ordered slices (`Schema/Types` -> `Core Logic + Seam Test` -> `API/UI Wiring`).
3. **Verification Command per Slice:** Every task must specify the exact command (`npm test <path>`, `pytest`, `tsc --noEmit`) that proves the slice works before moving to the next.
