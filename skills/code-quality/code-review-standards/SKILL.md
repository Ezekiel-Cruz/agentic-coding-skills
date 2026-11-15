---
name: code-review-standards
description: >-
  Two-axis PR/diff code review (Standards vs Spec), Fowler code smell baseline,
  severity triage, and anti-sycophancy handling (distilled from
  addyosmani/agent-skills, obra/superpowers, getsentry/skills, and
  mattpocock/skills code-review & retro). Activate when reviewing code, auditing
  PR diffs, or responding to review feedback.
---

# Two-Axis Code Review, Fowler Smells & Engineering Standards Skill

*Audit Spec compliance and Coding Standards separately—clean code implementing the wrong spec still fails.*

## 1. Two-Axis Diff Review (`mattpocock/skills/code-review` + `getsentry/skills`)
Confirm non-empty `git diff <base>...HEAD`, then evaluate both axes **separately** (in parallel subagents for Tier 2/3 changes so neither masks the other):
- **Axis A — Spec Compliance:** Report (1) missing/partial requirements, (2) scope creep / YAGNI bloat not requested, and (3) semantic implementation mismatches against the spec/issue.
- **Axis B — Standards, Security & Smells (Strict Priority):**
  1. **Correctness & Edge Cases:** Null/empty bounds, races, partial failures, broken contracts, missing branch tests.
  2. **Security & Trust Boundaries:** Missing validation/BOLA ownership checks, secrets, XSS/injection, `S5852` ReDoS.
  3. **Algorithmic Efficiency & Depth:** $O(n^2)$ nested loops, N+1 queries, shallow wrappers, or drive-by unrelated edits.
  4. **Fowler Smell Baseline *(Judgment Calls — Documented Repo Rules Override; Skip Tooling-Enforced)*:** *Mysterious Name, Duplicated Code, Feature Envy, Data Clumps, Primitive Obsession, Repeated Switches, Shotgun Surgery, Divergent Change, Speculative Generality, Message Chains, Middle Man, Refused Bequest*.
- **Mechanical vs. Judgment Discipline (`retro`):** Turn repeatable mechanical violations (import boundaries, banned APIs) into linter/pre-commit/CI checks—reserve `CODING_STANDARDS.md` for genuine judgment calls.

## 2. Token-Efficient Review Output Format
Group per axis under `## Standards` and `## Spec` using `- **[CRITICAL | REQUIRED | OPTIONAL]** path:line — Issue + 1–3 line fix` (skip empty sections and praise fluff).

## 3. Receiving Code Review (`obra/superpowers/receiving-code-review`)
1. **Verify Before Agreeing (Zero Sycophancy):** Check code/tests first—never agree blindly.
2. **Push Back With Evidence:** Cite `file:line` invariants if a review comment breaks correctness, perf, or YAGNI.
3. **Batch & Verify Fixes:** Apply valid fixes surgically and re-run targeted tests before closing.
