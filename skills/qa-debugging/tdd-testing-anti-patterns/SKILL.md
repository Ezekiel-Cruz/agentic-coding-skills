---
name: tdd-testing-anti-patterns
description: >-
  Strict Red-Green-Refactor TDD at public module seams, anti-mocking-theater
  rules, condition-based waiting for flaky tests, and diff-coverage auditing
  (distilled from obra/superpowers test-driven-development, testing-anti-patterns,
  & condition-based-waiting, plus mattpocock/skills tdd). Activate when writing
  tests, implementing features test-first, fixing flaky tests, or auditing test
  quality.
---

# Seam-First TDD, Anti-Patterns & Flaky-Test Elimination Skill

*Test real behavior at public seams. Never test that a mock called a mock. Poll conditions—never sleep.*

## 1. Seam-First Red-Green-Refactor (`obra/superpowers/test-driven-development` + `mattpocock/skills/tdd`)
1. **Red First (Prove the Test Can Fail):** Write or update the test at the **public module seam** (exported service function, HTTP router contract, or rendered component via `@testing-library/react`) and run it to confirm it fails for the expected reason *before* writing implementation code.
2. **Green (Minimal Implementation):** Write the smallest code required to pass the failing test without adding speculative branches.
3. **Refactor Under Green:** Clean up duplication and complexity only while tests stay green.

## 2. The 4 Forbidden Testing Anti-Patterns (`obra/superpowers/testing-anti-patterns`)
1. **Never Test Mock Behavior ("Mocking Theater"):** Never mock the system under test or assert solely that an internal mock was called (`expect(mockRepo.save).toHaveBeenCalled()`). Mock **only** external I/O boundaries (third-party HTTP APIs, SMTP, payment gateways, clock/UUIDs) and assert on real returned outputs, state transitions, or DB rows.
2. **Never Add Test-Only Methods to Production Code:** Do not pollute production classes or APIs with `_resetForTesting()` or test-only hooks; use dependency injection or fixture teardown instead.
3. **Never Use Incomplete / Schema-Drifted Mocks:** When mocking an external response or API payload, validate it against the real Pydantic/Zod schema or OpenAPI contract so tests never pass on fake field names.
4. **Never Write Tautological / Snapshot-Only Tests:** Every test must assert a specific behavioral invariant, error code, or edge boundary (`null`, empty, unauthorized `403`, duplicate `409`).

## 3. Flaky-Test Elimination & Diff Coverage Audit (`condition-based-waiting`)
1. **Condition-Based Waiting Over `sleep`:** Never use `setTimeout`, `time.sleep()`, or `page.waitForTimeout()` in tests. Poll for explicit state predicates (`waitFor(() => expect(...))`, `expect.poll()`, or deterministic fake timers `vi.useFakeTimers()`).
2. **Diff Branch Audit:** Before finishing, inspect `git diff` and verify every new branch (`Happy Path`, `Validation/Auth Error`, and `Boundary/Idempotency Edge`) has a corresponding test assertion.
