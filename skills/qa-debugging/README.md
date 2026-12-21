# QA, Debugging, Seam TDD, Dependency & Security Audit (`qa-debugging/`)

A 10-part QA, debugging, test-driven development, live DevTools inspection, load/smoke verification, dependency health, PII/secret prevention, security audit, full production-readiness audit (`/audit`), and pre-commit/SonarQube quality gate suite distilled from **`obra/superpowers`**, **`mattpocock/skills`**, **`ChromeDevTools/chrome-devtools-mcp`**, **`grafana/skills`**, **`borghei/Claude-Skills`**, **`petrkindlmann/qa-skills`**, **`AgentSecOps/SecOpsAgentKit`**, **`thrillmade/agent-skills`**, **`cloudflare/security-audit-skill`**, **`agamm/claude-code-owasp`**, **`trailofbits/skills`**, **`P1tak4s/production-readiness-audit`**, **`github/awesome-copilot`**, and **`SonarSource/sonarqube-cli`**.

---

## Included Skills & Execution Flow

```mermaid
flowchart LR
    A["1. systematic-debugging<br/>(4-Phase Root Cause, Defense-in-Depth & Rule of 3)"] --> B["2. tdd-testing-anti-patterns<br/>(Seam TDD, Zero Mocking Theater & Condition Waiting)"]
    B --> C["3. webapp-qa-testing & browser-devtools<br/>(E2E, Axe A11y, Live DevTools & Contracts)"]
    C --> D["4. load-smoke-testing<br/>(<60s Smoke Gate, k6 Profiles & SLOs)"]
    D --> E["5. dependency-audit<br/>(CVEs, Deprecation, Lockfiles & Batched Upgrades)"]
    E --> F["6. pii-secret-scan<br/>(Secrets, PII, Client-Env & Log/DTO Leaks)"]
    F --> G["7. security-audit (/security)<br/>(Entry->Sink Triage, OWASP 2025, LLM/CI)"]
    G --> H["8. precommit-sonarqube-gate<br/>(Pre-Commit/Pre-Push, SonarQube & Unbiased Subagent)"]
```

| Order | Skill Folder | Upstream Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1 (Primary Gate)** | [`precommit-sonarqube-gate`](./precommit-sonarqube-gate/SKILL.md) | `SonarSource/sonarqube-cli`, `cloudflare/security-audit-skill`, `obra/superpowers` (`verification-before-completion`, ~84k+ ⭐) | Enforces manifest-driven pre-commit/pre-push hooks (`gitleaks`, `ruff`/`eslint`/`prettier`/`tsc`/`next build`, `>=80%` coverage, `trivy`) + SonarQube Clean-As-You-Code (`Readonly<Props>`, `globalThis`, `S5852` ReDoS guard, Complexity <= 15) + diff floor & reachability checks. |
| **2 (TDD & Anti-Patterns)** | [`tdd-testing-anti-patterns`](./tdd-testing-anti-patterns/SKILL.md) | `obra/superpowers` (`test-driven-development`, `testing-anti-patterns`, `condition-based-waiting`, ~84k+ ⭐), `mattpocock/skills` (`tdd`, ~14.7k+ ⭐) | Enforces pre-agreed seams, vertical 1-test slicing, zero mocking theater/side-channel DB reads/tautological assertions, shared-assumption test-ROI checks, SDK boundary mocks, and condition-based polling. |
| **3 (Debugging)** | [`systematic-debugging`](./systematic-debugging/SKILL.md) (`/debug`) | `obra/superpowers` (`systematic-debugging`, `root-cause-tracing`, `defense-in-depth`), `mattpocock/skills` (`diagnosing-bugs`), `addyosmani/agent-skills`, `affaan-m/ECC` | Enforces pre-restart evidence capture, backward root-cause tracing to original emitter, `<5s` red loop + flake amplification + `<REDACTED>` secrets, `3–5` ranked hypotheses, Defense-in-Depth, and Rule of 3 + retry-loop stop. |
| **4 (WebApp & E2E)** | [`webapp-qa-testing`](./webapp-qa-testing/SKILL.md) | `anthropics/skills` (`webapp-testing`, ~116k+ ⭐), `testdino-hq/playwright-skill`, `petrkindlmann/qa-skills`, `openai/skills` (`gh-fix-ci`, ~15k+ ⭐) | Enforces Playwright reconnaissance-first testing, resilient `getByRole()` locators, `@axe-core/playwright` WCAG A/AA checks, OpenAPI/Pact contract assertions, `Promise.all`/worker race bursts, zero `waitForTimeout()`, property-based edge testing (`hypothesis` / `fast-check`), memory-safe Vitest execution (`--no-experimental-webstorage`, `pool: "forks"`), and 80-line CI log tailing. |
| **4B (Live DevTools)** | [`browser-devtools`](./browser-devtools/SKILL.md) | `ChromeDevTools/chrome-devtools-mcp` | Snapshot-first `uid` interaction, `filePath`/paginated captures, `get_css_styles`, console/network/cookie/LCP/heap diagnostics, and routing to installed `chrome-devtools-plugin` skills without name collision. |
| **5 (Load & Smoke)** | [`load-smoke-testing`](./load-smoke-testing/SKILL.md) | `grafana/skills` (~311+ ⭐), `borghei/Claude-Skills` (~1.1k+ ⭐) | Enforces `<60s` non-destructive post-deploy/pre-release smoke gates, 6 `k6` profiles (`Smoke \| Average \| Stress \| Spike \| Soak \| Breakpoint`), `ramping-arrival-rate` open-model throughput, per-endpoint tagged SLO thresholds, awaited browser `expect()`/`asyncCheck`, and strict non-prod target guardrails. |
| **6 (Dependency Health)** | [`dependency-audit`](./dependency-audit/SKILL.md) | In-house (`precommit-sonarqube-gate` + `ponytail`) | Enforces ecosystem CVE + `trivy` scans, pinned lockfile hygiene, deprecation/compatibility checks, unused-dep trimming, and safe batched upgrades with smoke verification. |
| **7 (PII & Secrets)** | [`pii-secret-scan`](./pii-secret-scan/SKILL.md) | `AgentSecOps/SecOpsAgentKit` (`secrets-gitleaks`), `thrillmade/agent-skills` (`pii-and-compliance`), `addyosmani/agent-skills` | Enforces `gitleaks` + `trivy` secret scans, bans `NEXT_PUBLIC_*`/client-bundle secret leaks, requires synthetic test data & `<REDACTED>` log/DTO allowlists, and enforces immediate key rotation + history scrub on leaks. |
| **8 (Security Audit)** | [`security-audit`](./security-audit/SKILL.md) (`/security`) | `cloudflare/security-audit-skill` (~72.9k+ ⭐), `agamm/claude-code-owasp`, `trailofbits/skills`, `BehiSecc/VibeSec-Skill` | Enforces guidance/diff-mode default, sandboxed repro safety, entry-point + middleware mapping, 4-gate refutation triage, and OWASP 2025 + LLM/MCP/CI security checks. |
| **9 (Full & Launch Audit)** | [`audit`](./audit/SKILL.md) (`/audit`) | `P1tak4s/production-readiness-audit`, `apoorvjain25/production-audit`, `github/awesome-copilot` (`audit-integrity`) | Unified repo & launch-readiness audit orchestrator routing to specialists + checking observability, durability/recovery, DX, `file:line` evidence integrity, and `Go \| Conditional Go \| No-Go` verdict. |
