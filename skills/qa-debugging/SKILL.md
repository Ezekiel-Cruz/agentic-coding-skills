---
name: qa
description: >-
  Master QA, Debugging, TDD, Unbiased Subagent Verification & SonarQube workflow
  orchestrating 4-phase cross-layer root-cause debugging (systematic-debugging),
  seam-first TDD & anti-mocking-theater rules (tdd-testing-anti-patterns),
  Vitest/Pytest/Property & Playwright E2E testing (webapp-qa-testing),
  pre-commit/pre-push + SonarQube Quality Gate verification
  (precommit-sonarqube-gate), dependency CVE/maintenance/upgrade audits
  (dependency-audit), and refutation-first OWASP/LLM/CI security audits
  (security-audit / /security). Invoke via /qa or when fixing bugs, writing tests,
  auditing security/dependencies, or running unbiased QA/pre-commit/Sonar checks.
---

# Workflow: QA, Debugging, Seam TDD, Security Audit & SonarQube (`/qa`)

*Trace root causes across layers, test real behavior at public seams (zero mocking theater), refute unreachable security noise, verify with an unbiased fresh-context subagent, and pass every pre-commit & SonarQube gate.*

## Workflow Execution Steps
Execute in order when diagnosing bugs, writing tests, or preparing code for commit/PR:

1. **Root-Cause Debugging & Defense-in-Depth (`systematic-debugging`):** Build a `<5s` red-capable loop first (`<REDACTED>` secrets), minimise repro, test 3–5 ranked falsifiable hypotheses across `UI -> Router -> Service -> Repo -> Tests`, enforce **Defense-in-Depth** + **Rule of 3 Hard Stop**, and verify clean un-minimised re-run. See [`./systematic-debugging/SKILL.md`](./systematic-debugging/SKILL.md).
2. **Vertical-Slice Seam TDD & Anti-Patterns (`tdd-testing-anti-patterns`):** Pre-agree seams and slice 1-test-at-a-time; ban mocking theater, side-channel DB reads, tautological assertions, and schema-drifted mocks; use SDK boundary interfaces + condition-based waiting. See [`./tdd-testing-anti-patterns/SKILL.md`](./tdd-testing-anti-patterns/SKILL.md).
3. **Unit, Property & Playwright E2E Testing (`webapp-qa-testing`):** Pair `pytest`/`vitest` seam tests with property generators (`hypothesis`/`fast-check`); run single Vitest files with `NODE_OPTIONS=--no-experimental-webstorage`; use Playwright semantic locators (`getByRole`) and **zero `waitForTimeout()`**. See [`./webapp-qa-testing/SKILL.md`](./webapp-qa-testing/SKILL.md).
4. **Dependency Health & Security Audit (`dependency-audit` & `security-audit` / `/security`):** Run ecosystem CVE (`npm audit`/`pip-audit`/`govulncheck`) + `trivy` scans and prune unused `<50`-line deps; before pushing auth/API/LLM/CI changes, map untrusted entries & centralized auth middleware and run 4-gate refutation triage (`Confirmed` vs `Needs Validation`). See [`./dependency-audit/SKILL.md`](./dependency-audit/SKILL.md) & [`./security-audit/SKILL.md`](./security-audit/SKILL.md).
5. **Pre-Commit, Pre-Push & SonarQube Gate (`precommit-sonarqube-gate`):** Run exact Python Backend (`ruff`, `uv export` diff, `pytest --cov --cov-fail-under=80`, `gitleaks`, `trivy`) and Next.js/TS Client (`npm run lint`, `prettier --check`, `tsc --noEmit`, `vitest --coverage`, `npm run build`, `gitleaks`, `trivy`) gates + SonarQube Clean-As-You-Code idioms (`Readonly<Props>`, `globalThis`, Cognitive Complexity <= 15, linear O(n) validators). See [`./precommit-sonarqube-gate/SKILL.md`](./precommit-sonarqube-gate/SKILL.md).
6. **Unbiased Fresh-Context Subagent Verification (`subagent-driven-development` + `cloudflare/security-audit-skill`):** For Tier 2/Tier 3 changes, spawn a fresh `research` or `self` subagent via `invoke_subagent` (or `browser` subagent for live UI flows) passing **ONLY** the original spec + `git diff` (no author rationalizations) to independently verify **Stage 1: Spec & Contract Compliance** and **Stage 2: QA, Security & SonarQube Gate**.
