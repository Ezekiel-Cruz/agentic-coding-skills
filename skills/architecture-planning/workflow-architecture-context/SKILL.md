---
name: workflow-architecture-context
description: >-
  How the AI understands, retains, and executes architecture and plans (matklad
  ARCHITECTURE.md + muratcankoylan Context Engineering + obra/superpowers +
  mattpocock/skills phase-boundaries & prototype), plus unbiased subagent
  orchestration. Activate when designing workflows, anchoring architectural
  context, running throwaway spikes, or delegating unbiased QA/review subagents.
---

# AI Architecture Mental Model, Phase Context & Unbiased Subagents

*Anchor invariants first, respect phase boundaries, test risky ideas with throwaway spikes, and verify via fresh-context subagents.*

## 1. Compact Architecture Mental Model (`ARCHITECTURE.md` + Context Engineering)
Prevent mid-task context drift with a `<60-line` mental model (`ARCHITECTURE.md` or inline anchor) containing 3 blocks:
1. **Bird's-Eye Data Flow:** 1-line pipeline (`Client UI -> API Router/Schema -> Service -> Repository/Model -> DB`).
2. **Codemap & Negative Boundaries:** Top-level map + explicit forbidden crossings (*no SQL in routers; no `AsyncSession` in sync repos; no raw hex colors outside CSS tokens*).
3. **Plan-to-Execution Traceability Ledger:** Bind each active slice to `[Spec Seam] -> [Target Files] -> [Verification Gate]`.
4. **Recency Ordering & Confusion Guard (`context-engineering`):** Put stable rules/specs first and active file + live error + task **last** (counter lost-in-the-middle); prune resolved errors/old drafts early; emit explicit `CONFUSION` / `MISSING REQUIREMENT` options instead of silently guessing.

## 2. Phase Boundaries & Throwaway Spikes (`mattpocock/skills`)
- **Phase-Boundary Context Hygiene (`PHASE-BOUNDARIES.md`):** Never `/compact` mid-phase. At phase transitions (`Grill -> Build -> QA`), pick top-down: (1) **Continue** if primary reasoning & budget remain, (2) `/clear` if old context is disposable, (3) **Subagent** (pass **context pointers**—paths, spec, commits—never pasted prose dumps), (4) `/compact <next-focus>` only as a last resort.
- **Throwaway Spikes (`prototype`):** When uncertain about state transitions or UI layout, build a clearly labeled disposable spike (in-memory only, zero tests/abstractions; pure logic core or `2–3` structural `?variant=` UI layouts), capture the validated decision into real code/spec, then delete the prototype shell before shipping.

## 3. Where to Add Subagents for Zero Bias & High ROI (`subagent-driven-development`)
Pipeline: `1. /architect -> 2. /backend or /design -> 3. /qa -> 4. /quality`. Spawn `invoke_subagent` **only** at 3 high-ROI checkpoints (skip for Tier 1 `<3` files), instructing every subagent: *zero narration between routine tool calls, zero prose filler, and terse `path:line — symbol/issue — note` output (preserving signal words like `if/unless/never/must/defaults to` and exact symbol names)*:
1. **Checkpoint A — Discovery (`research` in `/architect`):** Read $10+$ unfamiliar files out-of-band (instructing it to query `graphify-out/graph.json` first if present before grepping); return `<30-line` `path:line — symbol — note` Codemap + seams.
2. **Checkpoint B — Unbiased Spec, Doubt & QA Verifier (`research`/`self` in `/qa`, `/quality` & in-flight):** For Tier 2/Tier 3 post-build checks, pass **ONLY** spec, `git diff`, and checklist; for risky in-flight decisions (`doubt-driven-development`: concurrency, auth, irreversible migrations), extract `ARTIFACT + CONTRACT` stripped of reasoning/`CLAIM`, ask a fresh subagent *"Find issues; do NOT validate"*, reconcile (`Contract misread > Actionable > Trade-off > Noise`, `<= 3` cycles), and stop/escalate on *doubt theater* (`2+` cycles with `0` fixes).
3. **Checkpoint C — Live UI Verification (`browser` in `/design` & `/qa`):** Verify DOM, responsive viewports, and interactive states (`Model: "flash"`).
