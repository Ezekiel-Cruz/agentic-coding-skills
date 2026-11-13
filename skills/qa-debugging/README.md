# QA, Debugging, Seam TDD & SonarQube Skill Set (`qa-debugging/`)

A 4-part QA, debugging, test-driven development, and pre-commit/SonarQube quality gate suite distilled from **`obra/superpowers`**, **`mattpocock/skills`**, **`cloudflare/security-audit-skill`**, and **`SonarSource/sonarqube-cli`**.

---

## Included Skills & Execution Flow

```mermaid
flowchart LR
    A["1. systematic-debugging<br/>(4-Phase Root Cause, Defense-in-Depth & Rule of 3)"] --> B["2. tdd-testing-anti-patterns<br/>(Seam TDD, Zero Mocking Theater & Condition Waiting)"]
    B --> C["3. webapp-qa-testing<br/>(Vitest/Pytest, Property Testing & Playwright E2E)"]
    C --> D["4. precommit-sonarqube-gate<br/>(Pre-Commit/Pre-Push, SonarQube & Unbiased Subagent)"]
```

| Order | Skill Folder | Upstream Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1 (Primary Gate)** | [`precommit-sonarqube-gate`](./precommit-sonarqube-gate/SKILL.md) | `SonarSource/sonarqube-cli`, `cloudflare/security-audit-skill`, `obra/superpowers` (`verification-before-completion`, ~84k+ ⭐) | Enforces Python Backend (`ruff`, `uv export` lock diff, `pytest >=80%`, `gitleaks`, `trivy`) and Next.js/TS Client (`eslint`, `prettier`, `tsc --noEmit`, `vitest --coverage`, `next build`, `gitleaks`, `trivy`) hooks + SonarQube Clean-As-You-Code (`Readonly<Props>`, `globalThis`, `S5852` ReDoS guard, Complexity <= 15) + false-positive reachability verification in **~36 lines**. |
| **2 (TDD & Anti-Patterns)** | [`tdd-testing-anti-patterns`](./tdd-testing-anti-patterns/SKILL.md) | `obra/superpowers` (`test-driven-development`, `testing-anti-patterns` & `condition-based-waiting`, ~84k+ ⭐), `mattpocock/skills` (`tdd`, ~14k+ ⭐) | Prevents the #1 AI testing failure (**"Mocking Theater"**—testing that a mock called a mock instead of real behavior). Enforces Seam-First Red-Green-Refactor, zero test-only methods in production code, schema-validated mocks, condition-based polling instead of `sleep`, and 100% diff branch coverage in **~29 lines**. |
| **3 (Debugging)** | [`systematic-debugging`](./systematic-debugging/SKILL.md) | `obra/superpowers` (`systematic-debugging` & `defense-in-depth`), `mattpocock/skills` | Enforces the 4-phase root-cause loop (`Reproduce -> Trace Cross-Layer Contract -> Seam Test -> Rule of 3 Hard Stop`), **Defense-in-Depth** fix validation (Entry Schema + Service Guard + DB Constraint), and disposable test DB safety in **~32 lines**. |
| **4 (WebApp & E2E)** | [`webapp-qa-testing`](./webapp-qa-testing/SKILL.md) | `anthropics/skills` (`webapp-testing`, ~116k+ ⭐), `testdino-hq/playwright-skill`, `petrkindlmann/qa-skills`, `openai/skills` (`gh-fix-ci`, ~15k+ ⭐) | Enforces Playwright reconnaissance-first testing, resilient `getByRole()` locators, zero `waitForTimeout()`, property-based edge testing (`hypothesis` / `fast-check`), memory-safe Vitest execution (`--no-experimental-webstorage`), and 80-line CI log tailing in **~29 lines**. |
