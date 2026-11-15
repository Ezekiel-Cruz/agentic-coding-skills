---
name: dependency-audit
description: >-
  Dependency health, CVE security, maintenance/deprecation checks, lockfile
  integrity, and safe batched upgrade verification. Activate via
  /dependency-audit when checking if dependencies still work, are maintained,
  safe, or secure before upgrading or shipping.
---

# Dependency Health, Supply-Chain Security & Safe Upgrade Skill (`/dependency-audit`)

*Verify dependencies are maintained, CVE-free, lockfile-pinned, and still green after batched upgrades.*

## 1. Security & Supply-Chain Audit (Safe & Secure)
1. **Ecosystem CVE + Secret Scan:** Run the repo's native audit (`npm audit --audit-level=high`, `pip-audit`, or `govulncheck`) paired with `trivy fs . --severity HIGH,CRITICAL --scanners vuln,secret --exit-code 1`. Distinguish reachable runtime risk from dev-only noise.
2. **Lockfile & Pinning Hygiene:** Reject floating specs (`"*"`, `"latest"`, unpinned git URLs) and inspect lockfile diffs (`package-lock.json`, `uv.lock`, `pnpm-lock.yaml`) before committing so unauthorized registry/transitive swaps or suspicious `postinstall` scripts never slip in.

## 2. Maintenance, Compatibility & Bloat Audit (Still Working?)
1. **Staleness & Deprecation Check:** Run `npm outdated` / `uv pip list --outdated` (never mutate manifests just to inspect) and flag deprecated, archived/abandoned, or peer/engine-incompatible packages (`engines`, `requires-python`).
2. **Ponytail Trim Test:** Before upgrading a troubled dependency, confirm it is still used (`grep` + build) and not `<50` lines replaceable by stdlib or native platform APIs—remove dead weight before patching.

## 3. Safe Batched Upgrade & Smoke Verification
Upgrade in isolated risk tiers: **patch/security fixes $\rightarrow$ minor versions $\rightarrow$ breaking majors (one at a time, reading changelogs/migration notes)**. After each batch, regenerate the clean lockfile (`npm ci` / `uv sync --frozen`) and run `lint + typecheck + build + tests`.
- **Report Format:** Compact `Package | Issue (CVE / Deprecated / Stale / Peer / Unused) | Fix` table + footer `Skipped | Unchecked | Risk`.
