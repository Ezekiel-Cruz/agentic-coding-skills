---
name: security
description: >-
  Run refutation-first OWASP 2025 + ASVS 5.0 + LLM/MCP/CI security audits
  (/security, /security-audit), mapping untrusted entries & auth middleware to drop false positives.
---

# Security Audit, OWASP 2025 & Refutation Triage Skill (`/security`)

*Map entry points & auth middleware first, refute noise at the sink, and report only reachable trust-boundary breaks.*

## 1. Scope & Repro Safety
1. **Diff Mode Default:** Audit changed files or named surfaces directly—run full-repo sweeps only when explicitly asked (never write unrequested ledger files; delegate PII, client-env, and log/DTO leak scans to [`pii-secret-scan`](../pii-secret-scan/SKILL.md)).
2. **Safe Repro Boundary:** Keep source inspection read-only; run PoC checks with dummy principals in isolated sandboxes only—never probe live/prod hosts or leak env secrets.

## 2. Entry-Point Map & 4-Gate Refutation Triage
List untrusted inputs (HTTP, cookies, uploads, webhooks, queues, CLI, external APIs, LLM/MCP outputs) and inspect **centralized auth middleware/decorators** first. Report only if all 4 gates hold:
1. **Untrusted Source:** Data originates outside constants, enums, or trusted config.
2. **Reachable Sink:** No ORM binding, allowlist, sanitizer, or middleware blocks the path.
3. **Cross-Boundary Blast Radius:** Concrete compromised principal, privilege escalation, or data/secret exposure (`Confirmed` vs. `Needs-Validation` when runtime config decides).
4. **Complete Chain:** Every step from entry to impact holds under actual runtime behavior.

## 3. OWASP 2025 / ASVS 5.0 / Agentic 2026 Checklist & Format
- **Auth & Crypto:** Enforce tenant/object scoping (`id + org_id`), mass-assignment allowlists, non-guessable IDs, pinned JWT `alg`/`exp`/`aud`/`iss` (zero `alg: none`), CSRF + strict CORS (never `*` + credentials), and immediate token/session revocation on role/account deletion.
- **Injection, SSRF & Files:** Parameterized SQL, argv arrays (never shell strings), redirect-safe SSRF allowlists blocking private/metadata IPs per hop, canonical root/zip-slip checks, and zero raw `dangerouslySetInnerHTML`/`innerHTML`.
- **LLM, MCP & CI/CD:** Treat LLM/MCP/DOM outputs as untrusted data (never feed shell/SQL/HTML sinks); flag risky GitHub Actions (`pull_request_target`, `env:` prompt injection, `--yolo`/wildcard tool access).
- **Format:** `- **[CRITICAL|HIGH|MEDIUM] Confirmed | Needs-Validation** path:line — Entry -> Sink (impact) -> Minimal fix`.
