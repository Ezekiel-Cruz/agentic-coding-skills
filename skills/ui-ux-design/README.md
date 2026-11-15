# UI/UX Design Skill Set (`ui-ux-design/`)

A 5-part UI/UX engineering suite centered on **Apple Human Interface Guidelines (HIG)**, **Liquid Glass**, **iOS Mobile-Responsive Safe-Area Ergonomics**, **Spring Physics Motion**, and **UI/UX Pro Max Design Intelligence**.

---

## Included Skills & Architecture Flow

```mermaid
flowchart LR
    P["1. ui-ux-pro-max<br/>(Product Direction, Pro Craft & Live Review)"] --> A["2. ui-ux-audit-tokens<br/>(2-Layer CSS Tokens, 4 States & WCAG Audit)"]
    A --> B["3. apple-ui (Primary)<br/>(Cupertino HIG, Liquid Glass & Concentric Radii)"]
    B --> C["4. apple-mobile-responsive<br/>(iOS Safe Areas, 100dvh, Bottom Sheets & 375px Ergonomics)"]
    C --> D["5. apple-motion-polish<br/>(Spring Physics, Touch Momentum & Sub-200ms Polish)"]
```

| Order | Skill Folder | Upstream GitHub Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1 (Pro Intelligence)** | [`ui-ux-pro-max`](./ui-ux-pro-max/SKILL.md) | `nextlevelbuilder/ui-ux-pro-max-skill` (`ui-ux-pro-max`, `design-system`, `design-plan`, `design-review`, ~25k+ ⭐) | Enforces Pro Max product craft (icons, wrapping/RTL/`Intl` timezone formatting, forms/IME safety, CLS/virtualization, accessible charts, anti-slop bans), design dials, `disabled > loading > active > focus > hover` state hierarchy, and evidence-first live browser review. |
| **2 (Main Apple HIG)** | [`apple-ui`](./apple-ui/SKILL.md) | `naplesblue/apple-design-skill`, `dickwu/apple-design-skill` (123 Apple HIG pages), `wondelai/skills` (`ios-hig-design`), `anthropics/skills` (~116k+ ⭐) | **Primary Design System:** Enforces Cupertino tonal neutrals (`#F5F5F7` light / `#000000` & `#1C1C1E` dark), iOS inset grouped lists, restrained Liquid Glass (`backdrop-filter: blur(20px) saturate(180%)`), concentric corner radii (`R_outer = R_inner + padding`), and fluid `clamp()` SF Pro typography. |
| **3 (Mobile)** | [`apple-mobile-responsive`](./apple-mobile-responsive/SKILL.md) | `dickwu/apple-design-skill`, `wondelai/skills` (`ios-hig-design`), `wshobson/agents` (`skills/ios/SKILL.md`, ~40k+ ⭐), Emil Kowalski (`vaul` iOS bottom sheet physics) | **Apple Mobile & Responsive Ergonomics:** Enforces `100dvh` viewport stability, Dynamic Island & Home Indicator safe areas (`env(safe-area-inset-*)`), `font-size >= 16px` on inputs (zero iOS Safari auto-zoom), desktop sidebar $\rightarrow$ translucent bottom tab bar, desktop dialog $\rightarrow$ iOS bottom sheet (`36x5px` grabber pill), wide table $\rightarrow$ inset grouped cards, `>= 44x44px` hit targets, and zero horizontal bleed across `375px` / `393px` / `768px` / `1280px`. |
| **4 (Motion)** | [`apple-motion-polish`](./apple-motion-polish/SKILL.md) | `emilkowalski/skills` (`apple-design`, `emil-design-eng` & `animate`) | Adds Apple-grade spring curves (`cubic-bezier(0.32, 0.72, 0, 1)` for sheets, `cubic-bezier(0.22, 1, 0.36, 1)` for micro-interactions), trigger-anchored `transform-origin`, isolated `:active` tactile press (`scale(0.98)`), mobile `scroll-snap-type` + `overscroll-behavior: contain`, and `prefers-reduced-motion` safety. |
| **5 (Tokens, State & Audit)** | [`ui-ux-audit-tokens`](./ui-ux-audit-tokens/SKILL.md) | `vercel-labs/agent-skills` (`web-design-guidelines` & `composition-patterns`, ~25k+ ⭐), `nextlevelbuilder/ui-ux-pro-max-skill` | Enforces 2-layer CSS custom property architecture (`Primitives -> Semantic Tokens` + `--safe-top`/`--safe-bottom`), compound components, URL/server-first state & RSC leaf push-down, `AbortController`/double-submit guards, cookie auth hygiene, 4 data states (`Loading`, `Empty`, `Error`, `Populated`), and WCAG + dynamic A11y (`aria-live`, modal focus-trap) + mobile audits. |
