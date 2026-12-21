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

1. **Root-Cause Debugging ([`systematic-debugging`](./systematic-debugging/SKILL.md)):** Build a `<5s` red-capable loop (`<REDACTED>` secrets), trace contracts bottom-up, minimize repro, test `3–5` ranked hypotheses, fan out `3+` independent failures via [`subagent-delegation`](../architecture-planning/subagent-delegation/SKILL.md), fix across Entry/Domain/Storage Defense-in-Depth layers, and stop at 3 failed fixes.
2. **Vertical-Slice Seam TDD ([`tdd-testing-anti-patterns`](./tdd-testing-anti-patterns/SKILL.md)):** Agree public seams upfront and slice 1 red test at a time; ban mocking theater, side-channel DB peeks, tautologies, and schema-drifted mocks; enforce condition-based waiting and shared-assumption test-ROI checks.
3. **E2E, DevTools, A11y, Contract, Concurrency & Property ([`webapp-qa-testing`](./webapp-qa-testing/SKILL.md) & [`browser-devtools`](./browser-devtools/SKILL.md)):** Use semantic Playwright locators + `@axe-core/playwright`, zero hard sleeps, isolated profiles, live Chrome DevTools snapshot/CSS/network/cookie/LCP/memory inspection, OpenAPI schema contract checks, parallel race bursts, `hypothesis`/`fast-check` properties, and 80-line tailed CI log triage.
4. **Load & Smoke Verification ([`load-smoke-testing`](./load-smoke-testing/SKILL.md)):** Pass a `<60s` non-destructive smoke gate first; run targeted `k6` profiles (average, stress, spike, soak, open-model `ramping-arrival-rate` breakpoint) with per-endpoint SLO thresholds on non-prod environments.
5. **Dependencies, PII/Secrets & Security ([`dependency-audit`](./dependency-audit/SKILL.md), [`pii-secret-scan`](./pii-secret-scan/SKILL.md) & [`security` / `/security`](./security-audit/SKILL.md)):** Scan CVEs, pinned lockfiles, staleness, and `<50`-line dep bloat; block hardcoded keys, `NEXT_PUBLIC_*` secret leaks, and log/DTO PII exposure; map untrusted entries & centralized auth middleware and apply 4-gate refutation before reporting security issues.
6. **Pre-Commit & SonarQube Gate ([`precommit-sonarqube-gate`](./precommit-sonarqube-gate/SKILL.md)):** Run stack lint, typecheck, build, coverage (`>=80%`), secret/vuln scans, Sonar Clean-As-You-Code idioms, and diff floor checks with fresh-run verification evidence.
7. **Unbiased Fresh-Context QA & Full Audit ([`/audit`](./audit/SKILL.md)):** On Tier 2/3 changes, spawn a fresh `research`, `self`, or `browser` subagent with **only** spec + `git diff` to verify Stage 1 (Spec/Contracts) and Stage 2 (QA/Security/Gates); for full-repo or launch-readiness sweeps, run `/audit`.
