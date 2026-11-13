---
name: grill-and-spec
description: >-
  Structure-aware requirement interview, domain glossary/ADR alignment, and
  seam-first specification generator (distilled from Matt Pocock's grill-with-docs,
  to-spec, and Addy Osmani's interview-me). Activate when requirements are
  ambiguous, before building a new feature, or when asked to grill or write a spec.
---

# Grill & Spec: Structure-Aware Interview & Seam-First Specification

*Read the structure first, resolve the design tree second, write code last.*

## Phase 0: Fast Structure & Glossary Check (Token-Efficient)
Before asking the user questions on an existing repo:
1. Check top-level directory tree, `package.json`/manifests, and any existing `GLOSSARY.md`, `SPEC.md`, or `docs/adr/` files.
2. Never ask the user questions that the existing codebase or config already answers.

## Phase 1: Design-Tree Grilling (One Round at a Time)
1. **Map the Frontier:** Identify unresolved architectural, domain, data-model, and UX assumptions.
2. **Ask 1–3 Prerequisite Questions Max:** Ask only the root questions whose answers unlock the next branch of the design tree (use `ask_question` when multiple-choice options fit).
3. **Challenge Weak Assumptions:** Point out hidden edge cases, state synchronization traps, or simpler alternatives (Ponytail YAGNI check).
4. **Stop Condition:** Continue until intent confidence reaches >=95% or the user says "proceed to spec."

## Phase 2: Seam-First Specification & ADR (`to-spec`)
Once decisions are locked, output a compact specification (<120 lines) containing only:
1. **Problem & Goal:** 2–3 sentences defining the exact outcome.
2. **Domain & Data Model:** Types, schemas, and terminology (aligning with or updating `GLOSSARY.md`).
3. **Boundaries & Constraints:** Explicit NFRs (auth, latency, limits) and what is **out of scope** (YAGNI).
4. **Testing Seams (Pre-Agreed TDD):** Exact module boundaries/interfaces where tests will be written.
5. **ADR Note (If Architectural):** 3-line decision record (`Context` | `Decision` | `Consequences`).
