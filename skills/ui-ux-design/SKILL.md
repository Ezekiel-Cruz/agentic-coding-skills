---
name: design
description: >-
  Master UI/UX Design workflow orchestrating UI/UX Pro Max design intelligence
  & pro craft (ui-ux-pro-max), 2-layer CSS token architecture & WCAG/HIG auditing
  (ui-ux-audit-tokens), Apple Cupertino HIG & Liquid Glass surfaces (apple-ui),
  iOS mobile-responsive safe-area & bottom-sheet ergonomics
  (apple-mobile-responsive), and spring physics micro-interactions
  (apple-motion-polish). Invoke via /design or when designing, building,
  styling, or auditing desktop and mobile-responsive frontend interfaces.
---

# Workflow: Apple UI/UX, Pro Max Craft, Mobile & Motion (`/design`)

*Product direction & Pro Max craft first, 2-layer tokens second, Cupertino HIG & Liquid Glass third, iOS mobile ergonomics fourth, spring motion & live browser verification fifth.*

## Workflow Execution Steps
Execute in sequence when building, redesigning, or auditing any UI component or page:

1. **Product Direction, Pro Craft & Live Audit (`ui-ux-pro-max`):** Lock one product-matched aesthetic (`density` + Light/Dark palette + font pair), enforce icon/wrap/form/IME/chart/CLS craft rules and state hierarchy (`disabled > loading > active > focus > hover`), and run a live browser review across `375 / 768 / 1024 / 1440px`. See [`./ui-ux-pro-max/SKILL.md`](./ui-ux-pro-max/SKILL.md).
2. **Token Architecture & 4 States (`ui-ux-audit-tokens`):** Bind components strictly to Semantic CSS Variables (`--bg-canvas`, `--bg-surface`, `--bg-inset`, `--bg-glass`, `--text-primary`, `--border-hairline`, `--accent-primary`, `--safe-top`, `--safe-bottom`) across Light (`#F5F5F7`/`#FFFFFF`) and Dark (`#000000`/`#1C1C1E`) modes; design `Loading`, `Empty`, `Error`, and `Populated` (`min-width: 0`, `tabular-nums`) states. See [`./ui-ux-audit-tokens/SKILL.md`](./ui-ux-audit-tokens/SKILL.md).
3. **Apple HIG Geometry & Liquid Glass (`apple-ui` — Primary Design System):** Group content with whitespace, `1px` hairlines, or iOS inset grouped lists instead of heavy bordered cards; apply `backdrop-filter: blur(20px) saturate(180%)` **only** on floating chrome overlapping scrolling content; enforce concentric corner radii (`R_outer = R_inner + padding`) and fluid `clamp()` typography. See [`./apple-ui/SKILL.md`](./apple-ui/SKILL.md).
4. **Apple Mobile-Responsive & iOS Safe-Area Ergonomics (`apple-mobile-responsive`):** Enforce `min-height: 100dvh` (never `100vh`), pad sticky headers/tab bars/sheets with `env(safe-area-inset-top)` and `env(safe-area-inset-bottom)`, morph desktop sidebars into translucent bottom tab bars and desktop dialogs into iOS bottom sheets (`36x5px` grabber pill) on `< 640px`, convert wide tables into inset grouped cards, require `>= 44x44px` touch targets, `font-size >= 16px` on mobile inputs, and zero horizontal overflow at `375px` / `393px` / `768px` / `1280px`. See [`./apple-mobile-responsive/SKILL.md`](./apple-mobile-responsive/SKILL.md).
5. **Spring Physics & Micro-Interactions (`apple-motion-polish`):** Use `cubic-bezier(0.32, 0.72, 0, 1)` (`350–450ms`) for sheets/modals and `cubic-bezier(0.22, 1, 0.36, 1)` (`120–200ms`) for micro-interactions; gate `:hover` behind `@media (hover: hover)`, apply `:active` `scale(0.98)`, animate only `transform`/`opacity`, and respect `prefers-reduced-motion`. See [`./apple-motion-polish/SKILL.md`](./apple-motion-polish/SKILL.md).
