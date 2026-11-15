---
name: backend-security-hardening
description: >-
  Backend security auditing, OWASP Top 10 hardening, auth/BOLA verification,
  and webhook security (distilled from addyosmani/agent-skills
  security-and-hardening, trailofbits/skills, affaan-m/ECC security-review, and
  stripe/ai). Activate when implementing auth, payments/webhooks, file uploads,
  or running a backend security audit.
---

# Backend Security & Hardening Skill

*Verify ownership on every object. Verify signatures on every webhook. Trust nothing from the client.*

## 1. Auth, Ownership & Access Control (`security-and-hardening`)
1. **Prevent BOLA / IDOR (Broken Object-Level Authorization):** Never fetch or mutate a record by `id` alone (`WHERE id = $1`). Always scope queries to the authenticated principal (`WHERE id = $1 AND org_id = $current_org`).
2. **Server-Side Authority:** Never trust client-supplied prices, roles, permissions, or tenant IDs from request bodies—derive identity and privileges strictly from verified server sessions/JWTs.
3. **Short-Lived & Scoped Credentials:** Use least-privilege environment secrets and short-lived tokens; set `HttpOnly`, `Secure`, and `SameSite=Lax/Strict` on session cookies.

## 2. Webhooks, Outbound Calls & Input Hardening (`stripe/ai` & `trailofbits`)
1. **Cryptographic Webhook Verification:** Always verify raw request body HMAC signatures (`stripe.webhooks.constructEvent` / constant-time `timingSafeEqual`) *before* parsing or acting on webhook payloads. Record processed `event.id` values to guarantee idempotency.
2. **SSRF & Path Traversal Prevention:** Never pass user-controlled URLs to server-side `fetch` without hostname allowlisting and private-IP (`127.0.0.1`, `169.254.169.254`, `10.0.0.0/8`) blocking. Resolve and validate file paths against an allowed base directory.
3. **Rate Limiting & Cost Guards:** Apply per-IP / per-user rate limits and payload size caps on login, password reset, file upload, and LLM/AI generation endpoints.
4. **Mass Assignment, Sessions & LLM Sinks:** Bind requests through explicit schema allowlists, pin JWT algorithms (`alg`/`aud`/`exp`), revoke tokens/sessions immediately on role/account deletion, and treat LLM/MCP outputs as untrusted data.
