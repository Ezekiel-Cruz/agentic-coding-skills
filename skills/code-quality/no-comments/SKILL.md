---
name: no-comments
description: >-
  Strip AI narrator comments, commented-out dead code, and redundant chatter in
  diffs (/no-comments) while preserving docstrings, constraint invariants, and shortcut: ledgers.
---

# Comment Hygiene & Anti-Slop Pruning (`/no-comments`)

*Delete what code already says cleanly; keep only proven constraint invariants, public docstrings, and `shortcut:` ledgers.*

## 1. Scope & Safety Boundaries
- **Diff Mode Default:** Audit only changed files (`git diff` / named targets)—**never** delete unrelated existing comments or docstrings outside scope unless explicitly asked.
- **Tier 1 Inline:** Scan `<10` files directly; spawn a read-only `research` subagent only for `10+`-file repo sweeps.

## 2. Delete vs. Replace vs. Preserve
1. **Delete Immediately:** Commented-out dead code (`git` owns history), obvious line narration (`// increment count`), section dividers, and changelog chatter (`// fixed bug X`).
2. **Replace with Code/Types:** When a comment apologizes for confusing logic, clarify via a domain name, early return, type signature, or lint rule instead of keeping prose.
3. **Preserve Only Proven Invariants:** Keep concise public docstrings, `shortcut: <ceiling>, <trigger>` debt markers (`ponytail`), and non-obvious *why* constraint comments (*"do not reorder: Safari quirk"*, protocol/security invariants). Verify behavior stays green after pruning.
