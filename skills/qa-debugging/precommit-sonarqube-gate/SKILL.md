---
name: precommit-sonarqube-gate
description: >-
  Pass pre-commit/pre-push checks, SonarQube Clean-As-You-Code gates (>=80%
  coverage, complexity <=15, ReDoS S5852), diff floor guards, and live verification.
---

# Pre-Commit, CI & SonarQube Quality Gate Skill

*Verify modified files fast first, run project gates, satisfy SonarQube Clean-As-You-Code, and block diff floor cheats.*

## 1. Pre-Commit & Pre-Push Gate Order (Manifest-Driven)
Detect active tooling from repo configs (`.pre-commit-config.yaml`, `Makefile`, `pyproject.toml`, `package.json`, `go.mod`, `Cargo.toml`); run fast checks on changed files first, then full gates:
1. **Hygiene & Secrets:** `pre-commit run --all-files` / formatting check + `gitleaks` (respecting `.gitleaks.toml` and [`pii-secret-scan`](../pii-secret-scan/SKILL.md); never commit `.DS_Store`, oversized binaries, PII, or secrets).
2. **Lint, Typecheck & Build:**
   - **Python (`uv`/`ruff`):** `uv run ruff check --fix src tests && uv run ruff format --check src tests` (`E,F,I,B,UP,SIM`; `Py3.13`, 100 chars); if deps changed and `requirements.txt` is tracked, diff `uv -q export --format requirements.txt --extra dev --no-hashes --no-header --frozen`.
   - **TS/Next.js (`npm`):** `npm run lint` + `npm run format -- --check` + `npx tsc --noEmit` (restore any build-touched `next-env.d.ts`) + `NEXT_TELEMETRY_DISABLED=1 npm run build`.
   - **Other stacks:** Run equivalent native formatter, linter, typecheck, and build (`gofmt`/`golangci-lint`, `cargo clippy`).
3. **Tests & Coverage (`>= 80%`):** Execute unit/seam suite (`--cov-report=term-missing --cov-report=xml:coverage.xml --cov-fail-under=80` / `vitest --coverage`; enforce flags in [`webapp-qa-testing`](../webapp-qa-testing/SKILL.md)).
4. **Vuln & Misconfig Scan:** `trivy fs . --severity HIGH,CRITICAL --scanners vuln,misconfig,secret --exit-code 1` (or repo wrapper).

## 2. SonarQube Clean-As-You-Code & Reachability
- **Quality Gate Targets:** `0` new Bugs/Vulnerabilities/Code Smells, `100%` Security Hotspots reviewed, `>= 80%` new-code coverage (`coverage.xml`/`lcov.info`), `< 3%` duplication, Cognitive Complexity `<= 15`.
- **TS / React Idioms:** `Readonly<Props>`, `globalThis` (over `window`), `Object.hasOwn()`, `String.replaceAll()`, `Number.parseInt(v, 10)`, `RegExp.exec()`, unused catch binding `error_`, and no redundant ARIA roles on native semantic HTML.
- **Hotspots & Verification:** Ban backtracking regexes on untrusted input (`S5852` ReDoS—use linear $O(n)$ checks or `maxLength <= 255`) and hardcoded secrets (`S2068`). Trace reachability/data flow to reject false positives; query Sonar CLI/MCP (`api/qualitygates/project_status`, `api/measures/component`) if configured.

## 3. Anti-Gaming Floor Guard & Iron Law
- **Block Any Bar-Lowering Diff (`merge-base`..worktree + untracked):** Reject lowered gate thresholds, added `.skip`/deleted tests/stripped assertions, new suppressions (`@ts-ignore`, `eslint-disable`, `nosemgrep`, `# noqa`, coverage ignores), `TODO`/throw stubs or empty `catch`, and undiscussed exceptions.
- **Coverage Ratchet & External Oracle:** Hold `>= 80%` new code (or prevent `> 0.5%` drop on legacy `< 80%` suites); require `>= 1` external oracle (`Sonar`/`Trivy`/`ruff`/`tsc`), not self-written tests alone.
- **Iron Law:** Run checks in the current turn before claiming pass; preserve unrelated worktree edits; report exact commands, counts, and unverified scope.
