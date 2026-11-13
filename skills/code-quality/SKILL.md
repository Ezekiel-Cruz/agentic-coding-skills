---
name: quality
description: >-
  Master Code Quality, Review & Git Sync workflow orchestrating Karpathy's 4
  Laws + Ponytail 7-Rung YAGNI minimalism (ponytail), O(n) algorithmic
  efficiency & Chesterton's Fence refactoring (code-simplify), 5-axis PR/diff
  code review (code-review-standards), and safe Git pull/conflict/push (git).
  Invoke via /quality or when reviewing diffs, refactoring, or syncing Git.
---

# Workflow: Code Quality, Efficiency, Diff Review & Git Sync (`/quality`)

*Enforce YAGNI before writing, optimize to linear O(n) while refactoring, verify across 5 axes during review, and sync Git safely.*

## Workflow Execution Steps
Execute the matching step(s) when writing, simplifying, reviewing, or syncing code:

### Step 1: Karpathy 4 Laws & Ponytail 7-Rung YAGNI Check (`ponytail`)
- **Karpathy's 4 Laws:** (1) Think Before Coding / Zero Silent Assumptions, (2) Simplicity First (`50` lines over `500`), (3) Surgical Changes Only (no drive-by rewrites), (4) Goal-Driven Execution.
- **7-Rung Ladder:** `1. Existence (YAGNI) -> 2. Codebase Reuse -> 3. Stdlib -> 4. Native Platform -> 5. Existing Deps -> 6. One-Line Clarity -> 7. Minimum Code` (preserving validation, auth, a11y, and types).
- *Reference:* [`./ponytail/SKILL.md`](./ponytail/SKILL.md)

### Step 2: Algorithmic Efficiency & Structural Simplification (`code-simplify`)
- **Linear $O(n)$ Efficiency:** Replace accidental $O(n^2)$ loops (`Array.find`/`includes` inside `.map`/`.filter`) with pre-indexed `Map` or `ReadonlySet` ($O(1)$ lookup); default to `const` and `Readonly<T>`.
- **Chesterton's Fence & Cognitive Complexity $\le 15$:** Check `git log -S` and callers before removing unusual guards; flatten nested conditionals with early returns; use typed options objects for $>4$ parameters.
- *Reference:* [`./code-simplify/SKILL.md`](./code-simplify/SKILL.md)

### Step 3: 5-Axis Diff Review & Anti-Sycophancy (`code-review-standards`)
- **Priority Review Order:** `1. Correctness & Edge Cases -> 2. Security & Trust Boundaries -> 3. O(n) Efficiency -> 4. Architecture & Module Depth -> 5. Readability`.
- **Terse Severity Output:** Group findings under `[CRITICAL]`, `[REQUIRED]`, `[OPTIONAL]` (`path:line — Issue + 1–3 line fix`), skipping empty categories. When receiving review feedback, verify against the codebase before agreeing.
- *Reference:* [`./code-review-standards/SKILL.md`](./code-review-standards/SKILL.md)

### Step 4: Safe Git Pull, Conflict Resolution & Push (`git` / `/git`)
- **Pull & Conflict Synthesis:** Check `git status --short` first; trace both sides with `git log --merge -p -- <file>` before resolving conflicts; verify `git diff --check` + targeted tests.
- **Surgical Stage & Push:** Stage explicit files only, use Conventional Commits, run pre-push gates, and never force-push `main`/`dev`.
- *Reference:* [`./git-sync-conflicts/SKILL.md`](./git-sync-conflicts/SKILL.md)
