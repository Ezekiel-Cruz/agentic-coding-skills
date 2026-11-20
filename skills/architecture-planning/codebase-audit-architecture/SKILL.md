---
name: codebase-audit-architecture
description: >-
  Map repo structure token-efficiently, audit Deep vs. Shallow modules, compare
  interfaces (Design It Twice), and draw C4 architecture diagrams.
---

# Codebase Cartographer & Deep-Module Architecture Audit

*Map the tree before reading bodies. Collapse shallow pass-through wrappers into deep modules.*

## 1. Map-First Discovery Protocol
Read codebases top-down before opening full source files:
0. **Graph-First When Indexed:** If `graphify-out/graph.json` exists, check freshness (`git status -s` / `git diff --name-only`; run `graphify . --update` if stale/edited), read `graphify-out/GRAPH_REPORT.md` (god nodes/communities) first, then query `graphify query "<question>" --budget 1500` (or Graphify MCP) before grepping—distinguishing `EXTRACTED` vs `INFERRED` edges and reading only returned lines. Skip building graphs on small lookups (`<10` files); suggest AST-only `--no-viz` (gitignored) only for large unfamiliar repos.
1. **Tree & Manifests:** Inspect top `2–3` directory levels (excluding `node_modules`, `.git`, `dist`, build caches) and root manifests (`package.json`, `pyproject.toml`, `go.mod`, `tsconfig.json`).
2. **Churn Hotspots:** Run `git log --stat -n 10 --oneline` to find high-friction files.
3. **Interfaces First:** Grep/inspect exported types, routes, and entry points (`index.*`, `main.*`, `app.*`, `schema.*`) before bodies.

## 2. Deep vs. Shallow Module Audit
- **Deletion & Seam Tests:** *"Delete this module—does complexity vanish (pass-through) or scatter to N callers?"* Remember: **1 adapter = hypothetical seam; 2+ adapters (prod + test fake) = real seam.** Keep internal test seams private.
- **4-Tier Dependency Deepening:** `(1)` In-process (merge & test directly) -> `(2)` Local-substitutable (PGLite/SQLite/tmpfs) -> `(3)` Remote-owned (port + prod/in-memory adapters) -> `(4)` True external (SDK/mock port). Delete obsolete shallow unit tests once deepened seam tests replace them.
- **Entry-Point & Dependency Rule:** Expose capabilities only via root entry points (ban deep subfolder imports and catch-all barrel re-exports); keep core domain free of HTTP/framework/ORM imports (dependencies point inward via ports/adapters) and enforce with `dependency-cruiser`/lint rules.
- **Design It Twice:** For critical new modules or refactors, compare `2–3` distinct interfaces on *Depth* and *Locality* before coding.

## 3. Concise Audit Report
Output strictly: **(1)** `<20-line` Mermaid C4 `flowchart TD/LR` (entries, modules, stores), **(2)** Top 3–5 bottlenecks (`Module/Path | Smell | Deepening Fix | Impact/Effort`), and **(3)** Ask which candidate to tackle first.
