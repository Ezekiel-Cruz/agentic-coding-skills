---
name: git-commit-message
description: >-
  Structured Git commit messages, atomic commit splitting, push manifests, and
  changelog/history tracking (Conventional Commits + Keep-a-Changelog
  conventions). Activate when crafting commit messages, organizing staged diffs,
  summarizing commits before git push, or generating release/tracking notes.
---

# Git Commit Message & History Tracking Skill (`/git-commit-message`)

*Group changes atomically, explain why in the commit body, cite only verified checks, and summarize every push.*

## 1. Repo Convention Check & Atomic Commit Splitting
1. **Match History First:** Check `git log -n 10 --oneline` and commit hooks (`commitlint`, `.gitmessage`); preserve existing ticket/prefix rules, otherwise use Conventional Commits (`feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `chore`, `build`, `ci`).
2. **Split Unrelated Concerns:** Inspect `git status --short` and `git diff`; group distinct changes into logical commits (`migration`, `core logic`, `tests`, `docs`) with explicit `git add <files>`. Never dump unrelated edits into `wip` or generic *"update files"*.

## 2. High-Signal Commit Message Anatomy (`git diff --cached`)
- **Subject (`<= 72` chars, imperative, no trailing period):** `<type>(<scope>): <behavioral outcome>` (e.g., `fix(auth): reject expired refresh tokens before session rotation`).
- **Body (required beyond trivial 1-file fixes):** Separate with a blank line; cover:
  - **Why:** Bug, incident, constraint, or user goal triggering the change.
  - **What changed:** Terse bullets grounded in `git diff --cached` (never just repeat filenames).
  - **Impact & Risk:** Schema migrations, rollback path, `shortcut:` ceilings, or breaking behavior.
- **Trailers & Verification Honesty:** Add `Closes #id` / `Refs:` / `BREAKING CHANGE:` when applicable. **Never** claim *"tests pass"* or quote check outputs unless executed and observed in this session.

## 3. Well-Documented Push & History Tracking Summary
- **Pre-Push Manifest:** Run `git log --oneline origin/<branch>..HEAD` (or `@{u}..HEAD`) before pushing and report a concise push ledger: `Commits (SHA + subject) | Scope & Risks/Migrations | Exact Checks Run` so every push is auditable in history and chat.
- **Changelog / Milestone Tracking:** When updating `CHANGELOG.md` or tagging a release, group actual commits under `Added`, `Changed`, `Fixed`, and `Breaking` (`Keep a Changelog`)—never invent unverified entries.
