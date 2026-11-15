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
1. **Lookup Facts & Exact Versions Yourself:** Check directory tree, manifests (`package.json`/`pyproject.toml`/lockfiles), code paths, `GLOSSARY.md` (or `GLOSSARY-MAP.md`), `SPEC.md`, and `docs/adr/` first—never ask questions the codebase answers, only escalate **decisions**.
2. **Source-Driven Verification (`source-driven-development`):** For framework/library patterns (auth, routing, state, migrations), verify detected versions against official docs/changelogs/MDN and cite sources—never build from stale memory, blogs, or Stack Overflow.
3. **Active Domain Modeling (`domain-modeling`) & Multi-Domain Map:** Challenge fuzzy terminology (*"Customer vs. User?"*) and keep `GLOSSARY.md` strictly domain definitions + `_Avoid_` synonyms (created lazily). If one request spans multiple independent capabilities, agree a compact acyclic Capability Map (`Module id | Responsibility | Depends on`) before writing module specs.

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
