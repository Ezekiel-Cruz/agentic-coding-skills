---
name: codebase-audit-architecture
description: >-
  Token-efficient codebase structure mapping, Deep vs. Shallow module auditing,
  Design-It-Twice interface comparison, and C4 architecture analysis (distilled
  from Matt Pocock's improve-codebase-architecture, codebase-design,
  setup-ts-deep-modules, Graphify-Labs/graphify, and Codebase Cartographer).
  Activate when asked to read, map, audit, or improve a repository's current
  structure or architecture.
---

# Codebase Cartographer & Deep-Module Architecture Audit

*Map the tree first. Never read full files blindly. Turn shallow wrappers into deep modules.*

## 1. Map-First Discovery Protocol (98% Token Savings)
When reading or auditing an existing codebase structure, follow this strict order:
0. **Graph-First When Indexed (`Graphify-Labs/graphify`):** If `graphify-out/graph.json` exists, first verify freshness vs. working tree (`git status -s` / `git diff --name-only` since graph build; run `graphify update .` when stale or after edits), then run `graphify query "<question>" --budget 1500` (or `graphify path` / `explain`) *before* `grep` sweeps, reading raw files only at returned lines and distinguishing `EXTRACTED` vs `INFERRED` edges. Skip building graphs on small/single-lookup tasks; suggest AST-only `--no-viz` (gitignored `graphify-out/`) only for large unfamiliar repos.
1. **Tree & Manifests First:** List top 2–3 directory levels (excluding `node_modules`, `.git`, `dist`, build caches) and read root manifests (`package.json`, `pyproject.toml`, `go.mod`, `tsconfig.json`).
2. **Hotspot & Churn Check:** Run `git log --stat -n 10 --oneline` (if a git repo) to see where active changes and friction cluster.
3. **Interfaces Before Bodies:** Use targeted `grep` / symbol search to inspect exported types, routes, and entry points (`index.*`, `main.*`, `app.*`, `schema.*`) before reading full implementation files.

## 2. Deep vs. Shallow Module Audit (`codebase-design` + `improve-codebase-architecture`)
Evaluate structure using module depth (capability behind a small interface) and seam discipline:
- **The Deletion & Seam Tests:** *"If we delete this module, does complexity vanish (pass-through), or scatter to N callers?"* Remember: **1 adapter = hypothetical seam; 2+ adapters (e.g., prod + test fake) = real seam.** Keep internal test seams private—never leak them into the public interface.
- **4-Tier Dependency Deepening (`DEEPENING.md`):** (1) **In-process** (merge & test directly), (2) **Local-substitutable** (test via PGLite/SQLite/tmpfs), (3) **Remote-owned** (inject port + prod/in-memory adapters), (4) **True external** (inject SDK/mock port). Delete obsolete shallow unit tests once deepened interface tests replace them.
- **Entry-Point Boundaries (`setup-ts-deep-modules`):** Expose package capabilities only via root entry points (never deep-import subfolders or create catch-all barrel re-exports); enforce with `dependency-cruiser` / lint boundary rules when modularizing.
- **Design It Twice:** For critical new modules or deep refactors, compare **2–3 distinct interfaces** (minimal entry points vs. common-caller default vs. ports & adapters) on *Depth* and *Locality* before coding.

## 3. Token-Efficient Audit Output (Replaces Heavy HTML Reports)
Output a concise Markdown architecture report containing:
1. **System Map (Mermaid C4 Container/Module Diagram):** A clean `<20 line` `flowchart TD` or `LR` showing entry points, core domain modules, and data stores.
2. **Top 3–5 Structural Bottlenecks Table:** Columns: `Module / Path`, `Smell (Shallow / Coupling / Seam)`, `Proposed Deepening Fix`, `Impact vs. Effort`.
3. **Next Action:** Ask which candidate the user wants to refactor or spec first.
