---
name: qa
description: >-
  Master QA workflow (/qa): <5s red repro debugging, seam-first TDD, property &
  Playwright E2E tests, /dependency-audit, /security, SonarQube gates, and unbiased QA.
---

# Workflow: QA, Debugging, Seam TDD, Security Audit & SonarQube (`/qa`)

*Prove failures locally first, test real seams, refute false-positive security noise, pass project gates, and verify without bias.*

## Workflow Execution Steps
Execute matching phases when debugging, writing tests, or preparing to ship:

1. **Root-Cause Debugging ([`systematic-debugging`](./systematic-debugging/SKILL.md)):** Build a `<5s` red-capable loop (`<REDACTED>` secrets), trace contracts bottom-up, minimize repro, test `3–5` ranked hypotheses, fix across Entry/Domain/Storage Defense-in-Depth layers, and stop at 3 failed fixes.
2. **Vertical-Slice Seam TDD ([`tdd-testing-anti-patterns`](./tdd-testing-anti-patterns/SKILL.md)):** Agree public seams upfront and slice 1 red test at a time; ban mocking theater, side-channel DB peeks, tautologies, and schema-drifted mocks; enforce condition-based waiting and shared-assumption test-ROI checks.
3. **Property & Playwright E2E ([`webapp-qa-testing`](./webapp-qa-testing/SKILL.md)):** Use semantic Playwright locators, zero hard sleeps, isolated profiles, `hypothesis`/`fast-check` properties on parsers/invariants, and 80-line tailed CI log triage.
4. **Dependencies & Security ([`dependency-audit`](./dependency-audit/SKILL.md) & [`security` / `/security`](./security-audit/SKILL.md)):** Scan CVEs, pinned lockfiles, staleness, and `<50`-line dep bloat; map untrusted entries & centralized auth middleware and apply 4-gate refutation before reporting security issues.
5. **Pre-Commit & SonarQube Gate ([`precommit-sonarqube-gate`](./precommit-sonarqube-gate/SKILL.md)):** Run stack lint, typecheck, build, coverage (`>=80%`), secret/vuln scans, Sonar Clean-As-You-Code idioms, and diff floor checks with fresh-run verification evidence.
6. **Unbiased Fresh-Context QA:** On Tier 2/3 changes, spawn a fresh `research`, `self`, or `browser` subagent with **only** spec + `git diff` to verify Stage 1 (Spec/Contracts) and Stage 2 (QA/Security/Gates).
