# Cross-project installer for Token-Efficient Rules & Categorized Agentic Skill Sets (Windows PowerShell)
param(
    [string]$ProjectPath = ""
)
$ErrorActionPreference = "Stop"

$SkillsRoot = Join-Path $HOME "skills"
$ConfigRoot = Join-Path $HOME ".gemini\config"
$ConfigSkills = Join-Path $ConfigRoot "skills"

Write-Host "==> Creating skill set directories in $SkillsRoot..." -ForegroundColor Cyan

Remove-Item -Path "$SkillsRoot\ui-ux-design\frontend-design" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "$ConfigSkills\frontend-design" -Recurse -Force -ErrorAction SilentlyContinue

$Folders = @(
    "$SkillsRoot\architecture-planning\codebase-audit-architecture",
    "$SkillsRoot\architecture-planning\workflow-architecture-context",
    "$SkillsRoot\architecture-planning\grill-and-spec",
    "$SkillsRoot\architecture-planning\task-breakdown-plan",
    "$SkillsRoot\ui-ux-design\apple-ui",
    "$SkillsRoot\ui-ux-design\apple-mobile-responsive",
    "$SkillsRoot\ui-ux-design\apple-motion-polish",
    "$SkillsRoot\ui-ux-design\ui-ux-audit-tokens",
    "$SkillsRoot\backend-cloud\backend-api-cloud",
    "$SkillsRoot\backend-cloud\database-postgres",
    "$SkillsRoot\backend-cloud\backend-workers-resilience",
    "$SkillsRoot\backend-cloud\backend-security-hardening",
    "$SkillsRoot\qa-debugging\precommit-sonarqube-gate",
    "$SkillsRoot\qa-debugging\tdd-testing-anti-patterns",
    "$SkillsRoot\qa-debugging\systematic-debugging",
    "$SkillsRoot\qa-debugging\webapp-qa-testing",
    "$SkillsRoot\code-quality\ponytail",
    "$SkillsRoot\code-quality\code-review-standards",
    "$SkillsRoot\code-quality\code-simplify",
    "$SkillsRoot\code-quality\git-sync-conflicts",
    "$ConfigSkills"
)

foreach ($Folder in $Folders) {
    New-Item -ItemType Directory -Force -Path $Folder | Out-Null
}

# 1. Global Token Efficiency & Ponytail Rule
@'
# Token Efficiency & Ponytail (YAGNI) Coding Rules

Follow these rules in every turn to minimize token waste, context bloat, and over-engineering while preserving correctness and security.

## 1. The Ponytail 7-Rung Decision Ladder (Code Minimalism)
Before writing any new code, evaluate in strict order:
1. **Does this need to exist at all?** Apply strict YAGNI. Reject speculative features, unrequested configurability, and hypothetical future requirements.
2. **Is it already in the codebase?** Reuse existing helpers, components, types, and patterns instead of duplicating logic.
3. **Does the standard library handle it?** Prefer built-in language primitives over custom utilities.
4. **Does a native platform feature cover it?** Use native browser/OS/runtime capabilities (e.g., native `<dialog>`, `<input type="date">`, `fetch`, CSS grid) before reaching for libraries.
5. **Does an already-installed dependency solve it?** Never add a new package for logic solvable with existing dependencies.
6. **Can it be written cleanly in one line?** Avoid wrapper classes, single-use abstractions, and premature factory patterns.
7. **Minimum implementation:** Write the smallest, clearest implementation that satisfies the requirement.

### Hard Safety Boundaries (Never Cut)
- Never skip input validation at trust boundaries.
- Never remove required error handling, auth/permission checks, or security protections.
- Never sacrifice accessibility or type safety for brevity.

## 2. Context & Tool Token Efficiency
- **Surgical File Reading:** Do not read entire large files when a line range (`StartLine`/`EndLine`) or targeted search (`grep`/`ripgrep`) suffices.
- **Quiet Terminal Commands:** Prefer concise CLI flags (`-q`, `--short`, `--stat`, `--no-pager`, `head`/`tail`) so verbose logs do not flood the context window.
- **Batch Parallel Operations:** Group independent searches, file reads, or edits in parallel rather than taking extra sequential turns.
- **Avoid Redundant Re-reads:** Trust recently read or edited file state unless an external command modified the file.

## 3. Output & Communication Token Efficiency
- **Direct Answers:** Skip conversational filler, preambles ("Certainly!", "Here is the summary..."), and postambles. Lead with the action or answer.
- **No Unsolicited Code Echoing:** After editing a file, do not paste the entire file contents back into chat; link to the modified file and line range instead.
- **Proportional Effort:** Match response length and planning depth to task complexity—do not run multi-page architectural plans for a 5-line bug fix.
'@ | Set-Content -Path (Join-Path $ConfigRoot "GEMINI.md") -Encoding UTF8

# 2A. Architecture & Planning: codebase-audit-architecture
@'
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
'@ | Set-Content -Path "$SkillsRoot\architecture-planning\codebase-audit-architecture\SKILL.md" -Encoding UTF8

# 2B. Architecture & Planning: grill-and-spec
@'
---
name: grill-and-spec
description: >-
  Structure-aware requirement interview, domain glossary/ADR alignment, and
  seam-first specification generator (distilled from Matt Pocock's grill-with-docs,
  to-spec, and Addy Osmani's interview-me). Activate when requirements are
  ambiguous, before building a new feature, or when asked to grill or write a spec.
---

# Grill & Spec: Structure-Aware Interview & Seam-First Specification

*Read the structure first, resolve the design tree second, write code last.*

## Phase 0: Fast Structure & Glossary Check (Token-Efficient)
Before asking the user questions on an existing repo:
1. Check top-level directory tree, `package.json`/manifests, and any existing `GLOSSARY.md`, `SPEC.md`, or `docs/adr/` files.
2. Never ask the user questions that the existing codebase or config already answers.

## Phase 1: Design-Tree Grilling (One Round at a Time)
1. **Map the Frontier:** Identify unresolved architectural, domain, data-model, and UX assumptions.
2. **Ask 1–3 Prerequisite Questions Max:** Ask only the root questions whose answers unlock the next branch of the design tree (use `ask_question` when multiple-choice options fit).
3. **Challenge Weak Assumptions:** Point out hidden edge cases, state synchronization traps, or simpler alternatives (Ponytail YAGNI check).
4. **Stop Condition:** Continue until intent confidence reaches >=95% or the user says "proceed to spec."

## Phase 2: Seam-First Specification & ADR (`to-spec`)
Once decisions are locked, output a compact specification (<120 lines) containing only:
1. **Problem & Goal:** 2–3 sentences defining the exact outcome.
2. **Domain & Data Model:** Types, schemas, and terminology (aligning with or updating `GLOSSARY.md`).
3. **Boundaries & Constraints:** Explicit NFRs (auth, latency, limits) and what is **out of scope** (YAGNI).
4. **Testing Seams (Pre-Agreed TDD):** Exact module boundaries/interfaces where tests will be written.
5. **ADR Note (If Architectural):** 3-line decision record (`Context` | `Decision` | `Consequences`).
'@ | Set-Content -Path "$SkillsRoot\architecture-planning\grill-and-spec\SKILL.md" -Encoding UTF8

# 2C. Architecture & Planning: task-breakdown-plan
@'
---
name: task-breakdown-plan
description: >-
  Proportional 3-tier task sizing and zero-context implementation planning
  (distilled from obra/superpowers brainstorming/writing-plans and
  addyosmani/agent-skills planning-and-task-breakdown). Activate when breaking
  down a feature or spec into an implementation plan or task list.
---

# Proportional Task Breakdown & Execution Planning

*Scale planning ceremony to task size. Never write implementation code during the planning phase.*

## 1. The 3-Tier Sizing Gate (Anti-Token-Burner Rule)
Before writing a plan, classify the task into one of three tiers so small tasks never trigger heavy planning bloat:
- **Tier 1: Spike / Trivial (<3 files, clear fix):** Write **zero** plan files. State a 3-bullet inline approach and execute immediately.
- **Tier 2: Bounded Feature (3–7 files, single module):** Output a compact inline **File Map + 3–6 Checkbox Slices** directly in chat.
- **Tier 3: Architectural / Cross-Cutting (8+ files or new subsystem):** Generate a dedicated plan artifact (or `tasks/plan.md`) and pause for user sign-off before coding.

## 2. Anatomy of a Tier 2 / Tier 3 Plan (`writing-plans`)
Write tasks assuming the executing agent has zero prior context:
1. **Explicit File Map:** List exact paths to `Create`, `Modify`, or `Delete` and each file's single responsibility.
2. **Ordered Vertical Slices (2–5 Min Tasks):** Break work into dependency-ordered slices (`Schema/Types` -> `Core Logic + Seam Test` -> `API/UI Wiring`).
3. **Verification Command per Slice:** Every task must specify the exact command (`npm test <path>`, `pytest`, `tsc --noEmit`) that proves the slice works before moving to the next.
'@ | Set-Content -Path "$SkillsRoot\architecture-planning\task-breakdown-plan\SKILL.md" -Encoding UTF8

# 2D. Architecture & Planning: workflow-architecture-context
@'
---
name: workflow-architecture-context
description: >-
  How the AI understands, retains, and executes architecture and plans
  (matklad ARCHITECTURE.md + muratcankoylan Context Engineering + obra/superpowers
  executing-plans & subagent-driven-development), plus unbiased subagent
  orchestration. Activate when designing workflows, anchoring architectural
  context, executing multi-step plans, or delegating unbiased QA/review subagents.
---

# AI Architecture Mental Model, Plan Execution & Unbiased Subagent Workflow

*Anchor invariants first, trace every task slice to the spec, and verify with a fresh-context subagent.*

## 1. How the AI Understands & Retains the Architecture (`matklad` `ARCHITECTURE.md` + Context Engineering)
To prevent "lost-in-the-middle" context drift across long tasks, build and reference a compact `<60-line` mental model (`ARCHITECTURE.md` or inline Architecture Anchor) containing 3 mandatory blocks:
1. **Bird's-Eye Data Flow:** 1-line pipeline tracing how a request/action moves through layers (`Client UI -> API Router/Schema -> Service -> Repository/Model -> DB`).
2. **Codemap & Negative Boundaries:** Map top-level directories and state explicitly **what must NEVER cross boundaries** (e.g., *"No SQL/ORM in routers; no `AsyncSession` in synchronous SQLAlchemy repos; no raw hex colors outside CSS tokens"*).
3. **Plan-to-Execution Traceability Ledger (`executing-plans`):** When executing a plan the AI created, bind each slice to `[Spec Requirement] -> [Target Files] -> [Verification Command]`. Re-read the active slice and architectural invariants before editing each file so implementation never drifts from the plan.

## 2. End-to-End Task Workflow Pipeline
Route multi-phase engineering work through the 5 Master Workflows in strict order:
`1. /architect (Map, Spec & Plan)` -> `2. /backend or /design (Build)` -> `3. /qa (Test, Pre-Commit & SonarQube)` -> `4. /quality (Diff Review & Simplify)`

## 3. Where to Add Subagents for Zero Bias & High ROI (`subagent-driven-development`)
Main agents suffer from **author confirmation bias** (rationalizing shortcuts they just wrote) and **context pollution** (filling memory with raw search logs). Spawn subagents (`invoke_subagent`) **only** at these 3 high-ROI checkpoints:
1. **Checkpoint A — Read-Heavy Discovery (`research` Subagent in `/architect`):**
   - *When:* Auditing unfamiliar subsystems or grepping across 10+ files.
   - *Why:* Keeps file-search noise out of the main coding context; the subagent returns only the `<30-line` Codemap & seam summary.
2. **Checkpoint B — Unbiased Spec & QA Verifier (`research` or `self` Subagent in `/qa` & `/quality`):**
   - *When:* After completing any **Tier 2 (3–7 files)** or **Tier 3 (8+ files)** implementation.
   - *Zero-Bias Prompt Rule:* Pass the subagent **ONLY**: (1) the original user requirement/spec, (2) the `git diff` / modified file paths, and (3) the test/SonarQube checklist—**never pass the main agent's chain-of-thought excuses**.
   - *Two-Stage Check:* The subagent independently grades **Stage 1: Spec Compliance** (missing requirements or YAGNI bloat) and **Stage 2: QA/Code Quality** (cross-layer bugs, BOLA security, O(n^2) loops, SonarQube rules).
3. **Checkpoint C — Live UI & E2E Verification (`browser` Subagent in `/design` & `/qa`):**
   - *When:* Verifying rendered DOM states, responsive layout, and interactive flows in a live browser (`Model: "flash"`).
- **Anti-Bloat Guardrail (When NOT to Spawn a Subagent):** Never spawn subagents for **Tier 1 (`<3` files)** trivial fixes or tightly coupled sequential edits where handoff overhead exceeds the task size.
'@ | Set-Content -Path "$SkillsRoot\architecture-planning\workflow-architecture-context\SKILL.md" -Encoding UTF8

# 3A. UI/UX Design (Main): apple-ui
@'
---
name: apple-ui
description: >-
  Primary UI/UX design skill enforcing Apple Human Interface Guidelines (HIG),
  macOS/iOS Cupertino aesthetics, and restrained Liquid Glass surfaces (distilled
  from naplesblue/apple-design-skill, dickwu/apple-design-skill, wondelai/skills
  ios-hig-design, and anthropics/skills). Activate as the default design system
  when building, styling, or redesigning any UI, web app, or component.
---

# Apple UI: Cupertino HIG & Liquid Glass Design System

*Calm, tactile, content-first interfaces with optical precision and surgical restraint.*

## 1. Surface & Color Hierarchy (Light & Dark Adaptive)
1. **Unified Surfaces Over Card Clutter:** Group related content using whitespace, subtle `1px` hairlines (`rgba(0,0,0,0.06)` light / `rgba(255,255,255,0.08)` dark), or iOS-style inset grouped lists (`#FFFFFF` rows on `#F2F2F7`/`#F5F5F7` canvas)—never wrap every item in a heavy bordered/shadowed card.
2. **Tonal Neutral Canvas (4-Level Apple Surface Scale):**
   - **Light Mode:** Canvas `#F5F5F7`, Primary Grouped Surface `#FFFFFF`, Secondary Inset Fill `#EFEFF4`, Primary Text `#1D1D1F`, Secondary Text `#6E6E73`.
   - **Dark Mode:** Canvas `#000000`, Elevated Primary `#1C1C1E`, Elevated Secondary `#2C2C2E`, Elevated Tertiary `#3A3A3C`, Primary Text `#F5F5F7`, Secondary Text `#86868B`.
3. **Single Semantic Accent:** Use one crisp accent color (`#0071E3` Apple Blue or brand primary) for primary actions and active states; reserve `#FF3B30` (red), `#FF9500` (amber), and `#34C759` (green) strictly for semantic status.

## 2. Liquid Glass Restraint (`naplesblue/apple-design-skill`)
1. **Only Where Layers Overlap:** Apply translucent glass (`backdrop-filter: blur(20px) saturate(180%)`; `-webkit-backdrop-filter: blur(20px) saturate(180%)`) **only** on floating chrome that scrolls over content (sticky navbars, bottom tab bars, floating toolbars, sheets, popovers)—never on static body cards.
2. **Specular Hairline Rim:** Pair glass surfaces with a subtle inner/top highlight (`border: 1px solid rgba(255,255,255,0.22)` in light / `rgba(255,255,255,0.12)` in dark) and soft ambient elevation (`0 8px 30px rgba(0,0,0,0.08)`).

## 3. Optical Geometry, Typography & HIG Layout (`dickwu/apple-design-skill` + `wondelai/skills`)
1. **Concentric Corner Radii:** Nested elements must share optical curvature: `R_outer = R_inner + padding` (e.g., `20px` outer card with `8px` padding uses `12px` inner button radius).
2. **Fluid Apple Typography (`clamp()`):** Use `-apple-system, BlinkMacSystemFont, "SF Pro Display", "SF Pro Text", "Inter", sans-serif`. Scale headings fluidly across mobile/desktop (`clamp(1.5rem, 2.5vw + 1rem, 2.5rem)`), apply tight tracking (`-0.025em`) on display titles, `1.45–1.6` line-height on body copy (`max-width: 65ch`), and `font-variant-numeric: tabular-nums` on all metrics/tables.
3. **Adaptive Bento Grid & Hit Targets:** Use asymmetric Bento grids (`12`-column CSS Grid on desktop -> `2`-column on tablet -> `1`-column stack on `<640px` mobile, `16px–24px` gap). Enforce >= 44x44px hit targets on all interactive controls.
'@ | Set-Content -Path "$SkillsRoot\ui-ux-design\apple-ui\SKILL.md" -Encoding UTF8

# 3B. UI/UX Design (Mobile & Responsive): apple-mobile-responsive
@'
---
name: apple-mobile-responsive
description: >-
  Apple iOS & iPadOS mobile-responsive layout, Dynamic Island / Home Indicator
  safe-area insets, 100dvh viewport stability, thumb-zone ergonomics, and
  adaptive navigation patterns (distilled from dickwu/apple-design-skill,
  wondelai/skills ios-hig-design, wshobson/agents ios, and Emil Kowalski's vaul).
  Activate whenever building, styling, or auditing mobile-responsive views, web
  apps, modals/sheets, or touch interactions.
---

# Apple Mobile-Responsive & iOS Safe-Area Ergonomics Skill

*Design for a 375px iPhone thumb first, respect Dynamic Island & Home Indicator safe areas, and adapt desktop modals into bottom sheets.*

## 1. iOS Viewport, Safe Areas & Input Discipline (`wshobson/agents/ios` + `ios-hig-design`)
1. **Dynamic Viewport Height (`100dvh`):** Never use `100vh` on mobile containers (clips behind iOS Safari's collapsible address bar). Always use `min-height: 100dvh` (`100svh` for fixed-chrome shells).
2. **Notch, Dynamic Island & Home Indicator Safe Areas:** Ensure `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">` is set, and pad sticky headers, bottom bars, and full-screen drawers using `env(safe-area-inset-top)` and `padding-bottom: max(16px, env(safe-area-inset-bottom))`. Background fills bleed edge-to-edge; interactive controls never sit inside safe-area insets.
3. **Zero iOS Auto-Zoom & Keyboard Ergonomics:** Enforce `font-size >= 16px` (`1rem`) on all `<input>`, `<select>`, and `<textarea>` elements on mobile so iOS Safari never triggers jarring viewport auto-zoom on focus. Pair inputs with semantic `inputmode` (`numeric`, `email`, `tel`, `search`) and `enterkeyhint`.

## 2. Adaptive Apple Navigation & Component Morphing (`dickwu/apple-design-skill` + `vaul`)
1. **Desktop Sidebar -> Mobile Bottom Tab Bar:**
   - **Desktop (`>= 1024px`) / iPad Landscape:** Translucent sidebar or top segmented toolbar.
   - **Mobile (`< 768px`):** Sticky translucent **Bottom Tab Bar** (`3–5` top-level destinations max, icon + `10–11px` label, `backdrop-filter: blur(20px) saturate(180%)`, padded above `env(safe-area-inset-bottom)`). Never hide primary navigation behind a top-left hamburger menu on mobile if `<= 5` destinations exist.
2. **Desktop Dialog -> Mobile Bottom Sheet:** Center modals and multi-option dropdowns on desktop must morph on mobile (`< 640px`) into an **iOS Bottom Sheet** anchored to the bottom edge (`border-radius: 20px 20px 0 0`), featuring a centered `36x5px` pill drag grabber (`rgba(120,120,128,0.36)`) and sticky bottom primary CTA.
3. **Wide Tables -> Inset Grouped Mobile Cards:** Never force horizontal page scroll on `< 640px`. Transform multi-column tables into stacked iOS **Inset Grouped Lists** (`border-radius: 12px`, `16px` horizontal margin, `1px` hairline dividers) or isolate horizontal scrolling inside a self-contained container with `-webkit-overflow-scrolling: touch`.

## 3. Touch Targets, Thumb Zone & Responsive Breakpoint Matrix
1. **44x44px Minimum Hit Area & Thumb Zone:** Every tappable button, icon, chip, or row action must have a `>= 44x44px` touch area with `>= 8px` gap between adjacent targets. Place primary CTAs in the bottom thumb zone (`bottom: env(safe-area-inset-bottom)`).
2. **Hover & Touch Parity:** Gate hover styles behind `@media (hover: hover) and (pointer: fine)` so touch taps never leave "stuck" hover states on iOS; use `touch-action: manipulation` and `-webkit-tap-highlight-color: transparent` with an explicit `:active` press state (`scale(0.98)`).
3. **4-Breakpoint Verification:** Every view must render with **zero horizontal overflow (`overflow-x: hidden` on root not masking layout bugs)** across `375px` (iPhone SE/Mini), `393px–430px` (iPhone 16 / Pro Max), `768px–834px` (iPad Portrait), and `1280px+` (Mac Desktop).
'@ | Set-Content -Path "$SkillsRoot\ui-ux-design\apple-mobile-responsive\SKILL.md" -Encoding UTF8

# 3C. UI/UX Design (Motion): apple-motion-polish
@'
---
name: apple-motion-polish
description: >-
  Apple-grade spring physics, micro-interactions, mobile sheet gestures, and
  easing discipline (distilled from Emil Kowalski's emilkowalski/skills:
  emil-design-eng, apple-design & animate). Activate alongside apple-ui when
  adding transitions, modals, bottom sheets, popovers, hover/press states, or
  polishing UI feel.
---

# Apple Motion & Design Engineering Polish

*Motion should feel physical, interruptible, and fast—never sluggish or decorative.*

## 1. Easing Curves & Duration Laws (`emilkowalski/skills`)
1. **Apple Sheet & Spring Curves:**
   - **Sheets, Drawers & Modals:** Use Apple's iOS sheet curve `cubic-bezier(0.32, 0.72, 0, 1)` (`350ms–450ms`). On mobile bottom sheets, scale the background layer subtly (`scale(0.97)`, `border-radius: 12px`) when a deep modal sheet is presented.
   - **Enter / Exit UI Elements:** Use `cubic-bezier(0.22, 1, 0.36, 1)` (`150ms–220ms`).
   - **Never Use `ease-in` on UI:** `ease-in` starts slow and feels unresponsive to user input.
2. **Sub-220ms Micro-Interactions:** Hover, focus, toggle, and button feedback must complete within `120ms–200ms`.

## 2. Spatial Origin, Touch Physics & Compositor Discipline
1. **Trigger-Anchored `transform-origin`:** Dropdowns, popovers, and context menus must scale from the trigger element's direction (e.g., `transform-origin: top right`) starting at `scale(0.96)` + `opacity: 0`—never scale from `0` or center-screen unless it is a dialog.
2. **Tactile Press & Mobile Momentum:** Interactive buttons, list rows, and cards must respond to `:active` with an immediate physical depression (`transform: scale(0.98)`). Scrollable mobile carousels and sheets must use CSS `scroll-snap-type: x mandatory` and `overscroll-behavior: contain` to prevent rubber-band bleed into the background page.
3. **Compositor-Only Properties:** Animate only `transform` and `opacity` (or `filter` sparingly). Never animate `width`, `height`, `top`, `left`, or `margin` (causes layout thrashing on mobile GPUs).
4. **Reduced Motion Respect:** Always wrap non-essential spatial motion in `@media (prefers-reduced-motion: no-preference)` and fall back to simple opacity crossfades.
'@ | Set-Content -Path "$SkillsRoot\ui-ux-design\apple-motion-polish\SKILL.md" -Encoding UTF8

# 3D. UI/UX Design (Tokens & Audit): ui-ux-audit-tokens
@'
---
name: ui-ux-audit-tokens
description: >-
  2-layer design token architecture, React component composition, and WCAG/HIG
  desktop + mobile interface auditing (distilled from vercel-labs/agent-skills
  web-design-guidelines & composition-patterns and nextlevelbuilder/ui-ux-pro-max-skill).
  Activate when setting up design tokens, refactoring UI components, or auditing
  UI/UX quality.
---

# UI/UX Token Architecture, Composition & HIG Audit

*Two-layer tokens for consistency. Compound components for flexibility. Zero missing UI states across desktop and mobile.*

## 1. Two-Layer Design Token System (`ui-ux-pro-max` Distilled)
Never hardcode scattered hex or pixel values. Define a lean 2-layer CSS custom property system in `:root` and `[data-theme="dark"]` / `@media (prefers-color-scheme: dark)`:
1. **Layer 1 (Primitives):** Base scale (`--gray-50` to `--gray-950`, `--blue-500`, spacing `4px/8px/12px/16px/24px/32px/48px`, radii `--radius-sm: 8px`, `--radius-md: 12px`, `--radius-lg: 20px`, safe-area tokens `--safe-top: env(safe-area-inset-top, 0px)`, `--safe-bottom: env(safe-area-inset-bottom, 0px)`).
2. **Layer 2 (Semantic Tokens):** `--bg-canvas`, `--bg-surface`, `--bg-inset`, `--bg-glass`, `--text-primary`, `--text-secondary`, `--border-hairline`, `--accent-primary`. Components must reference **only Semantic Tokens**.

## 2. Component Architecture (`vercel-labs/agent-skills`)
1. **Kill Boolean Prop Bloat:** Never add 4+ boolean layout props (`isCompact`, `hideFooter`, `withBadge`) to a component. Use explicit `variant` unions or compound components (`<Sheet><Sheet.Header/><Sheet.Body/></Sheet>`).
2. **Complete State Matrix:** Every data-driven view must explicitly design all 4 states: **Loading** (pulsing shimmer skeleton matching layout geometry), **Empty** (helpful prompt + primary CTA), **Error** (inline recovery action), and **Populated** (handling text truncation `text-overflow: ellipsis`, `min-width: 0` in flex/grid children, and `tabular-nums` on numbers).

## 3. UI/UX, Apple HIG & Mobile Audit Checklist (`web-design-guidelines`)
When reviewing a UI, output a terse `File:Line | Issue | Fix` table checking:
- **Contrast & Theme Parity:** Contrast >= 4.5:1 for normal text (>= 3:1 for large text/icons) in both Light (`#F5F5F7`) and Dark (`#000000`/`#1C1C1E`) modes.
- **Accessibility & Semantics:** `:focus-visible` ring using `--accent-primary`, semantic landmarks (`<main>`, `<nav>`, `<dialog>`), and `aria-label` on icon-only buttons.
- **Apple Mobile Readiness:** Zero horizontal scroll bleed at `375px` and `393px` viewports, `>= 44x44px` touch targets, `font-size >= 16px` on mobile inputs, `100dvh` viewport sizing, and `env(safe-area-inset-*)` padding on fixed bars/sheets.
'@ | Set-Content -Path "$SkillsRoot\ui-ux-design\ui-ux-audit-tokens\SKILL.md" -Encoding UTF8

# 4A. Backend & Cloud: backend-api-cloud
@'
---
name: backend-api-cloud
description: >-
  Layered backend architecture (Handler -> Service -> Repository), FastAPI &
  Pydantic v2 contracts, observability, and Google Cloud / Gemini SDK standards
  (distilled from fastapi/fastapi, affaan-m/ECC backend-patterns,
  addyosmani/agent-skills, and google/skills). Activate when building or
  refactoring backend routes, services, APIs, Cloud Run, or Gemini integrations.
---

# Backend Architecture, API Design & Cloud Skill

*Thin handlers, pure services, isolated data access, explicit cross-layer contracts.*

## 1. Layered Separation & Framework Idioms (`fastapi/fastapi` + `affaan-m/ECC`)
1. **Handler / Router Layer (HTTP Only):** Parse request, validate schemas (`Pydantic v2` `ConfigDict(extra="forbid")` or `Zod`), inject dependencies via `Annotated[Service, Depends(...)]`, call the service layer, and return HTTP status + response envelope. **Never write business logic or raw SQL/ORM queries inside route handlers.**
2. **Service Layer (Domain Logic):** Pure business rules, permission checks, and transaction/outbox orchestration. Framework-agnostic and testable at the module seam without spinning up an HTTP server.
3. **Repository / Data Layer:** Encapsulates all SQL/ORM/external API calls. Respect existing session models (e.g., keep synchronous SQLAlchemy `Session` consistent; never mix `AsyncSession` into sync repositories or run blocking I/O inside `async def` routes).
4. **Cross-Layer Contract Fidelity:** Keep backend response schemas, OpenAPI types, and frontend API callers strictly synchronized (`snake_case` vs. `camelCase` aliases, nullable fields, enum values).

## 2. API Contracts, Resilience & Observability (`addyosmani/agent-skills`)
1. **Consistent Envelopes & Status Codes:** Return structured errors (`{ error: { code, message, requestId } }`) with accurate HTTP codes (`400` validation, `401` unauthenticated, `403` forbidden, `404` missing, `409` conflict, `422` domain rule, `429` rate-limited).
2. **Timeouts & Idempotency:** Every outbound `fetch`/`httpx`/RPC call must enforce an explicit timeout (`timeout=10.0` / `AbortSignal.timeout`). State-mutating `POST`/`PATCH` routes must enforce idempotency keys.
3. **Structured Observability & PII Redaction:** Log structured JSON with correlation IDs (`requestId`, `actorId`, `durationMs`); redact tokens, passwords, and PII before logging or persisting audit trails.

## 3. Cloud Run, Edge & Gemini API Standards (`google/skills` & `cloudflare/skills`)
1. **Unified Gemini SDK:** Always use `google-genai` (Python) or `@google/genai` (TS/JS)—never deprecated legacy packages. Use `responseSchema` for deterministic structured JSON outputs.
2. **Stateless Compute (`cloud-run-basics`):** Manage DB/client pools via lifespan context managers (`lifespan`), bind to `$PORT`, use least-privilege IAM, and offload work >10s to background workers/Cloud Run Jobs.
'@ | Set-Content -Path "$SkillsRoot\backend-cloud\backend-api-cloud\SKILL.md" -Encoding UTF8

# 4B. Backend & Cloud: database-postgres
@'
---
name: database-postgres
description: >-
  PostgreSQL, Supabase, BigQuery, SQLAlchemy/Alembic migration safety, and SQL
  schema/query optimization rules (distilled from supabase/agent-skills
  supabase-postgres-best-practices and microsoft/postgres-skills). Activate when
  designing database schemas, writing migrations, tuning SQL/ORM queries, or
  configuring Row-Level Security (RLS).
---

# Database, Migration & PostgreSQL Optimization Skill

*Index every filter, bound every read, keep transactions short, and maintain a single migration head.*

## 1. Schema & Alembic Migration Discipline (`supabase-postgres-best-practices`)
1. **Index Foreign Keys & Filter Columns:** Postgres does **not** auto-index foreign keys. Explicitly index every FK and column used in `WHERE`, `JOIN`, or `ORDER BY` (use composite/partial indexes matching query predicates).
2. **Strict Data Types:** Use `timestamptz` (never `timestamp` without time zone), `bigint` or `uuid` (v7 preferred for B-tree locality) for IDs, `numeric` for money/scores (never `float`), and `jsonb` (never `json`).
3. **Zero-Downtime & Single-Head Migrations:**
   - Expand-and-contract in production (`CREATE INDEX CONCURRENTLY`, add nullable column -> backfill in batches -> add `NOT NULL` constraint).
   - Maintain a **single Alembic migration head** (`alembic heads`); never edit migrations already applied to shared `dev`/`main` databases—write a forward corrective migration instead, and keep seed/backfill scripts separate from schema DDL.

## 2. Query Performance & Concurrency
1. **Eliminate N+1 Queries:** Use `selectinload`/`joinedload` or batch reads (`WHERE id = ANY($1)`) instead of querying inside loops.
2. **Cursor Pagination Over `OFFSET`:** Every list query must enforce a bounded `LIMIT`. Use keyset/cursor pagination (`WHERE (created_at, id) < ($1, $2) ORDER BY created_at DESC, id DESC LIMIT $3`) instead of deep `OFFSET` scans.
3. **Short Atomic Transactions:** Wrap multi-write invariants in a transaction, but **never execute external HTTP, SMTP, or LLM calls inside an open DB transaction** (causes connection pool exhaustion and row lock contention).
4. **Safe Concurrent Queue Locking:** Use `FOR UPDATE SKIP LOCKED` when workers claim pending jobs or rows concurrently.

## 3. Database Security & RLS (`microsoft/postgres-skills`)
1. **Parameterized Queries Only:** Never interpolate strings into SQL.
2. **Row-Level Security (RLS):** In Supabase/multi-tenant Postgres, enable RLS on all public tables, wrap `auth.uid()` in `(SELECT auth.uid())` so Postgres caches it per query instead of re-evaluating per row, and default functions to `SECURITY INVOKER`.
'@ | Set-Content -Path "$SkillsRoot\backend-cloud\database-postgres\SKILL.md" -Encoding UTF8

# 4C. Backend & Cloud: backend-workers-resilience
@'
---
name: backend-workers-resilience
description: >-
  Transactional Outbox, idempotency leases, background worker queues, Redis
  caching, and distributed resilience patterns (distilled from wshobson/agents,
  affaan-m/ECC, and stripe/ai). Activate when building background jobs, async
  workers, email/webhook dispatchers, caching layers, or retry/circuit-breaker
  logic.
---

# Backend Workers, Transactional Outbox, Caching & Resilience Skill

*Commit state and outbox atomically. Make every retry idempotent. Cache with jitter and graceful fallback.*

## 1. Transactional Outbox & Reliable Side Effects (`wshobson/agents`)
1. **Never Fire Unrecoverable Side Effects Mid-Transaction:** Never send emails, webhooks, Lark/Slack notifications, or billing mutations directly inside an open DB transaction before commit.
2. **Atomic Outbox Pattern:** Insert the domain state change and an `outbox_events` / `background_jobs` row (`status = 'PENDING'`, `payload`, `idempotency_key`) in the **same DB transaction**, commit fast, and let a background worker dispatch the external call asynchronously.

## 2. Idempotent Workers, Lease Locking & Retries (`stripe/ai` + `affaan-m/ECC`)
1. **Crash-Safe Lease Acquisition:** Workers must claim batches using `FOR UPDATE SKIP LOCKED` with a bounded lease (`status = 'PROCESSING'`, `locked_until = now() + interval '5 minutes'`) so stalled jobs from crashed workers can be safely reclaimed after lease expiry.
2. **End-to-End Idempotency:** Deduplicate mutations and jobs using a deterministic `idempotency_key` (`UNIQUE` constraint on `(scope, idempotency_key)`). Re-running a job or retrying a webhook must be a safe no-op if already completed.
3. **Bounded Retries & Dead-Letter Queue (DLQ):** Retry transient network/`5xx`/`429` errors using exponential backoff + full jitter (`base * 2^attempt + random_jitter`). Cap `max_attempts` (e.g., `3–5`), record `last_error`, and transition exhausted jobs to `FAILED` / `DEAD_LETTER` rather than looping infinitely.

## 3. Redis Caching & Rate-Limiting Discipline
1. **Cache-Aside with Stampede Protection:** Use explicit versioned keys (`tenant:{id}:resource:v1`) and bounded TTLs with random jitter (`±10%`) to prevent synchronized cache stampedes.
2. **Write Invalidation & Graceful Degradation:** Invalidate or update cache keys *after* the DB transaction commits. Wrap cache reads/writes in fast timeouts so Redis unavailability degrades gracefully to the database without crashing the API.
'@ | Set-Content -Path "$SkillsRoot\backend-cloud\backend-workers-resilience\SKILL.md" -Encoding UTF8

# 4D. Backend & Cloud: backend-security-hardening
@'
---
name: backend-security-hardening
description: >-
  Backend security auditing, OWASP Top 10 hardening, auth/BOLA verification,
  and webhook security (distilled from addyosmani/agent-skills
  security-and-hardening, trailofbits/skills, affaan-m/ECC security-review, and
  stripe/ai). Activate when implementing auth, payments/webhooks, file uploads,
  or running a backend security audit.
---

# Backend Security & Hardening Skill

*Verify ownership on every object. Verify signatures on every webhook. Trust nothing from the client.*

## 1. Auth, Ownership & Access Control (`security-and-hardening`)
1. **Prevent BOLA / IDOR (Broken Object-Level Authorization):** Never fetch or mutate a record by `id` alone (`WHERE id = $1`). Always scope queries to the authenticated principal (`WHERE id = $1 AND org_id = $current_org`).
2. **Server-Side Authority:** Never trust client-supplied prices, roles, permissions, or tenant IDs from request bodies—derive identity and privileges strictly from verified server sessions/JWTs.
3. **Short-Lived & Scoped Credentials:** Use least-privilege environment secrets and short-lived tokens; set `HttpOnly`, `Secure`, and `SameSite=Lax/Strict` on session cookies.

## 2. Webhooks, Outbound Calls & Input Hardening (`stripe/ai` & `trailofbits`)
1. **Cryptographic Webhook Verification:** Always verify raw request body HMAC signatures (`stripe.webhooks.constructEvent` / constant-time `timingSafeEqual`) *before* parsing or acting on webhook payloads. Record processed `event.id` values to guarantee idempotency.
2. **SSRF & Path Traversal Prevention:** Never pass user-controlled URLs to server-side `fetch` without hostname allowlisting and private-IP (`127.0.0.1`, `169.254.169.254`, `10.0.0.0/8`) blocking. Resolve and validate file paths against an allowed base directory.
3. **Rate Limiting & Cost Guards:** Apply per-IP / per-user rate limits and payload size caps on login, password reset, file upload, and LLM/AI generation endpoints.
'@ | Set-Content -Path "$SkillsRoot\backend-cloud\backend-security-hardening\SKILL.md" -Encoding UTF8

# 5A. QA & Debugging: precommit-sonarqube-gate
@'
---
name: precommit-sonarqube-gate
description: >-
  Pre-commit, pre-push, CI quality gate, and SonarQube Clean-As-You-Code
  verification (distilled from SonarSource/sonarqube-cli,
  cloudflare/security-audit-skill, and obra/superpowers
  verification-before-completion). Activate before committing, pushing, opening
  PRs, running SonarQube audits, or claiming task completion.
---

# Pre-Commit, CI & SonarQube Quality Gate Skill

*No commit, push, or completion claim without passing pre-commit hooks, SonarQube Clean-As-You-Code checks, and false-positive verification.*

## 1. Pre-Commit & Pre-Push Gate Matrix (Diff-First Execution)
Run fast targeted checks on modified files first, then run the repository's exact pre-commit/pre-push pipeline before finishing:
- **Python Backend (`uv` / `pytest` / `ruff`):**
  1. **Hygiene & Secrets:** `pre-commit run --all-files` (`trailing-whitespace`, `end-of-file-fixer`, `check-yaml`, `check-added-large-files`, `gitleaks`).
  2. **Ruff Lint & Format (Py3.13, 100 chars):** `uv run ruff check --fix src tests && uv run ruff format --check src tests` (rules `E,F,I,B,UP,SIM`).
  3. **Lock Sync (if deps changed):** `uv -q export --format requirements.txt --extra dev --no-hashes --no-header --frozen -o /tmp/req.txt && diff -u requirements.txt /tmp/req.txt`.
  4. **Unit Tests & >=80% Coverage (`pre-push`):** `uv run --project . pytest tests/ --ignore=tests/integration -q -p no:anyio --cov --cov-report=term-missing --cov-report=xml:coverage.xml --cov-fail-under=80`.
  5. **Trivy Security Scan (`pre-push`):** `trivy fs . --severity HIGH,CRITICAL --exit-code 1` (or repo wrapper script).
- **Next.js / TypeScript Client (`npm` / `vitest` / `eslint`):**
  1. **Hygiene, Prettier & ESLint (`pre-commit`):** `npm run lint` + `npm run format -- --check` + `gitleaks` (respecting `.gitleaks.toml`).
  2. **TypeScript & Next.js Build:** `npx tsc --noEmit` (restore any build-mutated `next-env.d.ts`) + `NEXT_TELEMETRY_DISABLED=1 npm run build`.
  3. **Vitest + Coverage (`lcov.info`):** Run targeted test file first, then `NODE_OPTIONS=--no-experimental-webstorage npm run test -- --coverage` (`pool: "forks"`, `maxWorkers: 1`).
  4. **Trivy Security Scan (`pre-push`):** `trivy fs . --severity HIGH,CRITICAL --exit-code 1 --scanners vuln,misconfig,secret`.

## 2. SonarQube Clean-As-You-Code & Security Verification (`SonarSource` + `cloudflare/security-audit-skill`)
Enforce while authoring code so SonarQube PR Quality Gates pass on first scan:
- **Quality Gate Thresholds:** `0` new Bugs, `0` new Vulnerabilities, `0` new Code Smells, `100%` Security Hotspots reviewed, >=80% coverage on new code (`coverage.xml` / `coverage/lcov.info`), `< 3%` duplication, Cognitive Complexity <= 15 per function (flatten via guard clauses).
- **TypeScript / React Sonar Idioms:** Mark all React component props `Readonly<Props>`; use `globalThis` instead of bare `window`; use `Object.hasOwn()`, `String.replaceAll()`, `Number.parseInt(val, 10)`, `RegExp.exec()`; name unused/re-thrown catch bindings `error_`; avoid redundant ARIA roles on native semantic elements (`<section>`, `<nav>`).
- **Security Hotspots & Candidate Verification (`cloudflare/security-audit-skill`):** Never use unbounded backtracking regexes on user/API input (`S5852` ReDoS)—use linear O(n) string checks or cap input length (`maxLength <= 255`); never hardcode secrets (`S2068`). Verify every security/bug finding against actual reachability and data flow (reject speculative false positives).
- **Sonar CLI / MCP Verification:** When SonarQube CLI (`sonar`) or MCP is configured, query active issues/hotspots (`api/qualitygates/project_status`, `api/measures/component`) before closing an audit.

## 3. Iron Law of Verification (`verification-before-completion`)
Never say "should pass" or rely on earlier runs. Execute the verification commands in the current turn, preserve unrelated worktree edits, and report exact commands run, pass/fail counts, and any unverified boundaries.
'@ | Set-Content -Path "$SkillsRoot\qa-debugging\precommit-sonarqube-gate\SKILL.md" -Encoding UTF8

# 5B. QA & Debugging: tdd-testing-anti-patterns
@'
---
name: tdd-testing-anti-patterns
description: >-
  Strict Red-Green-Refactor TDD at public module seams, anti-mocking-theater
  rules, condition-based waiting for flaky tests, and diff-coverage auditing
  (distilled from obra/superpowers test-driven-development, testing-anti-patterns,
  & condition-based-waiting, plus mattpocock/skills tdd). Activate when writing
  tests, implementing features test-first, fixing flaky tests, or auditing test
  quality.
---

# Seam-First TDD, Anti-Patterns & Flaky-Test Elimination Skill

*Test real behavior at public seams. Never test that a mock called a mock. Poll conditions—never sleep.*

## 1. Seam-First Red-Green-Refactor (`obra/superpowers/test-driven-development` + `mattpocock/skills/tdd`)
1. **Red First (Prove the Test Can Fail):** Write or update the test at the **public module seam** (exported service function, HTTP router contract, or rendered component via `@testing-library/react`) and run it to confirm it fails for the expected reason *before* writing implementation code.
2. **Green (Minimal Implementation):** Write the smallest code required to pass the failing test without adding speculative branches.
3. **Refactor Under Green:** Clean up duplication and complexity only while tests stay green.

## 2. The 4 Forbidden Testing Anti-Patterns (`obra/superpowers/testing-anti-patterns`)
1. **Never Test Mock Behavior ("Mocking Theater"):** Never mock the system under test or assert solely that an internal mock was called (`expect(mockRepo.save).toHaveBeenCalled()`). Mock **only** external I/O boundaries (third-party HTTP APIs, SMTP, payment gateways, clock/UUIDs) and assert on real returned outputs, state transitions, or DB rows.
2. **Never Add Test-Only Methods to Production Code:** Do not pollute production classes or APIs with `_resetForTesting()` or test-only hooks; use dependency injection or fixture teardown instead.
3. **Never Use Incomplete / Schema-Drifted Mocks:** When mocking an external response or API payload, validate it against the real Pydantic/Zod schema or OpenAPI contract so tests never pass on fake field names.
4. **Never Write Tautological / Snapshot-Only Tests:** Every test must assert a specific behavioral invariant, error code, or edge boundary (`null`, empty, unauthorized `403`, duplicate `409`).

## 3. Flaky-Test Elimination & Diff Coverage Audit (`condition-based-waiting`)
1. **Condition-Based Waiting Over `sleep`:** Never use `setTimeout`, `time.sleep()`, or `page.waitForTimeout()` in tests. Poll for explicit state predicates (`waitFor(() => expect(...))`, `expect.poll()`, or deterministic fake timers `vi.useFakeTimers()`).
2. **Diff Branch Audit:** Before finishing, inspect `git diff` and verify every new branch (`Happy Path`, `Validation/Auth Error`, and `Boundary/Idempotency Edge`) has a corresponding test assertion.
'@ | Set-Content -Path "$SkillsRoot\qa-debugging\tdd-testing-anti-patterns\SKILL.md" -Encoding UTF8

# 5C. QA & Debugging: systematic-debugging
@'
---
name: systematic-debugging
description: >-
  Disciplined 4-phase root-cause debugging, cross-layer contract tracing,
  defense-in-depth validation, and seam-first TDD (distilled from
  obra/superpowers systematic-debugging & defense-in-depth and
  mattpocock/skills). Activate whenever diagnosing a bug, fixing a failing
  test/build, or investigating cross-layer regressions.
---

# Systematic Debugging, Defense-in-Depth & Root Cause Skill

*No fix without root-cause proof. Trace across the full contract and validate at every layer.*

## 1. The 4-Phase Root-Cause Loop (`obra/superpowers` + `mattpocock/skills`)
Never guess or apply "shotgun" patches. Execute in strict order:
1. **Reproduce & Read Bottom-Up:** Run the single failing test or reproduction command first (`pytest path/to/test.py -k name -q` or `npx vitest run path/to/file.test.tsx`). Read stack traces bottom-up from the innermost frame.
2. **Trace Cross-Layer Contracts:** Never infer behavior from filenames alone. Trace data flow end-to-end: **Client UI state & API caller -> Backend Router/Schema -> Service (transactions/idempotency) -> Repository/Model/Alembic migration -> Tests**. Check `git diff` for recent regressions.
3. **Falsifiable Hypothesis & Seam Test:** State a 1-sentence root-cause hypothesis. Write a focused regression test at the public module seam that fails *before* the fix and passes *after*.
4. **The Rule of 3 (Hard Stop):**
   - Track failed fix attempts on the same issue.
   - If **< 3 fixes** fail, revert the failed guess, re-read the evidence, and test a new hypothesis.
   - If **3 fixes fail**, **STOP coding immediately.** Report what was tried, explain why the assumption or architecture is mismatched, and align with the user before trying a 4th fix.

## 2. Defense-in-Depth Fix Verification (`obra/superpowers/defense-in-depth`)
When a bug is caused by invalid data, missing state, or unauthorized access crossing layers, enforce **Defense-in-Depth** (do not patch only the crash site):
1. **Entry Boundary:** Validate/reject malformed input at the UI form or API schema (`Pydantic`/`Zod`).
2. **Domain Service Guard:** Enforce business/ownership invariants inside the service layer.
3. **Storage Invariant:** Enforce DB constraints (`NOT NULL`, `UNIQUE`, `CHECK`, FK) so bad state can never be persisted.

## 3. Safe Database & Runtime Debugging Guardrails
- **Disposable Test DB Only:** Confirm DB-backed tests target an isolated disposable test database—never production or shared dev data.
- **Runtime Fidelity:** In Python backends, keep synchronous SQLAlchemy `Session` fixtures consistent (`-p no:anyio`; never mix `AsyncSession` into sync repositories). In Next.js/React clients, preserve unrelated worktree edits and run single test files first to avoid jsdom heap spikes.
'@ | Set-Content -Path "$SkillsRoot\qa-debugging\systematic-debugging\SKILL.md" -Encoding UTF8

# 5D. QA & Debugging: webapp-qa-testing
@'
---
name: webapp-qa-testing
description: >-
  Playwright E2E web-first testing, Vitest/Pytest + property-based testing
  (Hypothesis/fast-check), and CI log triage (distilled from anthropics/skills
  webapp-testing, testdino-hq/playwright-skill, petrkindlmann/qa-skills, and
  openai/skills). Activate when writing unit/integration/E2E tests, testing UIs,
  or fixing CI failures.
---

# WebApp QA, Playwright E2E & Property Testing Skill

*Inspect before acting. Use web-first assertions and test behavior at public seams.*

## 1. Browser & Playwright E2E Discipline (`webapp-testing` + `playwright-skill`)
1. **Reconnaissance-Then-Action:** Wait for `networkidle`/DOM readiness, inspect rendered accessibility tree/locators, and check console/page errors before clicking or asserting.
2. **Resilient Semantic Locators:** Strictly prefer `getByRole()`, `getByLabel()`, `getByPlaceholder()`, and `getByTestId()` over brittle CSS classes, DOM hierarchy chains, or XPath indices.
3. **Web-First Auto-Waiting (Zero Hard Sleeps):** **Never use `page.waitForTimeout()`**. Use web-first assertions (`await expect(locator).toBeVisible()`, `toHaveURL()`, `waitForResponse()`).
4. **Network Isolation:** Mock third-party or nondeterministic external endpoints via `page.route()` while keeping core app state transitions and error recovery testable.

## 2. Unit, Integration & Property-Based Testing (`vitest` / `pytest`)
1. **Seam-First Behavioral Tests:** Test public module contracts (API routers/services or rendered React components via `@testing-library/react`) rather than mocking private internals.
2. **Property-Based Edge Discovery:** For parsers, validators, regexes, scheduling math, and idempotency rules, pair example tests with property-based generators (`hypothesis` in Python; `fast-check` in TypeScript) to prove invariants across adversarial inputs.
3. **Memory-Safe Execution:**
   - **Client (`vitest`):** Run targeted test files during iteration (`NODE_OPTIONS=--no-experimental-webstorage npx vitest run <file>`), then run `--coverage` (`lcov.info`) with `maxWorkers: 1`.
   - **Backend (`pytest`):** Run synchronous fixtures (`-q -p no:anyio --basetemp=.pytest_tmp`) and verify >=80% coverage (`--cov --cov-fail-under=80`).

## 3. Token-Efficient CI Failure Triage (`gh-fix-ci`)
Extract only the failing job and error tail (`gh run view <id> --log-failed | tail -n 80`)—never dump thousands of passing CI log lines into context. Reproduce the exact failing CI command locally before editing code.
'@ | Set-Content -Path "$SkillsRoot\qa-debugging\webapp-qa-testing\SKILL.md" -Encoding UTF8

# 6A. Code Quality: ponytail
@'
---
name: ponytail
description: >-
  Enforces the Ponytail 7-Rung YAGNI Decision Ladder, Andrej Karpathy's 4 Laws
  of Agentic Coding, and anti-over-engineering audits (distilled from
  DietrichGebert/ponytail and forrestchang/andrej-karpathy-skills). Activate
  when writing minimalist code, auditing for bloat, or preventing over-engineering.
---

# Ponytail & Karpathy Minimalist Coding Skill

*The best code is the code you never wrote. A 50-line direct solution beats a 500-line abstraction.*

## 1. Karpathy's 4 Laws of Agentic Coding (`andrej-karpathy-skills`)
1. **Think Before Coding (Zero Silent Assumptions):** State assumptions explicitly. If requirements conflict or are ambiguous, surface the tradeoff before writing code.
2. **Simplicity First:** Write the minimum code that solves the stated problem. No speculative abstractions, no "just in case" config flags, and no premature hierarchy.
3. **Surgical Changes Only:** Touch only the lines required by the request. Never perform drive-by reformatting, comment deletion, or refactoring of adjacent unrelated code. Clean up only the orphans (unused imports/variables) created by your own edit.
4. **Goal-Driven Execution:** Convert every request into a concrete, verifiable check (`test`, `typecheck`, `lint`, or invariant) before coding.

## 2. The Ponytail 7-Rung Decision Ladder (`DietrichGebert/ponytail`)
Before writing or approving any new code, evaluate in strict sequence:
1. **Existence (YAGNI):** Does this feature/abstraction need to exist right now?
2. **Codebase Reuse:** Does an existing function, component, or type in the repo already do this?
3. **Standard Library:** Does the language's built-in standard library cover it?
4. **Native Platform:** Does a browser, OS, or runtime primitive solve it (`<dialog>`, `Intl`, `URLSearchParams`, native `fetch`, CSS grid)?
5. **Existing Dependencies:** Can an already-installed package handle it without adding a new dependency?
6. **One-Line Clarity:** Can it be written directly inline without a single-use wrapper function or factory class?
7. **Minimum Viable Code:** Write the smallest, clearest implementation possible.

## 3. Hard Safety Boundaries (Never Cut)
Never remove input validation at trust boundaries, error handling, auth/permission checks, accessibility (`ARIA`/semantic HTML), or strict type safety.

## 4. Workflow: Ponytail Bloat Audit (`ponytail-review` / `ponytail-audit`)
1. Inspect changed or target files (`git diff --stat` + targeted `read_file`).
2. Flag single-use wrappers, reinvented stdlib helpers, single-caller config parameters, and heavy dependencies added for `<50` lines of logic.
3. Output a compact **Removable Bloat** table (`File:Line | Smell | Minimal Replacement | Lines Saved`) + 1-line footer: `Skipped | Unchecked | Watch Risk`.
'@ | Set-Content -Path "$SkillsRoot\code-quality\ponytail\SKILL.md" -Encoding UTF8

# 6B. Code Quality: code-review-standards
@'
---
name: code-review-standards
description: >-
  Multi-axis PR/diff code review, severity triage, and anti-sycophancy review
  handling (distilled from addyosmani/agent-skills code-review-and-quality,
  obra/superpowers receiving-code-review, and getsentry/skills code-review).
  Activate when reviewing code, auditing PR diffs, or responding to review feedback.
---

# Code Review & Engineering Standards Skill

*Review behavior, security, and complexity before style. Verify review feedback before agreeing.*

## 1. Multi-Axis Diff Review Protocol (`code-review-and-quality` + `getsentry/skills`)
Inspect `git diff --stat` and changed hunks first, then trace affected callers/types. Evaluate in strict priority order:
1. **Correctness & Edge Cases:** Null/empty inputs, off-by-one boundaries, race conditions, partial failures, broken cross-layer contracts, and missing test coverage.
2. **Security & Trust Boundaries:** Unvalidated input, BOLA/missing ownership checks, hardcoded secrets, injection/XSS, and unbounded regexes (`S5852` ReDoS).
3. **Algorithmic & Runtime Efficiency:** O(n^2) nested loops (`Array.find`/`includes` inside `.map`/`.filter`), N+1 queries, unpaginated reads, and memory/listener leaks.
4. **Architecture & Module Depth:** Shallow pass-through wrappers, leaky abstractions, business logic inside HTTP handlers/UI views, or drive-by unrelated edits.
5. **Readability & Maintainability:** Misleading names (`get*` mutating state), deep nesting (Cognitive Complexity > 15), and magic numbers/strings.

## 2. Token-Efficient Review Output Format
Group findings by severity—skip empty categories and praise fluff:
- **`[CRITICAL]` (Blocks Merge):** Bugs, data loss, security vulnerabilities, or broken contracts.
- **`[REQUIRED]` (Must Fix):** Missing tests, O(n^2) bottlenecks, unhandled errors, or YAGNI bloat.
- **`[OPTIONAL]` / `[NIT]`:** Minor readability or naming improvements.
Format each finding as: `- **[SEVERITY]** path/to/file:L10-L20 — Issue + concrete 1–3 line fix.`

## 3. Receiving Code Review (`obra/superpowers/receiving-code-review`)
When acting on human or automated review comments:
1. **Verify Before Agreeing (Zero Sycophancy):** Never reply *"You're absolutely right!"* blindly. Check the actual codebase and tests first.
2. **Push Back With Evidence When Wrong:** If a reviewer's suggestion breaks an invariant, degrades performance, or violates YAGNI, explain why with file:line evidence.
3. **Batch & Verify Fixes:** Apply valid fixes surgically and re-run targeted tests before closing the review loop.
'@ | Set-Content -Path "$SkillsRoot\code-quality\code-review-standards\SKILL.md" -Encoding UTF8

# 6C. Code Quality: code-simplify
@'
---
name: code-simplify
description: >-
  Behavior-preserving code simplification, algorithmic efficiency (O(n) over
  O(n^2)), coding standards, and Chesterton's Fence refactoring (distilled from
  addyosmani/agent-skills code-simplification and affaan-m/ECC coding-standards).
  Activate when simplifying, refactoring, or optimizing code efficiency.
---

# Code Simplify, Coding Standards & Algorithmic Efficiency Skill

*Ask: "Would a new engineer understand this in 10 seconds, and does it scale linearly?"*

## 1. Algorithmic & Data-Structure Efficiency (`coding-standards`)
1. **Kill Accidental O(n^2) Loops:** Never call `Array.find()`, `Array.includes()`, or `indexOf()` inside another loop. Pre-index into a `Map` or `Set` (`ReadonlySet`) for O(1) lookups and O(n) total pass.
2. **Single-Pass & Bounded Work:** Combine chained `.filter().map()` on large collections when hot; bound string/regex validators to linear O(n) time; avoid unnecessary deep clones inside loops.
3. **Immutability by Default:** Prefer `const`, `Readonly<T>`, `ReadonlyArray<T>`, and pure transformations over mutating shared arguments or global state.

## 2. Structural Simplification Protocol (`code-simplification`)
1. **Chesterton's Fence First:** Before deleting or rewriting unusual logic, check callers and `git log -S` to confirm it is not guarding a real edge case, browser quirk, or security invariant.
2. **Flatten & Clarify (Cognitive Complexity <= 15):**
   - Replace nested `if/else` pyramids with early returns / guard clauses.
   - Collapse single-use helper functions and pass-through wrappers inline.
   - Replace long positional parameter lists (> 4 args) with a single typed options object.
   - Rename vague identifiers (`data`, `res`, `handle`, `temp`) to domain nouns; ensure `get*`/`is*` functions never cause side effects.
   - Delete comments that restate *what* the code does; keep comments only for *why* a non-obvious constraint exists.
3. **Strict Behavior Preservation:** Never mix feature changes with refactoring. Run targeted tests before and after each simplification.

## 3. Anti-Rationalization Guardrails
- *"It works, so leave messy logic alone"* -> Messy code hides bugs and wastes future LLM context tokens.
- *"Clever one-liner is shorter"* -> Explicit, linear steps beat dense nested ternaries or unreadable regexes.
'@ | Set-Content -Path "$SkillsRoot\code-quality\code-simplify\SKILL.md" -Encoding UTF8

# 6D. Code Quality & Git: git-sync-conflicts (Callable via /git)
@'
---
name: git
description: >-
  Safe git pull/fetch synchronization, history-aware merge/rebase conflict
  resolution, and pre-push verification (distilled from addyosmani/agent-skills
  git-workflow-and-versioning, obra/superpowers finishing-a-development-branch,
  and aihero resolving-merge-conflicts). Invoke via /git or when pulling,
  pushing, committing, or resolving merge conflicts.
---

# Git Sync, Push/Pull & Merge Conflict Resolution Skill (`/git`)

*Inspect dirty state before pulling, read both histories before resolving conflicts, and pass pre-push gates before pushing.*

## 1. Safe Pull & Branch Sync (`git-workflow-and-versioning`)
1. **Inspect Worktree First:** Run `git status --short` and `git branch --show-current` before any pull or checkout. Never clobber or discard uncommitted user edits—stash (`git stash push -u -m "wip"`) or keep unrelated files untouched.
2. **Fetch & Clean Pull:** Run `git fetch --prune origin`. Prefer `git pull --ff-only` (or `git pull --rebase` on local feature branches) so history stays linear without noisy merge commits.

## 2. History-First Merge Conflict Resolution (`resolving-merge-conflicts`)
When a pull, merge, or rebase hits conflicts, never guess or blindly pick `--ours` / `--theirs`:
1. **List Conflicted Files:** Run `git diff --name-only --diff-filter=U` to scope exact conflicted files.
2. **Read Both Intents (`git log --merge`):** For each conflicted file, run `git log --merge --oneline -p -- <file>` (using `merge.conflictStyle=zdiff3` mentally) to see *why* `HEAD` and the incoming branch each modified the block.
3. **Synthesize & Verify:**
   - If both sides added/fixed complementary logic (e.g., new imports, fields, routes, or tests), **preserve and integrate both**.
   - If the two sides directly contradict on business logic or schema behavior, **ask the user before choosing a winner**.
4. **Zero Marker & Test Gate:** Run `git diff --check` (proving zero leftover `<<<<<<<`, `=======`, `>>>>>>>` markers and no whitespace errors), run targeted tests/typecheck on the resolved files, then stage (`git add <files>`) and finish (`git merge --continue` or `git rebase --continue`).

## 3. Atomic Commit & Pre-Push Gate (`finishing-a-development-branch`)
1. **Stage Surgically:** Stage only task-related files (`git add <specific-files>`)—never `git add .` blindly when `.env`, build artifacts, or unrelated worktree edits exist.
2. **Conventional Commit:** Write a concise message (`feat:`, `fix:`, `refactor:`, `test:`, `chore:`) explaining *why* the change was made.
3. **Pre-Push Verification & Safe Push:**
   - Ensure pre-commit / pre-push quality checks (`/precommit-sonarqube-gate`) pass before pushing.
   - Push with `git push -u origin <branch>`. **Never run `git push --force`** on `main`/`dev`; use `--force-with-lease` only on private feature branches when explicitly requested.
'@ | Set-Content -Path "$SkillsRoot\code-quality\git-sync-conflicts\SKILL.md" -Encoding UTF8

# 7. Master Task Workflow Orchestrators (1-Word Slash Commands: /architect, /design, /backend, /qa, /quality)
@'
---
name: architect
description: >-
  Master Architecture & Planning workflow orchestrating codebase structure
  auditing (codebase-audit-architecture), AI architectural mental model &
  subagent workflow orchestration (workflow-architecture-context), requirement
  grilling & seam-first specs (grill-and-spec), and proportional 3-tier task
  breakdown (task-breakdown-plan). Invoke via /architect or when starting
  architecture reviews, workflow design, or implementation planning.
---

# Workflow: Architecture, Context & Planning (`/architect`)

*Map the structure first, anchor the architectural invariants second, lock the seam spec third, slice proportional tasks & subagent checkpoints fourth.*

## Workflow Execution Steps
1. **Audit Current Structure (`codebase-audit-architecture`):** Inspect top 2–3 directory levels, manifests, and `git log --stat -n 10 --oneline` (98% token savings; delegate to read-only `research` subagent if scanning 10+ unfamiliar files); apply Ousterhout's Deletion Test to flag shallow modules; output a `<20-line` Mermaid C4 diagram + Top 3–5 Structural Bottlenecks table. See [`./codebase-audit-architecture/SKILL.md`](./codebase-audit-architecture/SKILL.md).
2. **Anchor AI Architectural Mental Model (`workflow-architecture-context`):** Establish (1) **Bird's-Eye Data Flow**, (2) **Codemap & Negative Boundaries** (what must never cross layers), and (3) **Plan-to-Execution Traceability Ledger** (`[Spec Seam] -> [Target Files] -> [Verification Gate]`) so the AI never drifts from its plan. See [`./workflow-architecture-context/SKILL.md`](./workflow-architecture-context/SKILL.md).
3. **Grill Requirements & Lock Spec (`grill-and-spec`):** Ask 1–3 prerequisite questions max per round (never asking what repo manifests already answer) until confidence >=95%; output a `<120-line` seam-first TDD spec + 3-line ADR. See [`./grill-and-spec/SKILL.md`](./grill-and-spec/SKILL.md).
4. **Proportional Task Breakdown & Subagent Checkpoints (`task-breakdown-plan`):** Classify into Tier 1 (`<3` files: 3 inline bullets, zero subagents), Tier 2 (`3–7` files: inline File Map + 3–6 vertical slices + Unbiased QA Subagent Gate), or Tier 3 (`8+` files: plan artifact + user sign-off + Unbiased QA Subagent Gate). See [`./task-breakdown-plan/SKILL.md`](./task-breakdown-plan/SKILL.md).
'@ | Set-Content -Path "$SkillsRoot\architecture-planning\SKILL.md" -Encoding UTF8

@'
---
name: design
description: >-
  Master UI/UX Design workflow orchestrating 2-layer CSS token architecture &
  WCAG/HIG auditing (ui-ux-audit-tokens), Apple Cupertino HIG & Liquid Glass
  surfaces (apple-ui), iOS mobile-responsive safe-area & bottom-sheet ergonomics
  (apple-mobile-responsive), and spring physics micro-interactions
  (apple-motion-polish). Invoke via /design or when designing, building,
  styling, or auditing desktop and mobile-responsive frontend interfaces.
---

# Workflow: Apple UI/UX, Mobile-Responsive & Motion Polish (`/design`)

*Two-layer tokens first, Cupertino HIG & restrained Liquid Glass second, iOS mobile-responsive safe areas & bottom sheets third, physical spring motion fourth.*

## Workflow Execution Steps
1. **Token Architecture & 4 States (`ui-ux-audit-tokens`):** Bind components strictly to Semantic CSS Variables (`--bg-canvas`, `--bg-surface`, `--bg-inset`, `--bg-glass`, `--text-primary`, `--border-hairline`, `--accent-primary`, `--safe-top`, `--safe-bottom`) across Light (`#F5F5F7`/`#FFFFFF`) and Dark (`#000000`/`#1C1C1E`) modes; design `Loading`, `Empty`, `Error`, and `Populated` (`min-width: 0`, `tabular-nums`) states. See [`./ui-ux-audit-tokens/SKILL.md`](./ui-ux-audit-tokens/SKILL.md).
2. **Apple HIG Geometry & Liquid Glass (`apple-ui` — Primary Design System):** Group content with whitespace, `1px` hairlines, or iOS inset grouped lists instead of heavy bordered cards; apply `backdrop-filter: blur(20px) saturate(180%)` **only** on floating chrome overlapping scrolling content; enforce concentric corner radii (`R_outer = R_inner + padding`) and fluid `clamp()` typography. See [`./apple-ui/SKILL.md`](./apple-ui/SKILL.md).
3. **Apple Mobile-Responsive & iOS Safe-Area Ergonomics (`apple-mobile-responsive`):** Enforce `min-height: 100dvh` (never `100vh`), pad sticky headers/tab bars/sheets with `env(safe-area-inset-top)` and `env(safe-area-inset-bottom)`, morph desktop sidebars into translucent bottom tab bars and desktop dialogs into iOS bottom sheets (`36x5px` grabber pill) on `< 640px`, convert wide tables into inset grouped cards, require `>= 44x44px` touch targets, `font-size >= 16px` on mobile inputs, and zero horizontal overflow at `375px` / `393px` / `768px` / `1280px`. See [`./apple-mobile-responsive/SKILL.md`](./apple-mobile-responsive/SKILL.md).
4. **Spring Physics & Micro-Interactions (`apple-motion-polish`):** Use `cubic-bezier(0.32, 0.72, 0, 1)` (`350–450ms`) for sheets/modals and `cubic-bezier(0.22, 1, 0.36, 1)` (`120–200ms`) for micro-interactions; gate `:hover` behind `@media (hover: hover)`, apply `:active` `scale(0.98)`, animate only `transform`/`opacity`, and respect `prefers-reduced-motion`. See [`./apple-motion-polish/SKILL.md`](./apple-motion-polish/SKILL.md).
'@ | Set-Content -Path "$SkillsRoot\ui-ux-design\SKILL.md" -Encoding UTF8

@'
---
name: backend
description: >-
  Master Backend & Cloud workflow orchestrating layered API architecture
  (backend-api-cloud), PostgreSQL/Alembic schema & query optimization
  (database-postgres), Transactional Outbox, idempotency & Redis caching
  (backend-workers-resilience), and OWASP/BOLA/webhook security hardening
  (backend-security-hardening). Invoke via /backend or when building,
  refactoring, or auditing backend APIs, databases, workers, and cloud services.
---

# Workflow: Backend Architecture, Database, Workers & Security (`/backend`)

*Thin handlers, pure services, indexed/bounded queries, atomic outbox workers, and zero-trust object ownership.*

## Workflow Execution Steps
1. **Layered API & Cloud Architecture (`backend-api-cloud`):** Enforce `Handler/Router` (HTTP & Pydantic v2 / Zod validation only) -> `Service` (pure domain logic & transaction boundaries) -> `Repository` (isolated SQL/ORM calls; never mix `AsyncSession` into sync SQLAlchemy repos); keep cross-layer contracts synced, use structured error envelopes, outbound timeouts, and unified `google-genai` / `@google/genai` SDKs. See [`./backend-api-cloud/SKILL.md`](./backend-api-cloud/SKILL.md).
2. **Database, Migrations & PostgreSQL Optimization (`database-postgres`):** Explicitly index all foreign keys and filter columns; use `timestamptz`, `uuid`/`bigint`, `numeric`, and `jsonb`; maintain a single Alembic migration head (forward corrective migrations on shared DBs); eliminate N+1 queries, use cursor pagination, and **never run external HTTP/SMTP calls inside an open DB transaction**. See [`./database-postgres/SKILL.md`](./database-postgres/SKILL.md).
3. **Transactional Outbox, Workers & Caching (`backend-workers-resilience`):** Persist domain mutations + outbox/job rows atomically in the same DB transaction; claim worker jobs with `FOR UPDATE SKIP LOCKED` + lease expiration (`locked_until`); enforce deterministic `idempotency_key` deduplication, exponential backoff with jitter + DLQ, and cache-aside with TTL jitter and graceful Redis fallback. See [`./backend-workers-resilience/SKILL.md`](./backend-workers-resilience/SKILL.md).
4. **Security & Trust-Boundary Hardening (`backend-security-hardening`):** Prevent BOLA/IDOR by scoping every query to the authenticated principal (`WHERE id = $1 AND org_id = $current_org`); verify raw webhook HMAC signatures (`timingSafeEqual`) + idempotency keys; block private IPs on outbound fetches (SSRF guard). See [`./backend-security-hardening/SKILL.md`](./backend-security-hardening/SKILL.md).
'@ | Set-Content -Path "$SkillsRoot\backend-cloud\SKILL.md" -Encoding UTF8

@'
---
name: qa
description: >-
  Master QA, Debugging, TDD, Unbiased Subagent Verification & SonarQube workflow
  orchestrating 4-phase cross-layer root-cause debugging (systematic-debugging),
  seam-first TDD & anti-mocking-theater rules (tdd-testing-anti-patterns),
  Vitest/Pytest/Property & Playwright E2E testing (webapp-qa-testing), and
  pre-commit/pre-push + SonarQube Quality Gate verification
  (precommit-sonarqube-gate). Invoke via /qa or when fixing bugs, writing tests,
  or running unbiased QA/pre-commit/Sonar checks.
---

# Workflow: QA, Debugging, Seam TDD, Unbiased Subagent Gate & SonarQube (`/qa`)

*Trace root causes across layers, test real behavior at public seams (zero mocking theater), verify with an unbiased fresh-context subagent, and pass every pre-commit & SonarQube gate.*

## Workflow Execution Steps
1. **4-Phase Cross-Layer Debugging & Defense-in-Depth (`systematic-debugging`):** Reproduce single failing test first; trace across `Client -> Router/Schema -> Service -> Repository/Model/Migration -> Tests`; enforce **Defense-in-Depth** (entry schema + service guard + DB constraint), **Rule of 3 failed fixes hard stop**, and disposable DB safety (`-p no:anyio`). See [`./systematic-debugging/SKILL.md`](./systematic-debugging/SKILL.md).
2. **Seam-First TDD, Anti-Patterns & Flaky-Test Elimination (`tdd-testing-anti-patterns`):** Follow strict Red-Green-Refactor at public module seams; **never test mock behavior ("mocking theater")**, never add test-only methods to production code, and never use schema-drifted mocks; use condition-based polling instead of `sleep` and verify 100% branch coverage on `git diff`. See [`./tdd-testing-anti-patterns/SKILL.md`](./tdd-testing-anti-patterns/SKILL.md).
3. **Unit, Property & Playwright E2E Testing (`webapp-qa-testing`):** Pair `pytest`/`vitest` seam tests with property generators (`hypothesis`/`fast-check`); run single Vitest files with `NODE_OPTIONS=--no-experimental-webstorage`; use Playwright semantic locators (`getByRole`) and **zero `waitForTimeout()`**. See [`./webapp-qa-testing/SKILL.md`](./webapp-qa-testing/SKILL.md).
4. **Pre-Commit, Pre-Push & SonarQube Gate (`precommit-sonarqube-gate`):** Run exact Python Backend (`ruff`, `uv export` diff, `pytest --cov --cov-fail-under=80`, `gitleaks`, `trivy`) and Next.js/TS Client (`npm run lint`, `prettier --check`, `tsc --noEmit`, `vitest --coverage`, `npm run build`, `gitleaks`, `trivy`) gates + SonarQube Clean-As-You-Code idioms (`Readonly<Props>`, `globalThis`, Cognitive Complexity <= 15, linear O(n) validators). See [`./precommit-sonarqube-gate/SKILL.md`](./precommit-sonarqube-gate/SKILL.md).
5. **Unbiased Fresh-Context Subagent Verification (`subagent-driven-development` + `cloudflare/security-audit-skill`):** For Tier 2/Tier 3 changes, spawn a fresh `research` or `self` subagent via `invoke_subagent` (or `browser` subagent for live UI flows) passing **ONLY** the original spec + `git diff` (no author rationalizations) to independently verify **Stage 1: Spec & Contract Compliance** and **Stage 2: QA, Anti-Mocking & SonarQube Gate**.
'@ | Set-Content -Path "$SkillsRoot\qa-debugging\SKILL.md" -Encoding UTF8

@'
---
name: quality
description: >-
  Master Code Quality, Review & Git Sync workflow orchestrating Karpathy's 4
  Laws + Ponytail 7-Rung YAGNI minimalism (ponytail), O(n) algorithmic
  efficiency & Chesterton's Fence refactoring (code-simplify), 5-axis PR/diff
  code review (code-review-standards), and safe Git pull/conflict/push (git).
  Invoke via /quality or when reviewing diffs, refactoring, or syncing Git.
---

# Workflow: Code Quality, Efficiency, Diff Review & Git Sync (`/quality`)

*Enforce YAGNI before writing, optimize to linear O(n) while refactoring, verify across 5 axes during review, and sync Git safely.*

## Workflow Execution Steps
1. **Karpathy 4 Laws & Ponytail 7-Rung YAGNI (`ponytail`):** Think before coding (zero silent assumptions), simplicity first (`50` lines over `500`), surgical changes only, and evaluate the 7-Rung YAGNI Ladder before adding code or dependencies. See [`./ponytail/SKILL.md`](./ponytail/SKILL.md).
2. **Algorithmic Efficiency & Simplification (`code-simplify`):** Replace accidental O(n^2) loops (`Array.find`/`includes` inside loops) with O(1) `Map`/`ReadonlySet` lookups; default to `Readonly<T>`; check Chesterton's Fence (`git log -S`); flatten nesting to Cognitive Complexity <= 15. See [`./code-simplify/SKILL.md`](./code-simplify/SKILL.md).
3. **5-Axis Diff Review & Zero Sycophancy (`code-review-standards`):** Review diffs in priority order (`Correctness -> Security -> O(n) Efficiency -> Architecture -> Readability`) tagged `[CRITICAL]`, `[REQUIRED]`, `[OPTIONAL]`; verify review comments against the codebase before agreeing. See [`./code-review-standards/SKILL.md`](./code-review-standards/SKILL.md).
4. **Safe Git Pull, Conflict Resolution & Push (`git` / `/git`):** Check `git status --short` first; trace both sides with `git log --merge -p -- <file>` before resolving conflicts; verify `git diff --check` + targeted tests; stage explicit files, use Conventional Commits, and never force-push `main`/`dev`. See [`./git-sync-conflicts/SKILL.md`](./git-sync-conflicts/SKILL.md).
'@ | Set-Content -Path "$SkillsRoot\code-quality\SKILL.md" -Encoding UTF8

# 9. Register in global ~/.gemini/config/skills.json & copy all 20 workflows to ~/.gemini/config/skills
@'
{
  "entries": [
    { "path": "~/skills/architecture-planning" },
    { "path": "~/skills/backend-cloud" },
    { "path": "~/skills/code-quality" },
    { "path": "~/skills/qa-debugging" },
    { "path": "~/skills/ui-ux-design" }
  ]
}
'@ | Set-Content -Path (Join-Path $ConfigRoot "skills.json") -Encoding UTF8

$MasterWorkflowMap = @{
    "architect" = "architecture-planning"
    "design"    = "ui-ux-design"
    "backend"   = "backend-cloud"
    "qa"        = "qa-debugging"
    "quality"   = "code-quality"
    "git"       = "code-quality\git-sync-conflicts"
}

foreach ($Entry in $MasterWorkflowMap.GetEnumerator()) {
    Remove-Item -Path (Join-Path $ConfigSkills $Entry.Value) -Recurse -Force -ErrorAction SilentlyContinue
    $DestDir = Join-Path $ConfigSkills $Entry.Key
    New-Item -ItemType Directory -Force -Path $DestDir | Out-Null
    Copy-Item -Path "$SkillsRoot\$($Entry.Value)\SKILL.md" -Destination "$DestDir\SKILL.md" -Force
}

$SkillList = @(
    "$SkillsRoot\architecture-planning\codebase-audit-architecture",
    "$SkillsRoot\architecture-planning\workflow-architecture-context",
    "$SkillsRoot\architecture-planning\grill-and-spec",
    "$SkillsRoot\architecture-planning\task-breakdown-plan",
    "$SkillsRoot\ui-ux-design\apple-ui",
    "$SkillsRoot\ui-ux-design\apple-mobile-responsive",
    "$SkillsRoot\ui-ux-design\apple-motion-polish",
    "$SkillsRoot\ui-ux-design\ui-ux-audit-tokens",
    "$SkillsRoot\backend-cloud\backend-api-cloud",
    "$SkillsRoot\backend-cloud\database-postgres",
    "$SkillsRoot\backend-cloud\backend-workers-resilience",
    "$SkillsRoot\backend-cloud\backend-security-hardening",
    "$SkillsRoot\qa-debugging\precommit-sonarqube-gate",
    "$SkillsRoot\qa-debugging\tdd-testing-anti-patterns",
    "$SkillsRoot\qa-debugging\systematic-debugging",
    "$SkillsRoot\qa-debugging\webapp-qa-testing",
    "$SkillsRoot\code-quality\ponytail",
    "$SkillsRoot\code-quality\code-review-standards",
    "$SkillsRoot\code-quality\code-simplify",
    "$SkillsRoot\code-quality\git-sync-conflicts"
)

foreach ($SkillPath in $SkillList) {
    Copy-Item -Path $SkillPath -Destination $ConfigSkills -Recurse -Force
}

if ($ProjectPath -ne "" -and (Test-Path $ProjectPath)) {
    $TargetAgentsSkills = Join-Path $ProjectPath ".agents\skills"
    New-Item -ItemType Directory -Force -Path $TargetAgentsSkills | Out-Null
    foreach ($Entry in $MasterWorkflowMap.GetEnumerator()) {
        Remove-Item -Path (Join-Path $TargetAgentsSkills $Entry.Value) -Recurse -Force -ErrorAction SilentlyContinue
        $DestDir = Join-Path $TargetAgentsSkills $Entry.Key
        New-Item -ItemType Directory -Force -Path $DestDir | Out-Null
        Copy-Item -Path "$SkillsRoot\$($Entry.Value)\SKILL.md" -Destination "$DestDir\SKILL.md" -Force
    }
    foreach ($SkillPath in $SkillList) {
        Copy-Item -Path $SkillPath -Destination $TargetAgentsSkills -Recurse -Force
    }
    Write-Host "==> Installed all 25 workflows into workspace: $TargetAgentsSkills" -ForegroundColor Cyan
}

Write-Host "==> Done! Installed 6 One-Word Master Workflows + 19 Sub-Skills (25 callable /slash workflows) to:" -ForegroundColor Green
Write-Host "    Skills Root : $SkillsRoot"
Write-Host "    Global Rules: $ConfigRoot\GEMINI.md"
Write-Host "    Global Map  : $ConfigRoot\skills.json"
Write-Host "    1-Word Master Slash Workflows: /architect, /design, /backend, /qa, /quality, /git" -ForegroundColor Yellow
