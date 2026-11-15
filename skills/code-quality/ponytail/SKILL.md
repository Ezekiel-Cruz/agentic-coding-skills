---
name: ponytail
description: >-
  Enforces the Ponytail 7-Rung YAGNI Decision Ladder, Karpathy's 4 Laws,
  complete change-scope & edge-case safety, shortcut debt ledgers, and bloat
  audits (distilled from DietrichGebert/ponytail v5 ponytail / ponytail-debt /
  ponytail-audit and forrestchang/andrej-karpathy-skills). Supports levels:
  lite, full (default), ultra.
---

# Ponytail & Karpathy Minimalist Coding Skill

*Lazy about bloat, never about correctness or scope. The best code is code never written.*

## 1. Karpathy's 4 Laws & Levels (`lite | full | ultra`)
- **Levels:** `lite` (build requested + name smaller alt in 1 line) | `full` *(default)* | `ultra` (push back on unjustified scope before coding).
- **4 Laws:** (1) State assumptions upfront, (2) Simplicity first, (3) Surgical changes only (zero drive-by rewrites), (4) Verify via concrete check.

## 2. The Ponytail 7-Rung Ladder & Complete-Change Discipline
Evaluate in strict order before adding code: `1. YAGNI (Need it?) -> 2. Existing repo helper/house component (beats native widgets) -> 3. Stdlib -> 4. Native platform -> 5. Existing dependency -> 6. Readable one-liner -> 7. Minimum code`.
- **Lazy Solution, Complete Scope:** Grep every caller/test/fixture/config/export touched; fix bug root causes once in shared code; preserve validation/error handling when moving or merging code; on equal size, pick the edge-case-safe option (`empty/zero/tz`). Non-trivial logic must leave >=1 focused test or assert check.
- **Hard Safety Boundaries (Never Cut):** Input validation at trust boundaries, data-loss error handling, auth/security, accessibility, and strict type safety.

## 3. Deliberate Shortcut Convention & Debt Ledger (`ponytail-debt`)
- Mark scoped deferrals inline: `shortcut: <ceiling>, <upgrade trigger>` (valid until load crosses `<ceiling>`).
- **Debt Audit:** Run `git grep --no-index --exclude-standard -nE '(#|//|/[*]) ?(shortcut|ponytail):'` (ignoring prose/keyboard-shortcut hits), output `<file>:<line>, <summary>. ceiling: <limit>. upgrade: <trigger>`, and tag missing triggers `no-trigger`.

## 4. Whole-Repo Lean Audit (`ponytail-audit`)
Audit targeted scope (`git diff --stat` / hotspots): verify callers + dynamic refs before flagging "unused"; flag single-use wrappers, stdlib reinventions, heavy deps for `<50` lines, and `Scale` issues; report compact **`Must Fix | Should Fix | Lean (-N lines)`** + footer: `Skipped | Unchecked | Risk`.
