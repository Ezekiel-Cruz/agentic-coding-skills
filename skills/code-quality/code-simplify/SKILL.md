---
name: code-simplify
description: >-
  Simplify behavior-preserving code to O(n) Map/Set lookups, Readonly defaults,
  guard clauses, Cognitive Complexity <= 15, and Chesterton's Fence checks.
---

# Code Simplify, Coding Standards & Algorithmic Efficiency Skill

*Would a new engineer grasp this in 10 seconds, and does it run in linear time?*

## 1. Algorithmic & Immutability Defaults
1. **Kill $O(n^2)$ Loops:** Never call `Array.find()`, `includes()`, or `indexOf()` inside another loop—pre-index into `Map` or `ReadonlySet` for $O(1)$ lookup.
2. **Single-Pass & Linear Bounds:** Combine hot chained passes (`.filter().map()`); keep string/regex checks linear $O(n)$; avoid deep clones inside loops.
3. **Immutability Default:** Prefer `const`, `Readonly<T>`, `ReadonlyArray<T>`, and pure functions over mutating inputs or shared state.

## 2. Behavior-Preserving Simplification
1. **Chesterton's Fence First:** Before deleting/rewriting odd guards, check callers and `git log -S` to ensure they don't protect an edge case, browser quirk, or security invariant.
2. **Flatten & Clarify (Cognitive Complexity `<= 15`):**
   - Flatten nested `if/else` with early-return guard clauses.
   - Split only by distinct jobs (never line count or single-use wrappers; inline pass-throughs).
   - Preserve validation/error handling when moving code; replace `> 4` positional args with a typed options object.
   - Rename vague names (`data`, `res`, `handle`, `temp`) to domain nouns; enforce Command–Query Separation (keep `get*`/`is*` pure; throw/return typed errors rather than silent `null`/magic sentinels); keep comments only for *why*, never *what*.
3. **Zero Scope Mixing & Dependency Inversion:** Never mix feature edits with refactoring; inject clocks, SDKs, and external I/O as explicit params or narrow ports rather than hard-wiring globals; run targeted tests before and after.

## 3. Measure-First Performance Optimization (`performance-optimization`)
- **Profile Before Tuning:** Never sacrifice readability for unmeasured micro-tweaks—capture baseline `p50/p95/p99` latency or CPU/heap flamegraphs first and optimize only proven hot paths.
- **Hot-Path Levers:** Cut unnecessary allocations, redundant JSON/schema serialization, and unbatched network/DB I/O; bound caches against memory growth.
- **Before/After Gate:** Re-run the exact benchmark/profiler after each change to prove net gain and preserve correctness.

## 4. Guardrails
- Never leave tangled code *"because it works"*—it hides bugs and wastes future tokens.
- Prefer explicit linear steps over dense nested ternaries or clever regexes.
