---
name: task-breakdown-plan
description: >-
  Proportional 3-tier task sizing, tracer-bullet vertical slicing,
  expand-contract migration sequencing, and zero-context planning (distilled
  from obra/superpowers writing-plans, mattpocock/skills to-tickets, and
  addyosmani/agent-skills). Activate when breaking down a feature or spec into
  an implementation plan or task list.
---

# Proportional Task Breakdown & Tracer-Bullet Planning

*Scale planning ceremony to task size. Slice vertically end-to-end. Never write implementation code during planning.*

## 1. The 3-Tier Sizing Gate (Anti-Token-Burner Rule)
Classify every task first so small changes never trigger planning bloat:
- **Tier 1: Spike / Trivial (<3 files, clear fix):** Write **zero** plan files. State 3 inline bullets and execute immediately.
- **Tier 2: Bounded Feature (3–7 files, single module):** Output an inline **File Map + 3–6 Tracer-Bullet Slices** directly in chat.
- **Tier 3: Architectural / Cross-Cutting (8+ files or new subsystem):** Create a dedicated plan artifact and pause for user sign-off before coding.

## 2. Tracer-Bullet Slicing & Wide Refactors (`to-tickets` + `writing-plans`)
Write slices assuming zero prior context (`Create`/`Modify`/`Delete` paths, explicit blocking edges, and one verification command per slice):
1. **Vertical Tracer Bullets Only:** Each slice must cut a narrow, demoable end-to-end path (`Schema -> Core Logic + Seam Test -> API/UI`) sized to one context window—never horizontal layer-by-layer batches. Prefactor first (*"make the change easy, then make the easy change"*).
2. **Wide Refactor Exception (Expand–Contract):** For codebase-wide renames/schema shifts whose blast radius breaks callers, never slice vertically—sequence as: (1) **Expand** (add new beside old, keep CI green) $\rightarrow$ (2) **Migrate Callers** in green batches $\rightarrow$ (3) **Contract** (delete old once zero callers remain).
3. **Verification Command per Slice:** Every task ends with the exact command (`pytest -q`, `vitest run <path>`, `tsc --noEmit`) proving green before starting the next slice.
