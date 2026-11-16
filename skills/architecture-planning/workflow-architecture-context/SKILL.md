---
name: workflow-architecture-context
description: >-
  Anchor <60-line architecture invariants, manage phase context (/clear vs
  subagent), run throwaway spikes, and orchestrate 3 zero-bias subagent checkpoints.
---

# AI Architecture Mental Model, Phase Context & Unbiased Subagents

*Anchor invariants upfront, preserve clean phase transitions, test risk in disposable spikes, and verify via fresh-context subagents.*

## 1. Compact Architecture Anchor (`< 60` Lines)
Prevent context drift with an inline or `ARCHITECTURE.md` anchor containing 3 blocks:
1. **Bird's-Eye Data Flow:** 1-line pipeline (`Client UI -> API Router/Schema -> Service -> Repo/Model -> DB`).
2. **Codemap & Negative Boundaries:** Top-level directories + forbidden crossings (*no SQL in routers; no `AsyncSession` in sync repos; no raw hex colors*).
3. **Traceability Ledger:** Bind each active slice to `[Spec Seam] -> [Files] -> [Verification Gate]`.
4. **Recency & Confusion Guard:** Place stable rules first and active file + live error + task **last**; prune resolved errors early; emit explicit `CONFUSION` / `MISSING REQUIREMENT` options rather than silently guessing.

## 2. Phase Hygiene & Throwaway Spikes
- **Phase Transitions (`Grill -> Build -> QA`):** Never `/compact` mid-phase. Pick top-down at boundaries: **(1) Continue** if reasoning & budget remain -> **(2) `/clear`** if old context is disposable -> **(3) Subagent** passing **file/commit pointers** (never prose dumps) -> **(4) `/compact <next-focus>`** last resort.
- **Throwaway Spikes:** For uncertain state machines or UI layouts, build an explicitly disposable prototype (in-memory only, zero tests/abstractions, or `2–3` `?variant=` layouts), lock the verified decision into real code/spec, then delete the spike.

## 3. Three High-ROI Subagent Checkpoints (`1. /architect -> 2. Build -> 3. /qa -> /quality`)
Skip subagents on Tier 1 (`< 3` files); for parallel gatherers or disjoint small-task writers feeding the Head AI, use [`subagent-delegation`](../subagent-delegation/SKILL.md). Instruct every spawned subagent: *zero routine narration, zero prose filler, terse `path:line — symbol/issue — note` preserving signal words (`if/unless/never/must/defaults to`) and exact symbol names*:
1. **Checkpoint A — Discovery (`research` in `/architect`):** Survey `10+` unfamiliar files (checking `graphify-out/graph.json` first if present) and return a `<30-line` Codemap + seams.
2. **Checkpoint B — Unbiased Spec, Doubt & QA (`research`/`self`):** For Tier 2/3 post-build checks, pass **only** spec, `git diff`, and checklist; for high-risk in-flight code (concurrency, auth, irreversible migrations), extract `ARTIFACT + CONTRACT` stripped of reasoning/`CLAIM`, ask *"Find issues; do NOT validate"*, reconcile (`Contract misread > Actionable > Trade-off > Noise`, `<= 3` cycles), and stop on *doubt theater* (`2+` zero-fix cycles).
3. **Checkpoint C — Live UI Verification (`browser`, `Model: "flash"`):** Verify DOM, viewports, and interactive states.
