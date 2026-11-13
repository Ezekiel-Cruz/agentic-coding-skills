---
name: codebase-audit-architecture
description: >-
  Token-efficient codebase structure mapping, Deep vs. Shallow module auditing,
  and C4 architecture analysis (distilled from Matt Pocock's
  improve-codebase-architecture and Codebase Cartographer). Activate when asked
  to read, map, audit, or improve a repository's current structure or architecture.
---

# Codebase Cartographer & Deep-Module Architecture Audit

*Map the tree first. Never read full files blindly. Turn shallow wrappers into deep modules.*

## 1. Map-First Discovery Protocol (98% Token Savings)
When reading or auditing an existing codebase structure, follow this strict order:
1. **Tree & Manifests First:** List top 2–3 directory levels (excluding `node_modules`, `.git`, `dist`, build caches) and read root manifests (`package.json`, `pyproject.toml`, `go.mod`, `tsconfig.json`).
2. **Hotspot & Churn Check:** Run `git log --stat -n 10 --oneline` (if a git repo) to see where active changes and friction cluster.
3. **Interfaces Before Bodies:** Use targeted `grep` / symbol search to inspect exported types, routes, and entry points (`index.*`, `main.*`, `app.*`, `schema.*`) before reading full implementation files.

## 2. Deep vs. Shallow Module Audit (`improve-codebase-architecture`)
Evaluate the current structure using John Ousterhout's module depth principles:
- **The Deletion Test:** *"If we delete this module/layer, does complexity vanish, or just move to callers?"* Flag **shallow modules** (pass-through wrappers, fragmented 20-line helper files, interfaces with 1 implementation) where the interface is as complex as the body.
- **Locality & Coupling:** Flag features that require editing 5+ scattered directories for a single domain change, or cyclic imports across layers.
- **Boundary & Seam Integrity:** Check where external I/O (DB, network, auth, filesystem) enters the system and whether core business logic has clean, testable **seams**.

## 3. Token-Efficient Audit Output (Replaces Heavy HTML Reports)
Output a concise Markdown architecture report containing:
1. **System Map (Mermaid C4 Container/Module Diagram):** A clean `<20 line` `flowchart TD` or `LR` showing entry points, core domain modules, and data stores.
2. **Top 3–5 Structural Bottlenecks Table:** Columns: `Module / Path`, `Smell (Shallow / Coupling / Seam)`, `Proposed Deepening Fix`, `Impact vs. Effort`.
3. **Next Action:** Ask which candidate the user wants to refactor or spec first.
