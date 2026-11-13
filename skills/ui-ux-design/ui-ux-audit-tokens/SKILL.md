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
