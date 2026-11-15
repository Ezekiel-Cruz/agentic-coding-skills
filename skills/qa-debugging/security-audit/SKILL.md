---
name: security
description: >-
  Source-first security audit, OWASP Top 10:2025 + ASVS 5.0 + LLM/Agentic 2026
  checks, refutation-first false-positive triage, and CI agentic-action auditing
  (distilled from cloudflare/security-audit-skill, agamm/claude-code-owasp,
  trailofbits/skills, and BehiSecc/VibeSec-Skill). Invoke via /security or
  /security-audit when auditing diffs/codebases or hardening auth, LLM, and CI flows.
---

# Security Audit, OWASP 2025 & Refutation Triage Skill (`/security`)

*Map entry points & middleware first, refute false positives at the sink, and report only reachable trust-boundary breaks.*

## 1. Scope & Execution Safety (`cloudflare/security-audit-skill`)
1. **Guidance/Diff Mode Default:** Audit changed files or named surfaces directly—only run full-repo audits when explicitly asked (never create unrequested ledger files).
2. **Safe Repro Boundary:** Source inspection is read-only; run repro checks locally with dummy principals inside isolated sandboxes only—never probe live/prod endpoints or leak host env/secrets.

## 2. Entry-Point Map & 4-Gate Refutation Triage (`owasp-security` + `cloudflare`)
List untrusted entry points (HTTP inputs, cookies, uploads, webhooks, queues, CLI, external APIs, LLM/MCP outputs) and inspect **centralized auth middleware/decorators** first. Confirm all 4 gates before reporting (**drop unconfirmed pattern noise**):
1. **Attacker-Controlled Source:** Input comes from untrusted data (not constants, enums, or trusted config).
2. **Reachable Sink:** No ORM binding, allowlist, sanitization, or middleware blocks the path.
3. **Cross-Boundary Blast Radius:** Concrete compromised principal, privilege escalation, or data/secret exposure (`Confirmed` vs. `Needs Validation` when external config decides).
4. **Complete Chain:** Every step from entry to impact holds under real runtime assumptions.

## 3. High-Signal Checklist (`2025/2026` Gaps) & Report Format
- **Auth, Access & Crypto:** Enforce object/tenant ownership (`id + org_id`), mass-assignment field allowlists, non-guessable IDs, server-pinned JWT `alg`/`exp`/`aud`/`iss` (ban `alg: none`), CSRF protection + strict CORS (never `*` with credentials), and immediate token/session revocation on role change or account deletion.
- **Injection, SSRF & Files:** Parameterized SQL, argv arrays (never shell strings), DNS-rebinding-safe SSRF allowlists checking private/metadata IPs per redirect hop, canonical root path/zip-slip checks, and zero unsanitized `dangerouslySetInnerHTML`/`innerHTML`.
- **LLM, MCP & CI/CD (`2026`):** Treat LLM/MCP/DOM outputs as untrusted data (never pipe to shell/SQL/HTML sinks); audit GitHub Actions for `pull_request_target`, `env:` intermediary prompt injection, and unsafe `--yolo`/wildcard tool sandboxes.
- **Terse Report:** Output `- **[CRITICAL|HIGH|MEDIUM] Confirmed | Needs-Validation** path:line — Entry -> Sink (concrete impact) -> Minimal fix`.
