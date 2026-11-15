---
name: systematic-debugging
description: >-
  Debug failures across UI -> API -> Repo via <5s red repro loops, flake
  amplification, minimization, 3-5 hypotheses, Defense-in-Depth, and Rule of 3.
---

# Systematic Debugging, Tight Loops & Defense-in-Depth Skill

*Prove failures cleanly first, minimise the input, falsify ranked hypotheses, and harden every crossed boundary.*

## 1. Tight Red-Capable Feedback Loop & Minimization
Never guess or patch before reproducing the exact failure:
1. **Build `<5s` Deterministic Loop:** Seam test -> `curl` -> CLI fixture diff -> headless browser -> trace replay -> `git bisect run`; amplify flakes (`100x` loop, fixed RNG seed, timing stress). If un-reproducible, request logs/env rather than guessing. **Mask secrets/tokens as `<REDACTED>`.**
2. **Bottom-Up Trace & Minimise:** Read stack traces from innermost frame across `UI -> Router/Schema -> Service -> Repo/Migration`; strip non-essential inputs; capture perf profiler baselines before fixing slowdowns.
3. **3–5 Ranked Falsifiable Hypotheses:** State *"If X, changing Y removes symptom"*, probe one variable cleanly via debugger or `[DEBUG-<id>]` logs, and write a failing seam regression test first.
4. **Rule of 3 & Cleanup Gate:** Revert failed attempts before trying the next hypothesis; **at 3 failed fixes, STOP coding** and realign with the user. Before closing: delete `[DEBUG-...]` logs/temp harnesses, verify the regression test + **un-minimised** Phase 1 repro pass.

## 2. Defense-in-Depth Boundary Hardening
When bad state or unauthorized data crosses layers, fix all 3 boundaries: **(1) Entry** (UI + API Pydantic/Zod validation), **(2) Domain Service** (ownership/business invariants), and **(3) Storage** (`NOT NULL`, `UNIQUE`, `CHECK`, FK).

## 3. Isolated Test Environment Fidelity
Run debug/regression DB checks strictly against disposable test DBs (never prod/shared dev), preserving project test runtime flags (`webapp-qa-testing`).
