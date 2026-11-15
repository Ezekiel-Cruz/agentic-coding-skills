---
name: tdd-testing-anti-patterns
description: >-
  Strict vertical-slice Red-Green-Refactor TDD at pre-agreed seams, anti-mocking
  & anti-tautology rules, condition-based waiting, and SDK-style boundary mocks
  (distilled from obra/superpowers & mattpocock/skills tdd). Activate when
  writing tests, implementing test-first, fixing flaky tests, or auditing tests.
---

# Seam-First TDD, Anti-Patterns & Flaky-Test Elimination Skill

*Test real behavior at pre-agreed seams—one vertical slice at a time. Never test mocks or recompute SUT formulas.*

## 1. Vertical-Slice Red-Green-Refactor (`obra/superpowers` + `mattpocock/skills/tdd`)
1. **Pre-Agree Seams & Slice Vertically:** Confirm the public seam and what it catches first. Write tests **vertically** (`1 failing test -> 1 minimal code -> next test`), never horizontal batches of imagined tests upfront; align assertions with `GLOSSARY.md`.
2. **Green & Refactor Split:** Write only enough code to pass the single red test; defer structural refactoring until tests are green.

## 2. The 5 Forbidden Testing Anti-Patterns (`testing-anti-patterns` + `tdd/tests.md`)
1. **Never Test Mock Behavior ("Mocking Theater"):** Never mock internal collaborators or assert call-counts/order (`expect(mockRepo.save).toHaveBeenCalled()`). Inject SDK-style boundary interfaces (`api.getUser(id)` vs generic `api.fetch(url)` switchboards) cleanly and mock **only** external I/O boundaries.
2. **Never Add Test-Only Methods to Production Code:** Use DI or fixture teardown instead of `_resetForTesting()` hooks.
3. **Never Bypass the Public Seam (Side-Channel Reads):** Verify outcomes through the public retrieval interface (`getUser(id)`), not raw internal DB peeks, so tests survive internal refactors.
4. **Never Write Tautological Assertions:** Never recompute expected values using the same formula as the code (`expect(sum(a)).toBe(a.reduce(...))`)—assert independent worked literals or spec invariants.
5. **Never Use Schema-Drifted Mocks:** Validate boundary mock payloads against the real Pydantic/Zod schema or OpenAPI contract.

## 3. Flaky-Test Elimination, Test-ROI & Diff Audit (`condition-based-waiting` + `test-value`)
1. **Condition-Based Waiting Over `sleep`:** Never use `setTimeout`, `time.sleep()`, or `page.waitForTimeout()`. Poll explicit predicates (`waitFor`, `expect.poll`) or use `vi.useFakeTimers()`.
2. **Test-ROI & Shared-Assumption Guard (`test-value`):** When AI writes both implementation and tests, verify they do not share the same wrong assumption by checking against the independent spec/contract. Before keeping a test, confirm: *(a)* what real bug fails it, *(b)* equivalent refactors stay green, and *(c)* existing type/integration checks don't already cover it (remember: mocks verify dispatch, not real path behavior).
3. **Diff Branch Audit:** Inspect `git diff` to ensure every new branch (`Happy`, `Auth/Validation Error`, `Boundary/Idempotency`) is verified.
