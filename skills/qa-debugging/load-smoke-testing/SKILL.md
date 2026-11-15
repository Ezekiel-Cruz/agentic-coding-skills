---
name: load-smoke-testing
description: >-
  Run k6 load, stress, spike, soak & breakpoint tests, non-destructive deploy
  smoke gates (<60s), and per-endpoint SLO thresholds safely.
---

# Load, Stress, Soak, Breakpoint (`k6`) & Smoke Testing Skill (`/load-smoke-testing`)

*Pass a fast non-destructive smoke gate first, ramp offered load on breakpoints, enforce per-endpoint SLO thresholds, and never overload prod.*

## 1. Non-Destructive Smoke Gate (`< 60s`, Pre-Load & Post-Deploy)
Run before any heavy load test, deploy promotion (`/ship`), or dependency upgrade verification:
1. **Critical Path Coverage (`1–5` VUs, `1–2m`):** Check DNS/TLS, `/health` + `/ready` (DB/cache ready), auth round-trip, core reads, and **1 idempotent or cleaned-up canary write** using a synthetic test tenant.
2. **Contract Assertions:** Verify response schema/body invariants alongside HTTP status—never pass shallow status-`200`-only smoke checks. Clean up canary records so prod metrics/DBs stay clean.

## 2. `k6` Load Profiles & SLO Thresholds
1. **Match Profile to Risk:**
   - **Smoke (`1–5` VUs):** Baseline script & endpoint health.
   - **Average Load:** Realistic steady + ramp-up peak traffic.
   - **Stress:** Step above normal peak (`>100%`) to locate saturation limits.
   - **Spike:** Sudden burst + recovery check (autoscaling, queues, `429` rate-limiting).
   - **Soak:** Extended steady load (`>= 30m`+) to catch memory, FD, or DB connection-pool leaks (never run destructive writes in soak).
   - **Breakpoint:** Ramp **offered load** with an open-model executor (`ramping-arrival-rate`), **not VUs**—VU loops self-throttle as latency climbs and mask queueing collapse.
2. **Per-Endpoint Thresholds & Exit Discipline:** Tag requests (`{ endpoint: 'checkout' }`) and enforce per-tag `p(95)`/`p(99)` + error-rate `thresholds`. Always require a `checks` pass threshold (`k6` exits `0` when bare `check()` fails without a threshold); in `k6` browser tests, await assertions (`expect()` / `asyncCheck`) and exclude noisy 3rd-party analytics hosts.

## 3. Execution Safety & Realism
- **Non-Prod Target Only:** Target staging or isolated load environments—never load-test prod without explicit approval.
- **Realistic Data & Runner Capacity:** Seed unique test tokens/payloads, include user think-time (`sleep()`), and monitor load-generator CPU/FDs so runner saturation does not falsify results.
- **Report Format:** Output `Profile | Target RPS/VUs | p50/p95/p99 | Err% | Threshold Pass/Fail` + observed bottlenecks.
