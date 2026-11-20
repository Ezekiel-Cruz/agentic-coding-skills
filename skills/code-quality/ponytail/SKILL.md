---
name: ponytail
description: >-
  Apply Karpathy's 4 Laws, Ponytail 7-Rung YAGNI ladder, complete change-scope
  checks, shortcut debt ledger, and 9-lens repo bloat audits (lite|full|ultra).
---

# Ponytail & Karpathy Minimalist Coding Skill

*Lazy about bloat, never about correctness or scope. The best code is code never written.*

## 1. Karpathy's 4 Laws & Rigor Levels (`lite | full | ultra`)
- **Levels:** `lite` (build requested + 1-line smaller alt) | `full` *(default)* | `ultra` (challenge unjustified scope upfront).
- **4 Laws:** (1) State assumptions upfront, (2) Simplicity first, (3) Surgical diff only (no drive-by rewrites), (4) Verify via concrete check.

## 2. Ladder Execution & Complete-Scope Discipline
Follow the global **Ponytail 7-Rung Ladder** & **Hard Safety Boundaries** (`GEMINI.md`, remembering existing house component beats native UI widgets):
- **Complete Scope:** Grep every affected caller/test/fixture/config/export (or query `graphify-out/` first if present); fix shared business rules once (*Knowledge-DRY*, never unifying merely coincidental lookalike code); preserve validation when moving/merging code; break equal-size ties for edge cases (`empty/zero/tz`); leave >=1 focused check for non-trivial logic.

## 3. Deliberate Shortcut Debt Ledger
- Inline marker: `shortcut: <ceiling>, <upgrade trigger>` (valid below `<ceiling>`).
- **Ledger Audit:** Run `git grep --no-index --exclude-standard -nE '(#|//|/[*]) ?(shortcut|ponytail):'` (ignoring prose/keyboard-shortcut hits), list `<file>:<line>, <summary>. ceiling: <limit>. upgrade: <trigger>`, and tag missing triggers `no-trigger`.

## 4. Whole-Repo Lean Audit (`9` Burden Lenses)
Scan `git diff --stat`/hotspots across **9 lenses**: `Dormant contract | Split truth | Ownerless flexibility | Relay layer | Parallel state machine | Boundary theater | Local infrastructure | Support drag | Feature fossil`.
- **Evidence Ladder (`Smell -> Static lead -> Consumer map -> Contract proof -> Behavior proof`):** Verify callers + dynamic/persisted/fixture refs before calling code "unused" (visual similarity != duplication); flag single-use wrappers, stdlib reinventions, heavy deps for `<50` lines, and scale bugs. Report `Must Fix | Should Fix | Lean (-N lines)` + footer `Skipped | Unchecked | Risk`.
