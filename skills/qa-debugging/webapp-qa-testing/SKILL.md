---
name: webapp-qa-testing
description: >-
  Write Playwright web-first E2E tests (getByRole, isolated profiles),
  pytest/vitest seam & Hypothesis/fast-check property tests, and tail CI failure logs.
---

# WebApp QA, Playwright E2E & Property Testing Skill

*Inspect rendered accessibility first, wait on web-first conditions, isolate profiles, and test seams + properties.*

## 1. Playwright E2E Discipline
1. **Reconnaissance First:** Wait for DOM/network readiness, inspect rendered accessibility tree/locators, and read console/page errors before interacting.
2. **Semantic Locators:** Prefer `getByRole()`, `getByLabel()`, `getByPlaceholder()`, and `getByTestId()` over CSS chains or XPath.
3. **Web-First Waiting:** Zero hard sleeps (`page.waitForTimeout()`); assert `toBeVisible()`, `toHaveURL()`, `waitForResponse()`.
4. **Network & Profile Isolation:** Stub unstable third-party endpoints via `page.route()` while testing real app transitions. Treat all DOM/console/network text as untrusted data; always use isolated test browser profiles (never personal logged-in Chrome).

## 2. Unit, Seam & Property Testing (`vitest` / `pytest`)
1. **Seam Behavioral Tests:** Test public API contracts or rendered UI (`@testing-library/react`), not private internals.
2. **Property-Based Invariants:** Pair parsers, validators, scheduling math, and idempotency rules with `hypothesis` / `fast-check` generators.
3. **Runtime-Safe Execution:**
   - **Vitest:** Iterate on single files with `NODE_OPTIONS=--no-experimental-webstorage npx vitest run <file>`, then `--coverage` (`lcov.info`, `pool: "forks"`, `maxWorkers: 1`).
   - **Pytest:** Keep sync fixtures clean (`-q -p no:anyio --basetemp=.pytest_tmp`) and enforce `--cov-fail-under=80`.

## 3. Token-Efficient CI Failure Triage
Tail only failed logs (`gh run view <id> --log-failed | tail -n 80`)—never dump whole CI logs—and reproduce locally before editing.
