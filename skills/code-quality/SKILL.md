---
name: quality
description: >-
  Master Code Quality workflow (/quality): Karpathy/Ponytail YAGNI, O(n)
  simplification, 2-axis Spec vs. Standards review, and safe Git/PR sync.
---

# Workflow: Code Quality, Efficiency, Diff Review & Git Sync (`/quality`)

*Enforce YAGNI before writing, simplify to linear time safely, review Spec and Standards separately, and sync Git cleanly.*

## Workflow Execution Steps
Execute matching steps when authoring, refactoring, reviewing, or pushing code:

1. **Karpathy 4 Laws & Ponytail YAGNI ([`ponytail`](./ponytail/SKILL.md)):** Select level (`lite | full | ultra`), apply the 7-Rung Ladder (house helper beats native widget), finish every affected caller/test/fixture, mark ceilings via `shortcut: <limit>, <trigger>`, or run `ponytail` debt/9-lens repo audits ending with `Skipped | Unchecked | Risk`.
2. **Simplification, Efficiency & Comment Hygiene ([`code-simplify`](./code-simplify/SKILL.md) & [`no-comments`](./no-comments/SKILL.md)):** Eliminate $O(n^2)$ loops via `Map`/`Set`, prefer `Readonly` immutables, inspect `git log -S` (*Chesterton's Fence*) before removing guards, split only by distinct job, strip AI narrator/dead commented-out code in scope while preserving public docstrings, `shortcut:` ledgers & constraint *why* comments, and keep complexity bounded.
3. **2-Axis Review & Anti-Sycophancy ([`code-review-standards`](./code-review-standards/SKILL.md)):** Audit `## Spec` independently of `## Standards` (Correctness -> Security -> Scale -> Fowler Smells), require concrete failing cases, catch bar-lowering diff cheats, format as `[CRITICAL | REQUIRED | OPTIONAL]`, and verify comments before agreeing.
4. **Safe Git, Commits & PRs ([`git` / `/git`](./git-sync-conflicts/SKILL.md) & [`git-commit-message`](./git-commit-message/SKILL.md)):** Inspect `git status` before pulling, synthesize merge conflicts from both histories, split commits atomically with `Why/What/Impact` bodies, verify pre-push gates + commit manifests, never force-push `main`/`dev`, and include `Summary | Evidence | Merge Danger` in PRs.
