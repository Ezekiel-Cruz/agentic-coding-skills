---
name: git
description: >-
  Sync Git cleanly (/git), inspect dirty state before pull, resolve merge/rebase
  conflicts from both histories, verify pre-push gates, and format Evidence PRs.
---

# Git Sync, Push/Pull, Conflicts & High-Signal PR Skill (`/git`)

*Check dirty state before pulling, read both histories before resolving conflicts, pass pre-push gates, and flag Merge Danger in PRs.*

## 1. Safe Pull & Branch Sync
1. **Inspect Worktree First:** Run `git status --short` and `git branch --show-current` before pulling/checking out; never overwrite dirty edits (`git stash push -u -m "wip"` or leave untouched).
2. **Linear Pull:** `git fetch --prune origin` -> prefer `git pull --ff-only` (or `git pull --rebase` on private feature branches).

## 2. History-First Conflict Resolution
Never blindly pick `--ours` or `--theirs`:
1. **Read Both Sides:** Run `git diff --name-only --diff-filter=U` and `git log --merge --oneline -p -- <file>` to trace *why* each side edited the block.
2. **Synthesize or Escalate:** Merge complementary edits cleanly; if intents conflict on business/schema rules, **ask the user before choosing**.
3. **Clean Gate:** Check `git diff --check` (zero conflict markers/trailing spaces), run targeted tests, `git add`, then `merge/rebase --continue`.

## 3. Atomic Commit, Push Gate & PR Format
1. **Commit & Push Gate:** Follow [`git-commit-message`](../git-commit-message/SKILL.md) for atomic commits + `Why/What/Impact` bodies; pass [`precommit-sonarqube-gate`](../../qa-debugging/precommit-sonarqube-gate/SKILL.md); summarize `git log --oneline origin/<branch>..HEAD`; push (`git push -u origin <branch>`). **Never force-push `main`/`dev`** (`--force-with-lease` on private branches only when requested).
2. **PR Body (`GLOSSARY.md` terms, zero preamble):** `## Summary` (smallest call-tree/Mermaid/diff) | `## Evidence` (**Before** fail -> **After** passing test/UI proof) | `## Merge Danger` (**Door**: two-way vs one-way + **Blast Radius**).
