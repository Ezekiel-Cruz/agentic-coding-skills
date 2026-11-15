---
name: systematic-debugging
description: >-
  Disciplined root-cause debugging, tight red-capable feedback loops,
  repro minimization, 3-5 falsifiable hypotheses, defense-in-depth, and seam TDD
  (distilled from obra/superpowers systematic-debugging & defense-in-depth and
  mattpocock/skills diagnosing-bugs). Activate whenever diagnosing a bug,
  performance regression, or cross-layer failure.
---

# Systematic Debugging, Tight Loops & Defense-in-Depth Skill

*Build a fast red-capable loop first, minimise the repro, rank hypotheses, and fix with defense-in-depth.*

## 1. Tight Red-Capable Feedback Loop & Minimization (`diagnosing-bugs` + `obra/superpowers`)
Never guess or jump to fixes before proving the exact failure signal:
1. **Tight Feedback Loop First:** Build one fast (`<5s`), deterministic, unattended command proving the exact user symptom (seam test $\rightarrow$ `curl` $\rightarrow$ CLI fixture diff $\rightarrow$ headless browser $\rightarrow$ trace replay $\rightarrow$ differential/`git bisect run`). For flaky bugs, **amplify failure rate** (100× loop, seed RNG, timing stress). If no loop is possible, stop and ask for env/logs—do not guess. **Redact all secrets/auth tokens as `<REDACTED>`.**
2. **Read Bottom-Up & Minimise:** Run the repro, read stack traces from innermost frame, trace contracts (**UI $\rightarrow$ Router/Schema $\rightarrow$ Service $\rightarrow$ Repo/Migration**), and strip non-load-bearing inputs/config until every remaining element is essential. For perf regressions, take a timing/profiler baseline before fixing.
3. **3–5 Ranked Falsifiable Hypotheses:** State *"If X, changing Y removes symptom"* before probing one variable at a time via debugger or tagged logs (`[DEBUG-<id>]`); write a failing seam regression test before fixing.
4. **The Rule of 3 & Cleanup Gate:** If **<3** fixes fail, revert and re-read evidence; if **3 fixes fail, STOP coding** and realign with the user. Before done: delete all `[DEBUG-...]` tags, delete temporary harnesses, verify regression test passes, and re-run the **un-minimised** Phase 1 loop.

## 2. Defense-in-Depth Fix Verification (`obra/superpowers/defense-in-depth`)
When bad state or unauthorized input crosses layers, fix across all 3 boundaries:
1. **Entry Boundary:** Validate/reject at UI form + API schema (`Pydantic`/`Zod`).
2. **Domain Service Guard:** Enforce business/ownership invariants inside services.
3. **Storage Invariant:** Enforce DB constraints (`NOT NULL`, `UNIQUE`, `CHECK`, FK).

## 3. Safe Database & Runtime Guardrails
- **Disposable Test DB Only:** Confirm DB tests hit an isolated test DB—never production or shared dev data.
- **Runtime Fidelity:** Keep sync SQLAlchemy `Session` fixtures consistent (`-p no:anyio`); isolate single Vitest files (`NODE_OPTIONS=--no-experimental-webstorage`).
