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

1. **Audit & Grounding ([`codebase-audit-architecture`](./codebase-audit-architecture/SKILL.md) & [`codebase-grounding`](./codebase-grounding/SKILL.md)):** Query `graphify-out/` or inspect top dirs/manifests/churn (`research` for `10+` files); use `codebase-grounding` for `How/Why/Recall`; evaluate module depth, seams, *Design It Twice*, `<20-line` C4 + bottlenecks.
2. **Context & Checkpoints ([`workflow-architecture-context`](./workflow-architecture-context/SKILL.md)):** `<60-line` anchor, phase transitions (`Continue -> /clear -> Subagent -> /compact`), throwaway spikes, and Tier 2/3 unbiased checkpoints.
3. **Grill & Seam Spec ([`grill-and-spec`](./grill-and-spec/SKILL.md)):** Check repo versions/`GLOSSARY.md`/ADRs first; use `/grill-me` or `ask_question` (`1–3` questions/round to `>=95%`); output `<120-line` seam spec + qualified ADR.
4. **Critique Tier 2/3 Design ([`architecture-critic`](./architecture-critic/SKILL.md)):** Fresh-context `research` critic (*"Attack; do NOT validate"*) on SPOFs, `10x` cliffs, one-way doors, and YAGNI (skip Tier 1).
5. **Task Breakdown ([`task-breakdown-plan`](./task-breakdown-plan/SKILL.md)):** Tier 1 (`<3` files) inline; Tier 2 (`3–7`) vertical tracer-bullet slices (or Expand–Contract); Tier 3 (`8+`) plan artifact + sign-off + verify commands.
6. **Subagent Delegation ([`subagent-delegation`](./subagent-delegation/SKILL.md)):** On Tier 2/3 multi-domain work, dispatch `research` gatherers or write-isolated `self` slice workers and synthesize `<=25`-line packets at Head AI.
7. **ICM Workspaces ([`icm-workspace`](./icm-workspace/SKILL.md)):** For agent pipelines/knowledge hubs/docs vaults (never app `src/` trees), scaffold numbered stages + `CONTEXT.md` and pass the **Walk Test**.
