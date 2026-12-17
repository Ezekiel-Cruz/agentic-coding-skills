# UI/UX Design Skill Set (`ui-ux-design/`)

A 5-part cross-platform UI/UX engineering suite combining **UI/UX Pro Max Craft**, **2-Layer Tokens & Client State Architecture**, default **Apple HIG & Liquid Glass** (with reduced-transparency fallbacks when no brand overrides), **Cross-OS Responsive Ergonomics** (iOS, Android & Windows), and **Spring Physics Motion**.

---

## Included Skills & Architecture Flow

```mermaid
flowchart LR
    P["1. ui-ux-pro-max<br/>(Product Direction, Pro Craft & Live Review)"] --> A["2. ui-ux-audit-tokens<br/>(2-Layer CSS Tokens, State/RSC, 4 States & A11y)"]
    A --> B["3. apple-ui (Default)<br/>(Cupertino HIG, Glass Fallbacks & Bundled Fonts)"]
    B --> C["4. apple-mobile-responsive<br/>(iOS/Android/Windows, Keyboard-Safe CTAs & Back/Esc Sheets)"]
    C --> D["5. apple-motion-polish<br/>(Spring Physics, Mobile Scale Guard & Pointer Controls)"]
```

| Order | Skill Folder | Upstream GitHub Sources & Stars | Purpose & Token Efficiency |
| :--- | :--- | :--- | :--- |
| **1 (Pro Intelligence)** | [`ui-ux-pro-max`](./ui-ux-pro-max/SKILL.md) | `nextlevelbuilder/ui-ux-pro-max-skill` (`ui-ux-pro-max`, `design-system`, `design-plan`, `design-review`, ~25k+ ⭐), `ibelick/ui-skills` (`fixing-metadata`) | Enforces Pro Max product craft (icons, wrapping/RTL/`Intl` timezone formatting, forms/IME/`⌘-Ctrl` shortcut safety, CLS/virtualization, public-route SEO metadata/OG/JSON-LD, accessible charts, anti-slop bans), design dials, `disabled > loading > active > focus > hover` state hierarchy, and evidence-first live browser review. |
| **2 (Default HIG + Fallbacks)** | [`apple-ui`](./apple-ui/SKILL.md) | `naplesblue/apple-design-skill`, `dickwu/apple-design-skill` (123 Apple HIG pages), `wondelai/skills` (`ios-hig-design`), `anthropics/skills` (~116k+ ⭐) | **Default System (unless brand overrides):** Enforces Cupertino tonal neutrals, iOS inset grouped lists, Liquid Glass with opaque/reduced-transparency fallbacks, concentric corner radii, and bundled cross-platform `Inter`/system font stacks with `clamp()` typography. |
| **3 (Cross-OS Mobile)** | [`apple-mobile-responsive`](./apple-mobile-responsive/SKILL.md) | `dickwu/apple-design-skill`, `wondelai/skills` (`ios-hig-design`), `wshobson/agents` (`skills/ios/SKILL.md`, ~40k+ ⭐), Emil Kowalski (`vaul` iOS bottom sheet physics) | **iOS, Android & Windows Parity:** Enforces `100dvh`, `100%` + `scrollbar-gutter: stable` (no Windows `100vw` overflow), safe areas (`env(safe-area-inset-*)`), `>= 16px` zoom-safe inputs, Android keyboard-safe CTAs, bottom tab bar, mobile bottom sheets with `popstate`/Back + Esc/close controls, inset cards, `44–48px` hit targets, and zero overflow across breakpoints. |
| **4 (Motion & Pointers)** | [`apple-motion-polish`](./apple-motion-polish/SKILL.md) | `emilkowalski/skills` (`apple-design`, `emil-design-eng` & `animate`), `ibelick/ui-skills` (`fixing-motion-performance`) | Adds Apple-grade spring curves (`cubic-bezier(0.32, 0.72, 0, 1)` for sheets with mobile-only backdrop scale, `cubic-bezier(0.22, 1, 0.36, 1)` for micro-interactions), trigger-anchored `transform-origin`, isolated `:active` tactile press (`scale(0.98)`), GPU-composited `transform`/`opacity` (zero scroll-listener layout thrashing), `scroll-snap` + desktop pointer Prev/Next buttons, and `prefers-reduced-motion`. |
| **5 (Tokens, State & Audit)** | [`ui-ux-audit-tokens`](./ui-ux-audit-tokens/SKILL.md) | `vercel-labs/agent-skills` (`web-design-guidelines` & `composition-patterns`, ~25k+ ⭐), `ibelick/ui-skills` (`baseline-ui`, `fixing-accessibility`), `nextlevelbuilder/ui-ux-pro-max-skill` | Enforces 2-layer CSS custom property architecture (`Primitives -> Semantic Tokens` + `--safe-top`/`--safe-bottom`), accessible headless primitives (Base UI/Radix/React Aria) + `cn()` + compound components, URL/server-first state & RSC leaf push-down, `AbortController`/double-submit guards, cookie auth hygiene, 4 data states (`Loading`, `Empty`, `Error`, `Populated`), and WCAG + keyboard/dynamic A11y (`aria-live`, modal focus-trap) + mobile audits. |
