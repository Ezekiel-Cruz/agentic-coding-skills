---
name: audit
description: >-
  Run an evidence-backed codebase and production-readiness audit (/audit),
  routing across architecture, security, PII, deps, quality, observability, recovery, and DX.
---

# Full-Repo & Production-Readiness Audit (`/audit`)

*Route deep checks to existing specialists, verify ops/durability/DX readiness, and ban unverified claims.*

## 1. Specialist Routing (Zero Rule Duplication)
Default to named/changed surfaces; for full-repo or pre-launch audits, fan out read-only `research` subagents ([`subagent-delegation`](../../architecture-planning/subagent-delegation/SKILL.md)) across relevant specialists:
1. **Structure & Bloat:** [`codebase-audit-architecture`](../../architecture-planning/codebase-audit-architecture/SKILL.md) (C4 + module depth) + [`ponytail`](../../code-quality/ponytail/SKILL.md) (`9` lenses & `shortcut:` debt).
2. **Security, PII & Deps:** [`/security`](../security-audit/SKILL.md), [`pii-secret-scan`](../pii-secret-scan/SKILL.md), and [`dependency-audit`](../dependency-audit/SKILL.md).
3. **Quality, Gates & UI:** [`code-review-standards`](../../code-quality/code-review-standards/SKILL.md), [`precommit-sonarqube-gate`](../precommit-sonarqube-gate/SKILL.md), and [`ui-ux-audit-tokens`](../../ui-ux-design/ui-ux-audit-tokens/SKILL.md) (if UI exists).

## 2. Ops, Durability & DX Readiness Pillars
- **Observability & Probes:** Verify structured logs (`requestId`, redacted PII), `/health` + `/ready` probes, error alerting/SLO thresholds, and explicit outbound timeouts.
- **Durability, Recovery & DX:** Verify reversible DB migrations/backups, graceful `SIGTERM` pool drain, rate limits/idempotency, and runnable README + `.env.example` + CI parity.

## 3. Audit Integrity & Scorecard
- **Evidence Rule:** Reject vague *"generally..."* claims—every finding needs `path:line` + concrete command/taint proof (`Confirmed` vs. `Needs-Validation`).
- **Output Format:** `- **[P0 Blocker | P1 High | P2 Medium] Confirmed | Needs-Validation** path:line — Issue -> Impact -> Fix` + final **`Go | Conditional Go | No-Go`** verdict.
