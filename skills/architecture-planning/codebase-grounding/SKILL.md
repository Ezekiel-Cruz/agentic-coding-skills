---
name: codebase-grounding
description: >-
  Trace feature runtime flows (How), git/ADR history (Why), and interrupted
  session state (Recall) read-only before editing unfamiliar or multi-day code.
---

# Codebase Grounding: How, Why, Recall & Teach (`/codebase-grounding`)

*Understand runtime flow and historical intent before touching unfamiliar code, and recover paused work cleanly.*

## 1. Pre-Edit Grounding (`How` & `Why` — Read-Only)
1. **How (Runtime Flow):** Trace entry point -> types/contracts -> state/I/O transitions with exact `file:line` citations (check `graphify-out/` first if indexed; use a `research` subagent only for `10+` unfamiliar files).
2. **Why (Historical Intent):** Run `git log -n 10 --oneline -- <path>` or `git log -S "<symbol>" -p` and check `docs/adr/` / `GLOSSARY.md` to confirm whether odd constants, retries, or guards protect active invariants before altering them.

## 2. Interrupted Session Recovery (`Recall`)
When resuming multi-day or interrupted work, reconstruct current truth before acting:
- Inspect `git status -s`, `git log -n 5 --oneline`, active plan artifacts, and recent transcript summaries rather than guessing from stale memory.

## 3. Output Format (`Teach`)
Return a strictly `<20`-line grounded capsule: `How (file:line flow) | Why (git/ADR constraints) | Current State & Next Step`—citing only observed paths, symbols, and commits.
