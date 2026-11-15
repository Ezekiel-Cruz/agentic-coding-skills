---
name: precommit-sonarqube-gate
description: >-
  Pre-commit, pre-push, CI quality gate, and SonarQube Clean-As-You-Code
  verification (distilled from SonarSource/sonarqube-cli,
  cloudflare/security-audit-skill, and obra/superpowers
  verification-before-completion). Activate before committing, pushing, opening
  PRs, running SonarQube audits, or claiming task completion.
---

# Pre-Commit, CI & SonarQube Quality Gate Skill

*No commit, push, or completion claim without passing pre-commit hooks, SonarQube Clean-As-You-Code checks, and false-positive verification.*

## 1. Pre-Commit & Pre-Push Gate Matrix (Diff-First Execution)
Run fast targeted checks on modified files first, then run the repository's exact pre-commit/pre-push pipeline before finishing:
- **Python Backend (`uv` / `pytest` / `ruff`):**
  1. **Hygiene & Secrets:** `pre-commit run --all-files` (`trailing-whitespace`, `end-of-file-fixer`, `check-yaml`, `check-added-large-files`, `gitleaks`).
  2. **Ruff Lint & Format (Py3.13, 100 chars):** `uv run ruff check --fix src tests && uv run ruff format --check src tests` (rules `E,F,I,B,UP,SIM`).
  3. **Lock Sync (if deps changed):** `uv -q export --format requirements.txt --extra dev --no-hashes --no-header --frozen -o /tmp/req.txt && diff -u requirements.txt /tmp/req.txt`.
  4. **Unit Tests & >=80% Coverage (`pre-push`):** `uv run --project . pytest tests/ --ignore=tests/integration -q -p no:anyio --cov --cov-report=term-missing --cov-report=xml:coverage.xml --cov-fail-under=80`.
  5. **Trivy Security Scan (`pre-push`):** `trivy fs . --severity HIGH,CRITICAL --exit-code 1` (or repo wrapper script).
- **Next.js / TypeScript Client (`npm` / `vitest` / `eslint`):**
  1. **Hygiene, Prettier & ESLint (`pre-commit`):** `npm run lint` + `npm run format -- --check` + `gitleaks` (respecting `.gitleaks.toml`).
  2. **TypeScript & Next.js Build:** `npx tsc --noEmit` (restore any build-mutated `next-env.d.ts`) + `NEXT_TELEMETRY_DISABLED=1 npm run build`.
  3. **Vitest + Coverage (`lcov.info`):** Run targeted test file first, then `NODE_OPTIONS=--no-experimental-webstorage npm run test -- --coverage` (`pool: "forks"`, `maxWorkers: 1`).
  4. **Trivy Security Scan (`pre-push`):** `trivy fs . --severity HIGH,CRITICAL --exit-code 1 --scanners vuln,misconfig,secret`.

## 2. SonarQube Clean-As-You-Code & Security Verification (`SonarSource` + `cloudflare/security-audit-skill`)
Enforce while authoring code so SonarQube PR Quality Gates pass on first scan:
- **Quality Gate Thresholds:** `0` new Bugs, `0` new Vulnerabilities, `0` new Code Smells, `100%` Security Hotspots reviewed, >=80% coverage on new code (`coverage.xml` / `coverage/lcov.info`), `< 3%` duplication, Cognitive Complexity <= 15 per function (flatten via guard clauses).
- **TypeScript / React Sonar Idioms:** Mark all React component props `Readonly<Props>`; use `globalThis` instead of bare `window`; use `Object.hasOwn()`, `String.replaceAll()`, `Number.parseInt(val, 10)`, `RegExp.exec()`; name unused/re-thrown catch bindings `error_`; avoid redundant ARIA roles on native semantic elements (`<section>`, `<nav>`).
- **Security Hotspots & Candidate Verification (`cloudflare/security-audit-skill`):** Never use unbounded backtracking regexes on user/API input (`S5852` ReDoS)—use linear O(n) string checks or cap input length (`maxLength <= 255`); never hardcode secrets (`S2068`). Verify every security/bug finding against actual reachability and data flow (reject speculative false positives).
- **Sonar CLI / MCP Verification:** When SonarQube CLI (`sonar`) or MCP is configured, query active issues/hotspots (`api/qualitygates/project_status`, `api/measures/component`) before closing an audit.

## 3. Anti-Gaming Floor Guard & Iron Law (`constraint-driven-development` + `verification-before-completion`)
- **Diff Floor Guard (`merge-base`..working tree + untracked):** Fail loudly on any bar-lowering move: **(1)** threshold/config edited down in the same PR, **(2)** `.skip` added, test deleted, or assertions stripped, **(3)** new suppression (`@ts-ignore`, `eslint-disable`, `nosemgrep`, `# noqa`, coverage ignore), **(4)** `TODO`/throw stub or empty `catch`, **(5)** undiscussed exception.
- **Coverage Ratchet & Trust Hierarchy:** Hold `>= 80%` on new code; for legacy suites `< 80%`, record today’s baseline and block any drop (`<= 0.5%` tolerance). Require at least one external oracle (`Sonar`/`Trivy`/`ruff`/`tsc`), not agent-written tests alone.
- **Iron Law of Verification:** Never say "should pass" or rely on earlier runs. Execute verification commands in the current turn, preserve unrelated worktree edits, and report exact commands run, pass/fail counts, and any unverified boundaries.
