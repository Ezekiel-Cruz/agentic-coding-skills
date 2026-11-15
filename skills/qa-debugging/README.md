# QA, Debugging, Seam TDD, Dependency & Security Audit (`qa-debugging/`)

A 6-part QA, debugging, test-driven development, dependency health, security audit, and pre-commit/SonarQube quality gate suite distilled from **`obra/superpowers`**, **`mattpocock/skills`**, **`cloudflare/security-audit-skill`**, **`agamm/claude-code-owasp`**, **`trailofbits/skills`**, and **`SonarSource/sonarqube-cli`**.

---

## Included Skills & Execution Flow

```mermaid
flowchart LR
    A["1. systematic-debugging<br/>(4-Phase Root Cause, Defense-in-Depth & Rule of 3)"] --> B["2. tdd-testing-anti-patterns<br/>(Seam TDD, Zero Mocking Theater & Condition Waiting)"]
    B --> C["3. webapp-qa-testing<br/>(Vitest/Pytest, Property Testing & Playwright E2E)"]
    C --> D["4. dependency-audit<br/>(CVEs, Deprecation, Lockfiles & Batched Upgrades)"]
    D --> E["5. security-audit (/security)<br/>(Entry->Sink Triage, OWASP 2025, LLM/CI)"]
    E --> F["6. precommit-sonarqube-gate<br/>(Pre-Commit/Pre-Push, SonarQube & Unbiased Subagent)"]
```

| Order | Skill Folder | Upstream Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1 (Primary Gate)** | [`precommit-sonarqube-gate`](./precommit-sonarqube-gate/SKILL.md) | `SonarSource/sonarqube-cli`, `cloudflare/security-audit-skill`, `obra/superpowers` (`verification-before-completion`, ~84k+ ⭐) | Enforces Python Backend (`ruff`, `uv export` lock diff, `pytest >=80%`, `gitleaks`, `trivy`) and Next.js/TS Client (`eslint`, `prettier`, `tsc --noEmit`, `vitest --coverage`, `next build`, `gitleaks`, `trivy`) hooks + SonarQube Clean-As-You-Code (`Readonly<Props>`, `globalThis`, `S5852` ReDoS guard, Complexity <= 15) + false-positive reachability verification in **~39 lines**. |
| **2 (TDD & Anti-Patterns)** | [`tdd-testing-anti-patterns`](./tdd-testing-anti-patterns/SKILL.md) | `obra/superpowers` (`test-driven-development`, `testing-anti-patterns`, `condition-based-waiting`, ~84k+ ⭐), `mattpocock/skills` (`tdd`, ~14.7k+ ⭐) | Enforces pre-agreed seams, vertical 1-test slicing, zero mocking theater/side-channel DB reads/tautological assertions, shared-assumption test-ROI checks, SDK boundary mocks, and condition-based polling in **~28 lines**. |
| **3 (Debugging)** | [`systematic-debugging`](./systematic-debugging/SKILL.md) | `obra/superpowers` (`systematic-debugging` & `defense-in-depth`), `mattpocock/skills` (`diagnosing-bugs`) | Enforces a `<5s` red-capable loop + flake amplification + `<REDACTED>` secrets, repro minimization, 3–5 ranked falsifiable hypotheses, Defense-in-Depth, and Rule of 3 hard stop in **~30 lines**. |
| **4 (WebApp & E2E)** | [`webapp-qa-testing`](./webapp-qa-testing/SKILL.md) | `anthropics/skills` (`webapp-testing`, ~116k+ ⭐), `testdino-hq/playwright-skill`, `petrkindlmann/qa-skills`, `openai/skills` (`gh-fix-ci`, ~15k+ ⭐) | Enforces Playwright reconnaissance-first testing, resilient `getByRole()` locators, zero `waitForTimeout()`, property-based edge testing (`hypothesis` / `fast-check`), memory-safe Vitest execution (`--no-experimental-webstorage`), and 80-line CI log tailing in **~29 lines**. |
| **5 (Dependency Health)** | [`dependency-audit`](./dependency-audit/SKILL.md) | In-house (`precommit-sonarqube-gate` + `ponytail`) | Enforces ecosystem CVE + `trivy` scans, pinned lockfile hygiene, deprecation/compatibility checks, unused-dep trimming, and safe batched upgrades with smoke verification in **~24 lines**. |
| **6 (Security Audit)** | [`security-audit`](./security-audit/SKILL.md) (`/security`) | `cloudflare/security-audit-skill` (~72.9k+ ⭐), `agamm/claude-code-owasp`, `trailofbits/skills`, `BehiSecc/VibeSec-Skill` | Enforces guidance/diff-mode default, sandboxed repro safety, entry-point + middleware mapping, 4-gate refutation triage, OWASP 2025 + LLM/MCP/CI security checks in **~33 lines**. |
