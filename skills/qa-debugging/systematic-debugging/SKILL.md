---
name: systematic-debugging
description: >-
  Disciplined 4-phase root-cause debugging, cross-layer contract tracing,
  defense-in-depth validation, and seam-first TDD (distilled from
  obra/superpowers systematic-debugging & defense-in-depth and
  mattpocock/skills). Activate whenever diagnosing a bug, fixing a failing
  test/build, or investigating cross-layer regressions.
---

# Systematic Debugging, Defense-in-Depth & Root Cause Skill

*No fix without root-cause proof. Trace across the full contract and validate at every layer.*

## 1. The 4-Phase Root-Cause Loop (`obra/superpowers` + `mattpocock/skills`)
Never guess or apply "shotgun" patches. Execute in strict order:
1. **Reproduce & Read Bottom-Up:** Run the single failing test or reproduction command first (`pytest path/to/test.py -k name -q` or `npx vitest run path/to/file.test.tsx`). Read stack traces bottom-up from the innermost frame.
2. **Trace Cross-Layer Contracts:** Never infer behavior from filenames alone. Trace data flow end-to-end: **Client UI state & API caller -> Backend Router/Schema -> Service (transactions/idempotency) -> Repository/Model/Alembic migration -> Tests**. Check `git diff` for recent regressions.
3. **Falsifiable Hypothesis & Seam Test:** State a 1-sentence root-cause hypothesis. Write a focused regression test at the public module seam that fails *before* the fix and passes *after*.
4. **The Rule of 3 (Hard Stop):**
   - Track failed fix attempts on the same issue.
   - If **< 3 fixes** fail, revert the failed guess, re-read the evidence, and test a new hypothesis.
   - If **3 fixes fail**, **STOP coding immediately.** Report what was tried, explain why the assumption or architecture is mismatched, and align with the user before trying a 4th fix.

## 2. Defense-in-Depth Fix Verification (`obra/superpowers/defense-in-depth`)
When a bug is caused by invalid data, missing state, or unauthorized access crossing layers, enforce **Defense-in-Depth** (do not patch only the crash site):
1. **Entry Boundary:** Validate/reject malformed input at the UI form or API schema (`Pydantic`/`Zod`).
2. **Domain Service Guard:** Enforce business/ownership invariants inside the service layer.
3. **Storage Invariant:** Enforce DB constraints (`NOT NULL`, `UNIQUE`, `CHECK`, FK) so bad state can never be persisted.

## 3. Safe Database & Runtime Debugging Guardrails
- **Disposable Test DB Only:** Confirm DB-backed tests target an isolated disposable test database—never production or shared dev data.
- **Runtime Fidelity:** In Python backends, keep synchronous SQLAlchemy `Session` fixtures consistent (`-p no:anyio`; never mix `AsyncSession` into sync repositories). In Next.js/React clients, preserve unrelated worktree edits and run single test files first to avoid jsdom heap spikes.
