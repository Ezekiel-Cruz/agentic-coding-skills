---
name: qa
description: >-
  Master QA, Debugging, TDD, Unbiased Subagent Verification & SonarQube workflow
  orchestrating 4-phase cross-layer root-cause debugging (systematic-debugging),
  seam-first TDD & anti-mocking-theater rules (tdd-testing-anti-patterns),
  Vitest/Pytest/Property & Playwright E2E testing (webapp-qa-testing), and
  pre-commit/pre-push + SonarQube Quality Gate verification
  (precommit-sonarqube-gate). Invoke via /qa or when fixing bugs, writing tests,
  or running unbiased QA/pre-commit/Sonar checks.
---

# Workflow: QA, Debugging, Seam TDD, Unbiased Subagent Gate & SonarQube (`/qa`)

*Trace root causes across layers, test real behavior at public seams (zero mocking theater), verify with an unbiased fresh-context subagent, and pass every pre-commit & SonarQube gate.*

## Workflow Execution Steps
Execute in order when diagnosing bugs, writing tests, or preparing code for commit/PR:

1. **4-Phase Cross-Layer Debugging & Defense-in-Depth (`systematic-debugging`):** Reproduce single failing test first; trace across `Client -> Router/Schema -> Service -> Repository/Model/Migration -> Tests`; enforce **Defense-in-Depth** (entry schema + service guard + DB constraint), **Rule of 3 failed fixes hard stop**, and disposable DB safety (`-p no:anyio`). See [`./systematic-debugging/SKILL.md`](./systematic-debugging/SKILL.md).
2. **Seam-First TDD, Anti-Patterns & Flaky-Test Elimination (`tdd-testing-anti-patterns`):** Follow strict Red-Green-Refactor at public module seams; **never test mock behavior ("mocking theater")**, never add test-only methods to production code, and never use schema-drifted mocks; use condition-based polling instead of `sleep` and verify 100% branch coverage on `git diff`. See [`./tdd-testing-anti-patterns/SKILL.md`](./tdd-testing-anti-patterns/SKILL.md).
3. **Unit, Property & Playwright E2E Testing (`webapp-qa-testing`):** Pair `pytest`/`vitest` seam tests with property generators (`hypothesis`/`fast-check`); run single Vitest files with `NODE_OPTIONS=--no-experimental-webstorage`; use Playwright semantic locators (`getByRole`) and **zero `waitForTimeout()`**. See [`./webapp-qa-testing/SKILL.md`](./webapp-qa-testing/SKILL.md).
4. **Pre-Commit, Pre-Push & SonarQube Gate (`precommit-sonarqube-gate`):** Run exact Python Backend (`ruff`, `uv export` diff, `pytest --cov --cov-fail-under=80`, `gitleaks`, `trivy`) and Next.js/TS Client (`npm run lint`, `prettier --check`, `tsc --noEmit`, `vitest --coverage`, `npm run build`, `gitleaks`, `trivy`) gates + SonarQube Clean-As-You-Code idioms (`Readonly<Props>`, `globalThis`, Cognitive Complexity <= 15, linear O(n) validators). See [`./precommit-sonarqube-gate/SKILL.md`](./precommit-sonarqube-gate/SKILL.md).
5. **Unbiased Fresh-Context Subagent Verification (`subagent-driven-development` + `cloudflare/security-audit-skill`):** For Tier 2/Tier 3 changes, spawn a fresh `research` or `self` subagent via `invoke_subagent` (or `browser` subagent for live UI flows) passing **ONLY** the original spec + `git diff` (no author rationalizations) to independently verify **Stage 1: Spec & Contract Compliance** and **Stage 2: QA, Anti-Mocking & SonarQube Gate**.
