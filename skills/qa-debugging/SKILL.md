---
name: qa
description: >-
  Master QA workflow (/qa): <5s red repro debugging, seam-first TDD, property/contract/Playwright/a11y
  & k6 load/smoke tests, /dependency-audit, /security, SonarQube gates, and unbiased QA.
---

# Workflow: QA, Debugging, Seam TDD, Security, Load & SonarQube (`/qa`)

*Prove failures locally, test real seams/contracts/races, verify load & smoke SLOs, refute security noise, pass gates, and verify without bias.*

## Workflow Execution Steps
Execute matching phases when debugging, writing tests, or preparing to ship:

1. **Root-Cause Debugging ([`systematic-debugging` / `/debug`](./systematic-debugging/SKILL.md)):** Preserve volatile state, `<5s` red loop (`<REDACTED>`), backward trace to emitter, `3–5` hypotheses, fan out `3+` bugs (`subagent-delegation`), Defense-in-Depth, Rule of 3 + retry-loop stop.
2. **Vertical-Slice Seam TDD ([`tdd-testing-anti-patterns`](./tdd-testing-anti-patterns/SKILL.md)):** Agree public seams; slice 1 red test at a time; ban mocking theater/tautologies; enforce condition-based waiting and test-ROI checks.
3. **E2E, DevTools, A11y & Contracts ([`webapp-qa-testing`](./webapp-qa-testing/SKILL.md) & [`browser-devtools`](./browser-devtools/SKILL.md)):** Semantic Playwright locators + `@axe-core/playwright`, zero sleeps, isolated profiles, live Chrome DevTools inspection, OpenAPI contracts, parallel races, `hypothesis`/`fast-check`, 80-line CI logs.
4. **Mandatory Smoke & Load Gate ([`load-smoke-testing`](./load-smoke-testing/SKILL.md)):** **Always evaluate on HTTP/API/UI changes:** run `<60s` non-destructive smoke gate against local/staging when runnable + targeted `k6` profiles (`ramping-arrival-rate`, SLO thresholds) on API/perf/concurrency paths—or explicitly report `Skipped: <reason>` (never silently skip).
5. **Deps, PII/Secrets & Security ([`dependency-audit`](./dependency-audit/SKILL.md), [`pii-secret-scan`](./pii-secret-scan/SKILL.md) & [`/security`](./security-audit/SKILL.md)):** Scan CVEs/lockfiles, block hardcoded keys/`NEXT_PUBLIC_*`/DTO PII leaks, map entries + auth middleware, and apply 4-gate refutation.
6. **Pre-Commit & SonarQube Gate ([`precommit-sonarqube-gate`](./precommit-sonarqube-gate/SKILL.md)):** Run lint, typecheck, build, `>=80%` coverage, secret/vuln scans, Sonar idioms, and diff floor checks.
7. **Unbiased QA & Full Audit ([`/audit`](./audit/SKILL.md)):** Spawn fresh `research`/`self`/`browser` subagent (`spec + git diff` only) for Tier 2/3 Stage 1+2 verification; run `/audit` for full-repo/launch readiness.
