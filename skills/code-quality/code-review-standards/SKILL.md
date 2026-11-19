---
name: code-review-standards
description: >-
  Run 2-axis PR/diff reviews (Spec vs. Standards), verify load/failure cases,
  check Fowler smells, catch floor cheats, and respond without sycophancy.
---

# Two-Axis Code Review, Load Risk & Engineering Standards Skill

*Audit Spec and Standards separately—calibrate against real load, never report without a concrete failure case.*

## 1. Two-Axis Diff Review
Verify non-empty `git diff <base>...HEAD`, trace callers of changed signatures (querying `graphify-out/` first if indexed), state expected load (`single-user` vs `concurrent prod`), then evaluate independently:
- **Axis A — Spec Compliance:** Missing/partial requirements, unrequested YAGNI scope creep, semantic spec mismatches.
- **Axis B — Standards, Load & Smells (Strict Priority):**
  1. **Correctness, Contracts & Config Drift:** Broken callers, `empty/zero/last-item/tz` bugs, missing branch tests on risky logic, unversioned breaking API/schema shifts (removed/renamed fields, narrowed enums), and new env vars missing from `.env.example`/runbooks.
  2. **Security, Floor & Data Loss:** Missing validation/BOLA, secrets, swallowed errors, out-of-order writes/missing txns, ReDoS (`S5852`), and bar-lowering diff cheats per [`precommit-sonarqube-gate`](../../qa-debugging/precommit-sonarqube-gate/SKILL.md).
  3. **Scale & Concurrency:** Check-then-write races, $O(n^2)$ loops, N+1/per-item queries, unbounded memory, shared per-process state.
  4. **Fowler Smells *(Repo Standards Override; Skip Linter-Enforced)*:** *Mysterious Name, Duplicated Code, Feature Envy, Data Clumps, Primitive Obsession, Repeated Switches, Shotgun Surgery, Divergent Change, Speculative Generality, Message Chains, Middle Man, Refused Bequest*.
- **Evidence & Intent Filter:** No vague *"consider"* notes—every issue needs a failing input + impact. Respect `shortcut: <limit>, <trigger>` below expected load; grep dynamic refs before calling code unused; convert mechanical bugs into linter/CI rules.

## 2. Output Format & Receiving Review
- **Format:** Group under `## Standards` and `## Spec` (omit empty headings/praise): `- **[CRITICAL | REQUIRED | OPTIONAL]** path:line — Problem (concrete case + impact) -> Minimal fix`.
- **Receiving Feedback (Zero Sycophancy):** Verify against actual code/tests first; push back with `file:line` or load facts if a note breaks correctness/YAGNI; batch valid fixes and re-run targeted tests.
