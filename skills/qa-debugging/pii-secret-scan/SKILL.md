---
name: pii-secret-scan
description: >-
  Scan code, diffs, logs, and client env vars for leaked secrets, API keys, PII,
  and unmasked sensitive fields, enforcing redaction and key-rotation remediation.
---

# PII, Sensitive Data & Secret Leak Prevention (`/pii-secret-scan`)

*Catch hardcoded keys, PII, client-env leaks, and log/DTO exposures before commit—and rotate leaked credentials rather than masking history.*

## 1. Hardcoded Secrets, Client Env & Git Hygiene
1. **Scanner Gate:** Run `gitleaks detect --no-banner --redact` (or `--staged` pre-commit) paired with `trivy fs . --severity HIGH,CRITICAL --scanners secret --exit-code 1`. Never silence findings with `# gitleaks:allow` or `nosemgrep` unless verified as an explicit synthetic dummy.
2. **Client-Bundle Boundary:** Never expose private keys, tokens, or internal secrets via `NEXT_PUBLIC_*`, `VITE_*`, `EXPO_PUBLIC_*`, frontend configs, URL query strings, or public prod source maps. Keep `.env*` gitignored and `.env.example` placeholder-only.

## 2. PII & Sensitive Data-Class Boundaries
1. **Synthetic Test Data Only:** Use RFC 2606 domains (`@example.com`) and clearly fake constants in tests, fixtures, seeds, and docs—never real user exports, live emails/phones/SSNs/cards, or real tokens.
2. **Allowlisted Responses & Redacted Sinks:** Enforce explicit response DTO allowlists (never `SELECT *` or raw `.model_dump()` exposing `password_hash`, `ssn`, `mfa_seed`, or tokens); scrub `Authorization`, `Cookie`, `Set-Cookie`, tokens, and PII as `<REDACTED>` before writing logs, error envelopes, telemetry, or LLM prompts.

## 3. Immediate Leak Remediation & Format
- **Committed Secret Rule:** Deleting a key in a new commit leaves it in `git log`/reflog—report `CRITICAL`, **rotate/revoke immediately**, then scrub history (`git filter-repo`) before pushing.
- **Format:** `- **[CRITICAL|HIGH|MEDIUM]** path:line — Class (Secret | PII | Client-Env | Log/DTO Leak) -> Exposure -> Minimal fix`.
