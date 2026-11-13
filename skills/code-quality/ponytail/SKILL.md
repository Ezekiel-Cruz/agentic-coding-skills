---
name: ponytail
description: >-
  Enforces the Ponytail 7-Rung YAGNI Decision Ladder, Andrej Karpathy's 4 Laws
  of Agentic Coding, and anti-over-engineering audits (distilled from
  DietrichGebert/ponytail and forrestchang/andrej-karpathy-skills). Activate
  when writing minimalist code, auditing for bloat, or preventing over-engineering.
---

# Ponytail & Karpathy Minimalist Coding Skill

*The best code is the code you never wrote. A 50-line direct solution beats a 500-line abstraction.*

## 1. Karpathy's 4 Laws of Agentic Coding (`andrej-karpathy-skills`)
1. **Think Before Coding (Zero Silent Assumptions):** State assumptions explicitly. If requirements conflict or are ambiguous, surface the tradeoff before writing code.
2. **Simplicity First:** Write the minimum code that solves the stated problem. No speculative abstractions, no "just in case" config flags, and no premature hierarchy.
3. **Surgical Changes Only:** Touch only the lines required by the request. Never perform drive-by reformatting, comment deletion, or refactoring of adjacent unrelated code. Clean up only the orphans (unused imports/variables) created by your own edit.
4. **Goal-Driven Execution:** Convert every request into a concrete, verifiable check (`test`, `typecheck`, `lint`, or invariant) before coding.

## 2. The Ponytail 7-Rung Decision Ladder (`DietrichGebert/ponytail`)
Before writing or approving any new code, evaluate in strict sequence:
1. **Existence (YAGNI):** Does this feature/abstraction need to exist right now?
2. **Codebase Reuse:** Does an existing function, component, or type in the repo already do this?
3. **Standard Library:** Does the language's built-in standard library cover it?
4. **Native Platform:** Does a browser, OS, or runtime primitive solve it (`<dialog>`, `Intl`, `URLSearchParams`, native `fetch`, CSS grid)?
5. **Existing Dependencies:** Can an already-installed package handle it without adding a new dependency?
6. **One-Line Clarity:** Can it be written directly inline without a single-use wrapper function or factory class?
7. **Minimum Viable Code:** Write the smallest, clearest implementation possible.

## 3. Hard Safety Boundaries (Never Cut)
Never remove input validation at trust boundaries, error handling, auth/permission checks, accessibility (`ARIA`/semantic HTML), or strict type safety.

## 4. Workflow: Ponytail Bloat Audit (`ponytail-review` / `ponytail-audit`)
1. Inspect changed or target files (`git diff --stat` + targeted `read_file`).
2. Flag single-use wrappers, reinvented stdlib helpers, single-caller config parameters, and heavy dependencies added for `<50` lines of logic.
3. Output a compact **Removable Bloat** table (`File:Line | Smell | Minimal Replacement | Lines Saved`) + 1-line footer: `Skipped | Unchecked | Watch Risk`.
