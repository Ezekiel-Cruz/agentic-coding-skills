---
name: git
description: >-
  Safe git pull/fetch synchronization, history-aware merge/rebase conflict
  resolution, and pre-push verification (distilled from addyosmani/agent-skills
  git-workflow-and-versioning, obra/superpowers finishing-a-development-branch,
  and aihero resolving-merge-conflicts). Invoke via /git or when pulling,
  pushing, committing, or resolving merge conflicts.
---

# Git Sync, Push/Pull & Merge Conflict Resolution Skill (`/git`)

*Inspect dirty state before pulling, read both histories before resolving conflicts, and pass pre-push gates before pushing.*

## 1. Safe Pull & Branch Sync (`git-workflow-and-versioning`)
1. **Inspect Worktree First:** Run `git status --short` and `git branch --show-current` before any pull or checkout. Never clobber or discard uncommitted user edits—stash (`git stash push -u -m "wip"`) or keep unrelated files untouched.
2. **Fetch & Clean Pull:** Run `git fetch --prune origin`. Prefer `git pull --ff-only` (or `git pull --rebase` on local feature branches) so history stays linear without noisy merge commits.

## 2. History-First Merge Conflict Resolution (`resolving-merge-conflicts`)
When a pull, merge, or rebase hits conflicts, never guess or blindly pick `--ours` / `--theirs`:
1. **List Conflicted Files:** Run `git diff --name-only --diff-filter=U` to scope exact conflicted files.
2. **Read Both Intents (`git log --merge`):** For each conflicted file, run `git log --merge --oneline -p -- <file>` (using `merge.conflictStyle=zdiff3` mentally) to see *why* `HEAD` and the incoming branch each modified the block.
3. **Synthesize & Verify:**
   - If both sides added/fixed complementary logic (e.g., new imports, fields, routes, or tests), **preserve and integrate both**.
   - If the two sides directly contradict on business logic or schema behavior, **ask the user before choosing a winner**.
4. **Zero Marker & Test Gate:** Run `git diff --check` (proving zero leftover `<<<<<<<`, `=======`, `>>>>>>>` markers and no whitespace errors), run targeted tests/typecheck on the resolved files, then stage (`git add <files>`) and finish (`git merge --continue` or `git rebase --continue`).

## 3. Atomic Commit & Pre-Push Gate (`finishing-a-development-branch`)
1. **Stage Surgically:** Stage only task-related files (`git add <specific-files>`)—never `git add .` blindly when `.env`, build artifacts, or unrelated worktree edits exist.
2. **Conventional Commit:** Write a concise message (`feat:`, `fix:`, `refactor:`, `test:`, `chore:`) explaining *why* the change was made.
3. **Pre-Push Verification & Safe Push:**
   - Ensure pre-commit / pre-push quality checks (`/precommit-sonarqube-gate`) pass before pushing.
   - Push with `git push -u origin <branch>`. **Never run `git push --force`** on `main`/`dev`; use `--force-with-lease` only on private feature branches when explicitly requested.
