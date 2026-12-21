---
name: architect
description: >-
  Master Architecture & Planning workflow (/architect): codebase mapping, AI
  phase/spike context, requirement grilling, seam specs, and 3-tier task planning.
---

# Workflow: Architecture, Context & Planning (`/architect`)

*Map structure first, anchor invariants second, lock seam specs third, slice proportional tasks fourth.*

## Workflow Execution Steps
Load each sub-skill only when its phase applies:

1. **Audit Structure & Grounding ([`codebase-audit-architecture`](./codebase-audit-architecture/SKILL.md) & [`codebase-grounding`](./codebase-grounding/SKILL.md)):** Check `graphify-out/graph.json` or inspect top directory levels, manifests, and recent git churn before reading source (`research` subagent for `10+` unfamiliar files). For feature-level `How/Why` tracing or resuming interrupted work, run `codebase-grounding` first. Evaluate module depth, Deletion/Seam tests (*2+ adapters = real seam*), entry-point boundaries, and *Design It Twice*; output `<20-line` Mermaid C4 diagram + Top 3–5 bottlenecks.
2. **Anchor Context & Checkpoints ([`workflow-architecture-context`](./workflow-architecture-context/SKILL.md)):** Keep a `<60-line` 3-block anchor (*Data Flow | Codemap & Boundaries | Slice Ledger*), handle phase transitions top-down (`Continue -> /clear -> Subagent pointers -> /compact`), isolate uncertainty in throwaway spikes, and gate Tier 2/3 verification via fresh-context subagents.
3. **Grill & Lock Seam Spec ([`grill-and-spec`](./grill-and-spec/SKILL.md)):** Look up repo versions, `GLOSSARY.md`, and `docs/adr/` first; ask `1–3` prerequisite questions per round until confidence `>=95%`; output a `<120-line` seam-first spec (`Goal | Domain | Boundaries/YAGNI | TDD Seams | Qualified ADR`).
4. **Critique Tier 2/3 Design ([`architecture-critic`](./architecture-critic/SKILL.md)):** Before slicing non-trivial specs/ADRs, spawn a fresh-context `research` critic (*"Attack; do NOT validate"*) across SPOFs/cascades, `10x` cliffs, security/one-way doors, and YAGNI over-engineering (skip Tier 1 `<3` files).
5. **Proportional Task Breakdown ([`task-breakdown-plan`](./task-breakdown-plan/SKILL.md)):** Tier 1 (`<3` files): 3 inline bullets & execute; Tier 2 (`3–7` files): inline file map + vertical tracer-bullet slices (or Expand–Contract for wide refactors) + QA subagent; Tier 3 (`8+` files): plan artifact + user sign-off + per-slice verification commands.
6. **Parallel Gather & Slice Delegation ([`subagent-delegation`](./subagent-delegation/SKILL.md)):** When Tier 2/3 work exceeds one context cleanly (`10+` discovery files or `2+` disjoint slices), dispatch read-only `research` gatherers or write-isolated `self` workers and synthesize `<=25`-line packets back at the Head AI (skip on Tier 1).
7. **ICM Agent Workspaces ([`icm-workspace`](./icm-workspace/SKILL.md)):** Strictly for multi-stage agent pipelines, knowledge hubs, or messy docs/ops vaults (never app `src/` trees), scaffold/restructure numbered folders + `CONTEXT.md` and pass the stateless **Walk Test**.
