---
name: tdd-testing-anti-patterns
description: >-
  Write vertical-slice Red-Green-Refactor TDD at public seams; ban mocking
  theater, tautologies, side-channel DB reads, sleep waits; check test ROI.
---

# Seam-First TDD, Anti-Patterns & Flaky-Test Elimination Skill

*Test real behavior at pre-agreed seams—one vertical slice at a time. Never test mocks or mirror SUT formulas.*

## 1. Vertical-Slice Red-Green-Refactor
1. **Pre-Agree Seams & Slice Vertically:** Lock the public seam and bug class first. Write tests 1-at-a-time (`1 red test -> 1 minimal code -> next test`), never horizontal test batches upfront; align assertions with `GLOSSARY.md`.
2. **Green & Refactor Split:** Write only enough code to pass the active test; refactor structure strictly on green.

## 2. Five Forbidden Testing Anti-Patterns
1. **Mocking Theater:** Never mock internal collaborators or assert call counts/order (`toHaveBeenCalled`); inject SDK-style boundary ports (`api.getUser(id)`) and mock only external I/O.
2. **Test-Only Prod Hooks:** Never add `_resetForTesting()` to prod code; use DI or fixture teardown.
3. **Side-Channel Reads:** Assert via public interfaces (`getUser(id)`), not raw internal DB peeks, so refactors stay painless.
4. **Tautological Assertions:** Never recompute expected output with SUT formulas—use independent worked literals or spec invariants.
5. **Schema-Drifted Mocks:** Validate boundary mock payloads against real Pydantic/Zod/OpenAPI schemas.

## 3. Flakes, Test-ROI & Diff Branch Check
1. **Condition-Based Waiting:** Ban `setTimeout`, `time.sleep()`, and `waitForTimeout()`; use explicit polling (`waitFor`, `expect.poll`) or `vi.useFakeTimers()`.
2. **Test-ROI & Shared-Assumption Guard:** When AI writes both code and tests, cross-check against the independent spec so wrong assumptions aren't shared. Keep a test only if it catches a real bug, survives refactors, and isn't redundant with type/integration checks.
3. **Branch Coverage Check:** Verify `git diff` covers `Happy | Validation/Auth Error | Boundary/Idempotency`.
