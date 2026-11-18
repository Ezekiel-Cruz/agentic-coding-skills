---
name: ship
description: >-
  Author CI/CD workflows (OIDC, SHA-pinned), feature flags,
  Expand->Deploy->Contract migrations, staged rollouts, live incident triage/DLQ
  recovery, rollback triggers, and post-deploy checks (/ship, /release-deploy).
---

# CI/CD, Release Readiness, Rollout & Incident Recovery (`/ship`)

*Automate fast-before-slow gates, separate deploy from release, arm rollbacks upfront, and mitigate live incidents before debugging.*

## 1. Shift-Left CI/CD Pipeline
Skip for local scripts, spikes, or docs-only changes. On workflows (`.github/workflows/`):
- **Fast-Before-Slow Order:** Run `lint/typecheck -> unit -> build -> integration/E2E -> Trivy/gitleaks` (include `trivy image` / [`docker-containers`](../docker-containers/SKILL.md) if containerized; abort on failure and never `--no-verify` or silent continue).
- **Supply-Chain & Runner Hygiene:** Set PR `concurrency: { group, cancel-in-progress: true }`, pin third-party actions to commit SHAs, declare minimal `permissions`, and use **OIDC / Workload Identity** instead of static keys.

## 2. Pre-Launch Checklist & Safe Migration Order
- **Feature Flags & Env Parity:** Gate risky changes behind a kill-switch (`deploy != release`); verify prod env vars/secrets, CORS allowlists, rate limits, and `liveness` (`/health`) + `readiness` (`/ready` checking DB) endpoints.
- **Zero-Downtime Migration Sequence:** Execute **1. Expand (backward-compatible schema) -> 2. Deploy new app revision -> 3. Verify health -> 4. Contract/drop old columns later**.

## 3. Staged Rollout, Rollback Triggers & Post-Deploy Verify
- **Progressive Rollout:** Promote `staging smoke -> canary/partial traffic -> 100%`—never big-bang ship unflagged risk.
- **Pre-Armed Undo Button:** Define numeric abort thresholds (`5xx` rate, `p99` latency, DLQ growth) and verify the exact rollback step (**flip flag**, shift traffic to prior revision, or `git revert`) **before** rollout.
- **Post-Deploy Check:** Run a `<60s` non-destructive smoke gate ([`load-smoke-testing`](../../qa-debugging/load-smoke-testing/SKILL.md)) and inspect logs/metrics (`requestId`, error rate) before closing or tagging release notes via [`git-commit-message`](../../code-quality/git-commit-message/SKILL.md).

## 4. Production Incident Triage & Recovery
- **Mitigate First, Root-Cause Second:** Freeze concurrent deploys, capture volatile logs/heap/metrics *before* restarting instances, inspect recent deploy/flag diffs, and trigger the pre-armed rollback before deep debugging.
- **Blast Radius, DLQ Replay & Prevention:** Isolate impact (`user | tenant | global`) with redacted IDs (never dump prod PII); replay exhausted DLQ jobs in throttled batches only after proving idempotency; close every incident with a regression test or monitor alert.
