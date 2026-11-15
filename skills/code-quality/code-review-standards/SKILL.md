---
name: code-review-standards
description: >-
  Two-axis PR/diff code review (Standards vs Spec), load-calibrated failure
  verification, Fowler smell baseline, and anti-sycophancy handling (distilled
  from addyosmani/agent-skills, obra/superpowers, getsentry/skills,
  DietrichGebert/ponytail, and mattpocock/skills code-review & retro). Activate
  when reviewing code, auditing PR diffs, or responding to review feedback.
---

# Two-Axis Code Review, Load Risk & Engineering Standards Skill

*Audit Spec compliance and Coding Standards separately—judge scale against real load, and never report without a concrete failure case.*

## 1. Two-Axis Diff Review (`mattpocock/skills/code-review` + `ponytail-review`)
Confirm non-empty `git diff <base>...HEAD`, trace callers of changed signatures + state expected load (`single-user` vs `concurrent prod`), then evaluate both axes separately:
- **Axis A — Spec Compliance:** Report missing/partial requirements, unrequested YAGNI scope creep, and semantic spec mismatches.
- **Axis B — Standards, Load Risk & Smells (Strict Priority):**
  1. **Correctness & Edge Cases:** Broken callers, empty/zero/last-item/tz bugs, missing branch tests on risky logic.
  2. **Security, Floor & Data Loss:** Missing validation/BOLA checks, secrets, swallowed errors, out-of-order writes/missing txns, `S5852` ReDoS, and **bar-lowering diff cheats** (lowered thresholds, `.skip`/deleted tests/stripped assertions, new `@ts-ignore`/`eslint-disable`/`nosemgrep`, `TODO`/empty `catch` stubs).
  3. **Scale & $O(n)$ Efficiency:** Check-then-write races, $O(n^2)$ loops, N+1/per-item queries, unbounded memory, shared per-process state.
  4. **Fowler Smell Baseline *(Repo Standards Override; Skip Tooling-Enforced)*:** *Mysterious Name, Duplicated Code, Feature Envy, Data Clumps, Primitive Obsession, Repeated Switches, Shotgun Surgery, Divergent Change, Speculative Generality, Message Chains, Middle Man, Refused Bequest*.
- **Evidence & Intent Filter:** No vague *"consider"* worries—every finding needs a concrete failing input + impact (`if skipped`). Ignore `shortcut: <limit>, <trigger>` comments below expected load; grep dynamic refs before calling code unused; convert mechanical bugs into linter/CI rules (`retro`).

## 2. Token-Efficient Review Output Format
Group under `## Standards` and `## Spec` using `- **[CRITICAL | REQUIRED | OPTIONAL]** path:line — Problem (concrete case + impact) -> Minimal fix` (skip empty sections and praise fluff).

## 3. Receiving Code Review (`obra/superpowers/receiving-code-review`)
1. **Verify Before Agreeing (Zero Sycophancy):** Check code/tests first—never agree blindly.
2. **Push Back With Evidence:** Cite `file:line` invariants or expected load if a comment breaks correctness or YAGNI.
3. **Batch & Verify Fixes:** Apply valid fixes surgically and re-run targeted tests before closing.
