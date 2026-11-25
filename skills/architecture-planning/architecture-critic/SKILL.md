---
name: architecture-critic
description: >-
  Red-team Tier 2/3 architecture specs, ADRs, and system designs (/architecture-critic)
  in a fresh subagent context using Pre-Mortem failure scenarios and ATAM trade-offs.
---

# Adversarial Architecture Critic (`/architecture-critic`)

*Attack designs in a fresh context before coding, require concrete failure scenarios, and guard one-way doors.*

**Tier 1 Skip:** Never run on `<3`-file or trivial changes; trigger only on Tier 2/3 specs, ADRs, or new subsystem designs.

## 1. Fresh-Context Adversarial Setup
Spawn a fresh `research` subagent passing **only** the Spec, ADR, or C4 diagram + non-functional constraints—stripped of author justifications—with: *"Attack this design; find failure modes, do NOT validate."*

## 2. Four Critique Lenses (Concrete Scenario Required)
Ban vague *"consider caching/scaling"* notes—every issue must cite a trigger, blast radius, and fix:
1. **SPOFs & Cascade Failures:** Downstream timeouts/retries, missing backpressure or idempotency, partial DB/outbox failure, and race conditions.
2. **Scale & Cost Cliffs:** `10x` load spikes, hot partitions, N+1 bottlenecks, unbounded queues/memory, and lock contention.
3. **Security & One-Way Doors:** Tenant/BOLA isolation, unversioned public contracts, hard-to-reverse schemas, and vendor lock-in without rollback.
4. **YAGNI Over-Engineering:** Speculative abstractions, premature distributed queues/services, or layers removable before coding.

## 3. Verdict & Output Format
- **Format:** `- **[CRITICAL | HIGH | TRADEOFF]** Component — Trigger Scenario -> Blast Radius -> Cheapest Reversible Fix`.
- **Gate:** Resolve `CRITICAL` breaks and `One-Way Door` risks before slicing tasks in [`task-breakdown-plan`](../task-breakdown-plan/SKILL.md).
