---
name: code-review-standards
description: >-
  Multi-axis PR/diff code review, severity triage, and anti-sycophancy review
  handling (distilled from addyosmani/agent-skills code-review-and-quality,
  obra/superpowers receiving-code-review, and getsentry/skills code-review).
  Activate when reviewing code, auditing PR diffs, or responding to review feedback.
---

# Code Review & Engineering Standards Skill

*Review behavior, security, and complexity before style. Verify review feedback before agreeing.*

## 1. Multi-Axis Diff Review Protocol (`code-review-and-quality` + `getsentry/skills`)
Inspect `git diff --stat` and changed hunks first, then trace affected callers/types. Evaluate in strict priority order:
1. **Correctness & Edge Cases:** Null/empty inputs, off-by-one boundaries, race conditions, partial failures, broken cross-layer contracts, and missing test coverage.
2. **Security & Trust Boundaries:** Unvalidated input, BOLA/missing ownership checks, hardcoded secrets, injection/XSS, and unbounded regexes (`S5852` ReDoS).
3. **Algorithmic & Runtime Efficiency:** $O(n^2)$ nested loops (`Array.find`/`includes` inside `.map`/`.filter`), N+1 queries, unpaginated reads, and memory/listener leaks.
4. **Architecture & Module Depth:** Shallow pass-through wrappers, leaky abstractions, business logic inside HTTP handlers/UI views, or drive-by unrelated edits.
5. **Readability & Maintainability:** Misleading names (`get*` mutating state), deep nesting (Cognitive Complexity $> 15$), and magic numbers/strings.

## 2. Token-Efficient Review Output Format
Group findings by severity—skip empty categories and praise fluff:
- **`[CRITICAL]` (Blocks Merge):** Bugs, data loss, security vulnerabilities, or broken contracts.
- **`[REQUIRED]` (Must Fix):** Missing tests, $O(n^2)$ bottlenecks, unhandled errors, or YAGNI bloat.
- **`[OPTIONAL]` / `[NIT]`:** Minor readability or naming improvements.
Format each finding as: `- **[SEVERITY]** path/to/file:L10-L20 — Issue + concrete 1–3 line fix.`

## 3. Receiving Code Review (`obra/superpowers/receiving-code-review`)
When acting on human or automated review comments:
1. **Verify Before Agreeing (Zero Sycophancy):** Never reply *"You're absolutely right!"* blindly. Check the actual codebase and tests first.
2. **Push Back With Evidence When Wrong:** If a reviewer's suggestion breaks an invariant, degrades performance, or violates YAGNI, explain why with file:line evidence.
3. **Batch & Verify Fixes:** Apply valid fixes surgically and re-run targeted tests before closing the review loop.
