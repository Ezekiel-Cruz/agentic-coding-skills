---
name: grill-and-spec
description: >-
  Structure-aware requirement interview, active domain modeling
  (GLOSSARY.md/ADRs), and seam-first specification generator (distilled from
  Matt Pocock's grill-with-docs, grilling, domain-modeling, to-spec, and Addy
  Osmani's interview-me). Activate when requirements are ambiguous, before
  building a new feature, or when asked to grill or write a spec.
---

# Grill, Domain Modeling & Seam-First Spec Skill

*Read the structure first, resolve the design tree and domain language second, write code last.*

## Phase 0: Structure, Glossary & Fact Check (Token-Efficient)
Before asking the user questions on an existing repo:
1. **Lookup Facts Yourself:** Check directory tree, manifests, code paths, `GLOSSARY.md` (or `GLOSSARY-MAP.md` for multi-context repos), `SPEC.md`, and `docs/adr/` first—never ask questions the codebase answers, only escalate **decisions**.
2. **Active Domain Modeling (`domain-modeling`):** Challenge fuzzy or conflicting terminology immediately (*"Customer vs. User?"*) and cross-reference prose against code. Keep `GLOSSARY.md` strictly domain definitions + `_Avoid_` synonyms (zero implementation details), creating files lazily only when resolved.

## Phase 1: Design-Tree Grilling (One Round at a Time)
1. **Map the Frontier:** Ask **1–3 prerequisite questions max** whose answers unlock downstream branches (word recommendations so `"yes"` accepts the default; use `ask_question` when options fit).
2. **Challenge Weak Assumptions:** Stress-test state sync, edge scenarios, and simpler YAGNI alternatives.
3. **Stop Condition:** Continue until intent confidence reaches >=95% or the user says "proceed to spec."

## Phase 2: Seam-First Specification & ADR (`to-spec` + `ADR-FORMAT`)
Once decisions are locked, output a compact specification (<120 lines) containing:
1. **Problem & Goal:** 2–3 sentences defining the exact outcome.
2. **Domain & Data Model:** Canonical types, schemas, and `GLOSSARY.md` terms.
3. **Boundaries & Constraints:** Explicit NFRs (auth, latency, limits) and **out-of-scope** YAGNI cuts.
4. **Testing Seams (Pre-Agreed TDD):** Exact public module boundaries/interfaces where tests will live.
5. **ADR Note (`docs/adr/NNNN-slug.md` Only When All 3 Hold):** Hard to reverse + surprising without context + genuine trade-off (`Context | Decision | Rejected Options/Consequences`).
