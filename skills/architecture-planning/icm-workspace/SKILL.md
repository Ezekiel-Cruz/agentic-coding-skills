---
name: icm-workspace
description: >-
  Scaffold or restructure folder-driven agent workspaces using Interpretable
  Context Methodology (ICM: numbered stages, CONTEXT.md, Walk Test) without touching app source trees.
---

# ICM Workspace Architect (`/icm-workspace`)

*Use filesystem layout as agent orchestration for pipelines, knowledge bundles, and record libraries—never renumber app source trees.*

**Scope Guard:** Never apply numbered ICM folders to existing app codebases (`src/`, `app/`, `tests/`, `migrations/`). Use strictly for agent pipelines, knowledge hubs, record libraries, or messy docs/ops workspaces.

## 1. Primitives & Modes (`RinDig/icm-architect`)
Compose with **Sequence** (numbered stages `01_.../`), **Shelf** (stable `_shared/` + `CONTEXT.md` vs. per-run artifacts), and **Catalog** (root index/status) across **Pipeline | Record Library | Knowledge Bundle | Context Map**:
1. **Build Mode:** Extract stages, verification checks, and stable vs. per-run artifacts from the goal; scaffold root `AGENTS.md`/`CONTEXT.md` plus minimal per-stage `CONTEXT.md` (`Inputs | Steps | Outputs | Check`) sized to a `2K–8K`-token working window.
2. **Restructure Mode:** Audit existing files first (`Catalog | Contract | Factory | Product | Dead`), confirm the migration map before moving/renaming, and archive dead files instead of silent deletion.

## 2. Mandatory Walk Test & Hygiene
- **Walk Test:** Spawn a stateless `research` subagent at the workspace root with zero prior history; verify it can orient from `CONTEXT.md`, trace one stage end-to-end, and leave clean state strictly from local files.
- **Link & Quote Check:** Verify every `CONTEXT.md` path/link resolves and cited outputs match source artifacts.
