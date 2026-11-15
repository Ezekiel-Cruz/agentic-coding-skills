---
name: git
description: >-
  Safe git pull/fetch synchronization, history-aware merge/rebase conflict
  resolution, pre-push verification, and high-signal PR summaries (distilled
  from addyosmani/agent-skills, obra/superpowers, aihero, and mattpocock/skills
  pr / Dex Horthy show-me). Invoke via /git or when pulling, pushing,
  committing, opening a PR, or resolving merge conflicts.
---

# Git Sync, Push/Pull, Conflicts & High-Signal PR Skill (`/git`)

*Inspect dirty state before pulling, read both histories before resolving conflicts, pass pre-push gates, and show Merge Danger clearly in PRs.*

## 1. Safe Pull & Branch Sync (`git-workflow-and-versioning`)
1. **Inspect Worktree First:** Run `git status --short` and `git branch --show-current` before any pull or checkout. Never clobber uncommitted user edits—stash (`git stash push -u -m "wip"`) or keep unrelated files untouched.
2. **Fetch & Clean Pull:** Run `git fetch --prune origin`. Prefer `git pull --ff-only` (or `git pull --rebase` on local feature branches) so history stays linear.

## 2. History-First Merge Conflict Resolution (`resolving-merge-conflicts`)
Never guess or blindly pick `--ours` / `--theirs`:
1. **List & Read Both Intents:** Run `git diff --name-only --diff-filter=U`, then inspect `git log --merge --oneline -p -- <file>` to understand *why* `HEAD` and the incoming branch changed each block.
2. **Synthesize or Escalate:** Preserve and integrate complementary edits from both sides; if the two intents directly contradict on business/schema behavior, **ask the user before choosing a winner**.
3. **Zero Marker & Test Gate:** Run `git diff --check` (zero conflict markers/whitespace errors), run targeted tests/typecheck, stage resolved files (`git add`), and continue (`git merge --continue` or `git rebase --continue`).

## 3. Atomic Commit, Tracking, Pre-Push Gate & High-Signal PR Body (`git-commit-message` + `pr` / `show-me`)
1. **Structured Commit & Tracked Push:** Follow [`../git-commit-message/SKILL.md`](../git-commit-message/SKILL.md) to split changes atomically (`git add <files>`), write `<type>(<scope>): <imperative>` subjects with a **Why / What / Impact** body, verify `/precommit-sonarqube-gate` passes, summarize `git log --oneline origin/<branch>..HEAD`, and push (`git push -u origin <branch>`). **Never run `git push --force` on `main`/`dev`** (`--force-with-lease` only on private branches if asked).
2. **PR Description Format (When Opening/Writing PRs — Zero Preamble, Use `GLOSSARY.md` Terms):**
   - `## Summary`: smallest call-tree, pseudocode, file diff, or Mermaid flow showing what changed.
   - `## Evidence`: **Before** (failing output/UI) $\rightarrow$ **After** (passing test output/screenshot).
   - `## Merge Danger`: **Door** (`two-way` cheap rollback vs. `one-way` schema/destructive risk) + **Blast Radius** (consumers/surfaces affected).
