---
name: grill-and-spec
description: >-
  Clarify requirements via design-tree interviews, active domain modeling
  (GLOSSARY.md), repo fact lookups, and <120-line seam-first specs & ADRs.
---

# Grill, Domain Modeling & Seam-First Spec Skill

*Read code facts first, lock domain language second, write specs third, code last.*

## 1. Structure, Versions & Domain Check
Before asking the user anything on an existing repo:
1. **Lookup Code & Versions First:** Check tree, manifests/lockfiles, paths, `GLOSSARY.md`/`GLOSSARY-MAP.md`, `SPEC.md`, and `docs/adr/`—never ask what code answers; escalate **decisions** only.
2. **Source-Driven Docs:** Verify detected framework/library APIs against official docs/changelogs/MDN (plus `modern-web-guidance` plugin for frontend web platform features) and cite sources—never rely on stale memory.
3. **Active Domain Modeling:** Challenge ambiguous terms (*Customer vs. User?*) and maintain `GLOSSARY.md` (`Terms + _Avoid_` synonyms, lazily created). For multi-capability requests, agree an acyclic `Capability Map (Module | Responsibility | Depends on)` first.

## 2. Design-Tree Grilling (One Round at a Time)
1. Ask **1–3 prerequisite questions max** unlocking downstream branches (word defaults so `"yes"` confirms; recommend `/grill-me` or use `ask_question` when interactive plan/design decisions need alignment).
2. Stress-test state sync, edge cases, and YAGNI simplifications until intent confidence reaches `>=95%` (or user says *"proceed to spec"*).

## 3. Seam-First Spec & Qualified ADR (`< 120` Lines)
Output compactly: **(1) Problem & Goal** (`2–3` sentences), **(2) Domain & Data Model** (`GLOSSARY.md` aligned), **(3) NFRs, Tier-3 Capacity Math (QPS/storage/trade-offs) & YAGNI Cuts**, **(4) Testing Seams** (exact public TDD boundaries), and **(5) `docs/adr/NNNN-slug.md`** *only* when hard to reverse + non-obvious + genuine trade-off (`Context | Decision | Alternatives/Consequences`).
