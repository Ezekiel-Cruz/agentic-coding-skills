# UI/UX Design Skill Set (`ui-ux-design/`)

A 4-part UI/UX engineering suite centered on **Apple Human Interface Guidelines (HIG)**, **Liquid Glass**, **iOS Mobile-Responsive Safe-Area Ergonomics**, and **Spring Physics Motion**.

---

## Included Skills & Architecture Flow

```mermaid
flowchart LR
    A["1. ui-ux-audit-tokens<br/>(2-Layer CSS Tokens, 4 States & WCAG/HIG Audit)"] --> B["2. apple-ui (Primary)<br/>(Cupertino HIG, Liquid Glass & Concentric Radii)"]
    B --> C["3. apple-mobile-responsive<br/>(iOS Safe Areas, 100dvh, Bottom Sheets & 375px Ergonomics)"]
    C --> D["4. apple-motion-polish<br/>(Spring Physics, Touch Momentum & Sub-200ms Polish)"]
```

| Order | Skill Folder | Upstream GitHub Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1 (Main)** | [`apple-ui`](./apple-ui/SKILL.md) | `naplesblue/apple-design-skill`, `dickwu/apple-design-skill` (123 Apple HIG pages), `wondelai/skills` (`ios-hig-design`), `anthropics/skills` (~116k+ ⭐) | **Primary Design System:** Enforces Cupertino tonal neutrals (`#F5F5F7` light / `#000000` & `#1C1C1E` dark), iOS inset grouped lists, restrained Liquid Glass (`backdrop-filter: blur(20px) saturate(180%)`), concentric corner radii (`R_outer = R_inner + padding`), and fluid `clamp()` SF Pro typography in **~29 lines**. |
| **2 (Mobile)** | [`apple-mobile-responsive`](./apple-mobile-responsive/SKILL.md) | `dickwu/apple-design-skill`, `wondelai/skills` (`ios-hig-design`), `wshobson/agents` (`skills/ios/SKILL.md`, ~40k+ ⭐), Emil Kowalski (`vaul` iOS bottom sheet physics) | **Apple Mobile & Responsive Ergonomics:** Enforces `100dvh` viewport stability, Dynamic Island & Home Indicator safe areas (`env(safe-area-inset-*)`), `font-size >= 16px` on inputs (zero iOS Safari auto-zoom), desktop sidebar $\rightarrow$ translucent bottom tab bar, desktop dialog $\rightarrow$ iOS bottom sheet (`36x5px` grabber pill), wide table $\rightarrow$ inset grouped cards, `>= 44x44px` hit targets, and zero horizontal bleed across `375px` / `393px` / `768px` / `1280px` in **~29 lines**. |
| **3 (Motion)** | [`apple-motion-polish`](./apple-motion-polish/SKILL.md) | `emilkowalski/skills` (`apple-design`, `emil-design-eng` & `animate`) | Adds Apple-grade spring curves (`cubic-bezier(0.32, 0.72, 0, 1)` for sheets, `cubic-bezier(0.22, 1, 0.36, 1)` for micro-interactions), trigger-anchored `transform-origin`, `:active` tactile press (`scale(0.98)`), mobile `scroll-snap-type` + `overscroll-behavior: contain`, and `prefers-reduced-motion` safety in **~26 lines**. |
| **4 (Tokens & Audit)** | [`ui-ux-audit-tokens`](./ui-ux-audit-tokens/SKILL.md) | `vercel-labs/agent-skills` (`web-design-guidelines` & `composition-patterns`, ~25k+ ⭐), `nextlevelbuilder/ui-ux-pro-max-skill` (~25k+ ⭐) | Distills bloated multi-megabyte token CSVs into a **~28-line** 2-layer CSS custom property architecture (`Primitives -> Semantic Tokens` + `--safe-top`/`--safe-bottom`), compound component rules, the 4 mandatory data states (`Loading`, `Empty`, `Error`, `Populated`), and a WCAG + Apple Mobile audit checklist. |
