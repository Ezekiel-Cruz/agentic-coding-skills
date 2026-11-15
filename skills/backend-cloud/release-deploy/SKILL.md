---
name: ship
description: >-
  CI/CD pipelines, pre-launch readiness checks, safe migration sequencing,
  staged rollouts, rollback triggers, and post-deploy verification (distilled
  from addyosmani/agent-skills ci-cd-and-automation & shipping-and-launch). Invoke
  via /ship or /release-deploy when configuring CI/CD, deploying, or releasing.
---

# CI/CD, Release Readiness & Safe Rollout Skill (`/ship`)

*Automate fast-before-slow gates, separate deploy from release, arm the rollback before shifting traffic, and verify live.*

## 1. Shift-Left CI/CD Pipeline (`ci-cd-and-automation`)
Skip for local scripts, spikes, or docs-only changes. When authoring/auditing workflows (`.github/workflows/`):
- **Fast-Before-Slow Order:** Run `lint/typecheck -> unit -> build -> integration/E2E -> Trivy/gitleaks` (abort immediately on failure; never `--no-verify` or silently continue).
- **Supply-Chain & Runner Hygiene:** Enable PR `concurrency: { group, cancel-in-progress: true }`, pin third-party actions to commit SHAs, declare minimal `permissions`, and deploy via **OIDC / Workload Identity** instead of static cloud JSON keys.

## 2. Pre-Launch Checklist & Safe Migration Order (`shipping-and-launch`)
- **Feature Flags & Env Parity:** Gate risky user-facing changes behind a kill-switch flag (`deploy != release`); verify prod env vars/secrets, CORS allowlists, rate limits, and `liveness` (`/health`) + `readiness` (`/ready` checking DB) endpoints.
- **Zero-Downtime Migration Sequence:** Always execute **1. Expand (backward-compatible migration) $\rightarrow$ 2. Deploy new app revision $\rightarrow$ 3. Verify health $\rightarrow$ 4. Contract/drop old columns in a later deploy**.

## 3. Staged Rollout, Rollback Triggers & Post-Deploy Verify
- **Progressive Rollout:** Promote `staging smoke -> canary/partial traffic -> 100%`—never big-bang deploy unflagged risk straight to all users.
- **Pre-Armed Undo Button:** Name numeric abort thresholds (`5xx` rate, `p99` latency, DLQ/queue growth) and verify the exact rollback step (**flip flag off**, Cloud Run traffic shift to prior revision, or `git revert`) **before** shifting traffic.
- **Post-Deploy Check:** Smoke-test live endpoints and inspect structured logs/metrics (`requestId`, error rate) before marking the release healthy or tagging release notes via `/git-commit-message`.
