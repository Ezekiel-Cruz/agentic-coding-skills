---
name: code-simplify
description: >-
  Behavior-preserving code simplification, algorithmic efficiency (O(n) over
  O(n^2)), coding standards, and Chesterton's Fence refactoring (distilled from
  addyosmani/agent-skills code-simplification and affaan-m/ECC coding-standards).
  Activate when simplifying, refactoring, or optimizing code efficiency.
---

# Code Simplify, Coding Standards & Algorithmic Efficiency Skill

*Ask: "Would a new engineer understand this in 10 seconds, and does it scale linearly?"*

## 1. Algorithmic & Data-Structure Efficiency (`coding-standards`)
1. **Kill Accidental $O(n^2)$ Loops:** Never call `Array.find()`, `Array.includes()`, or `indexOf()` inside another loop. Pre-index into a `Map` or `Set` (`ReadonlySet`) for $O(1)$ lookups and $O(n)$ total pass.
2. **Single-Pass & Bounded Work:** Combine chained `.filter().map()` on large collections when hot; bound string/regex validators to linear $O(n)$ time; avoid unnecessary deep clones inside loops.
3. **Immutability by Default:** Prefer `const`, `Readonly<T>`, `ReadonlyArray<T>`, and pure transformations over mutating shared arguments or global state.

## 2. Structural Simplification Protocol (`code-simplification`)
1. **Chesterton's Fence First:** Before deleting or rewriting unusual logic, check callers and `git log -S` to confirm it is not guarding a real edge case, browser quirk, or security invariant.
2. **Flatten & Clarify (Cognitive Complexity $\le 15$):**
   - Replace nested `if/else` pyramids with early returns / guard clauses.
   - Split functions only when mixing unrelated jobs—never by line count or into tiny single-use wrappers; collapse pass-through helpers inline.
   - Preserve error handling and validation whenever moving or merging code.
   - Replace long positional parameter lists ($> 4$ args) with a single typed options object.
   - Rename vague identifiers (`data`, `res`, `handle`, `temp`) to domain nouns; ensure `get*`/`is*` functions never cause side effects.
   - Delete comments that restate *what* the code does; keep comments only for *why* a non-obvious constraint exists.
3. **Strict Behavior Preservation:** Never mix feature changes with refactoring. Run targeted tests before and after each simplification.

## 3. Anti-Rationalization Guardrails
- *"It works, so leave messy logic alone"* $\rightarrow$ Messy code hides bugs and wastes future LLM context tokens.
- *"Clever one-liner is shorter"* $\rightarrow$ Explicit, linear steps beat dense nested ternaries or unreadable regexes.
