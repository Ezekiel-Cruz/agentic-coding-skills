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

### Step 1: Karpathy 4 Laws & Ponytail v5 YAGNI Check (`ponytail`)
- **Levels & Complete Scope (`lite | full | ultra`):** Evaluate the **7-Rung Ladder** (house helper beats native widget); finish every touched caller/test/fixture, preserve moved validation, verify non-trivial logic, and mark deliberate ceilings as `shortcut: <limit>, <upgrade trigger>`.
- **Debt & Audit:** Run `git grep` (`shortcut|ponytail:`) for `/ponytail-debt` or whole-repo lean audits, ending replies with `Skipped | Unchecked | Risk`.
- *Reference:* [`./ponytail/SKILL.md`](./ponytail/SKILL.md)

### Step 2: Algorithmic Efficiency & Structural Simplification (`code-simplify`)
- **Linear $O(n)$ Efficiency:** Replace accidental $O(n^2)$ loops (`Array.find`/`includes` inside `.map`/`.filter`) with pre-indexed `Map` or `ReadonlySet` ($O(1)$ lookup); default to `const` and `Readonly<T>`.
- **Chesterton's Fence & Split-by-Job:** Check `git log -S` and callers before removing unusual guards; split only by distinct jobs (never by line count); preserve validation when moving code and keep Cognitive Complexity $\le 15$.
- *Reference:* [`./code-simplify/SKILL.md`](./code-simplify/SKILL.md)

### Step 3: Two-Axis Diff Review & Anti-Sycophancy (`code-review-standards`)
- **Separate Spec vs. Standards Axes:** Verify `## Spec` compliance independently of `## Standards` (Correctness $\rightarrow$ Security $\rightarrow$ Efficiency $\rightarrow$ Fowler Smell Baseline, where repo standards win). Convert mechanical bugs to linter/CI checks (`retro`).
- **Terse Severity Output:** Tag `[CRITICAL]`, `[REQUIRED]`, `[OPTIONAL]` (`path:line — Issue + 1–3 line fix`); verify review comments against the codebase before agreeing.
- *Reference:* [`./code-review-standards/SKILL.md`](./code-review-standards/SKILL.md)

### Step 4: Safe Git Pull, Conflicts, Commit Messages, Push & PRs (`git` / `/git` & `git-commit-message`)
- **Pull & Conflict Synthesis:** Check `git status --short` first; trace both sides with `git log --merge -p -- <file>` before resolving conflicts; verify `git diff --check` + targeted tests.
- **Structured Commits, Tracked Push & PR Format:** Split work atomically using `Why/What/Impact` commit messages ([`./git-commit-message/SKILL.md`](./git-commit-message/SKILL.md)), run pre-push gates, summarize pushed commits, never force-push `main`/`dev`, and format PR bodies with `Summary`, `Before/After Evidence`, and `Merge Danger (Door + Blast Radius)`.
- *Reference:* [`./git-sync-conflicts/SKILL.md`](./git-sync-conflicts/SKILL.md) & [`./git-commit-message/SKILL.md`](./git-commit-message/SKILL.md)
