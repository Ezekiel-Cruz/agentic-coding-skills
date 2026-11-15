---
name: design
description: >-
  Master UI/UX workflow (/design): visual direction & Pro Max craft, 2-layer CSS
  tokens, React state/RSC/auth & 4 states, Cupertino HIG, iOS ergonomics, and motion.
---

# Workflow: Apple UI/UX, Pro Max Craft, Mobile & Motion (`/design`)

*Product direction & craft first, tokens & client state second, Cupertino HIG third, iOS ergonomics fourth, spring motion & live QA fifth.*

## Workflow Execution Steps
Load each sub-skill when designing, engineering, styling, or auditing UI:

1. **Direction, Craft, Locale & Live QA ([`ui-ux-pro-max`](./ui-ux-pro-max/SKILL.md)):** Lock surface mode (`Persuade` vs `Operate`), palette, typography, and density; enforce SVG icon, wrapping/RTL/`Intl`, blur/IME form safety, anti-slop bans, Core Web Vitals, state priority, and live browser QA across desktop/tablet/mobile.
2. **Tokens, State Architecture & 4 States ([`ui-ux-audit-tokens`](./ui-ux-audit-tokens/SKILL.md)):** Bind components to 2-layer semantic CSS variables across Light/Dark themes; enforce compound components, URL/server-first state, RSC leaf push-down, `AbortController`/double-submit guards, cookie auth hygiene, `Loading | Empty | Error | Populated`, and WCAG + dynamic A11y (`aria-live`, focus-trap) + mobile checks.
3. **Apple HIG & Liquid Glass ([`apple-ui`](./apple-ui/SKILL.md)):** Default to Apple tonal Light/Dark surfaces, whitespace/hairlines over card clutter, Liquid Glass strictly on overlapping floating chrome, concentric radii, `clamp()` typography, and Bento grids.
4. **iOS Mobile Ergonomics ([`apple-mobile-responsive`](./apple-mobile-responsive/SKILL.md)):** Design `375px` thumb-first with dynamic viewport height, `safe-area-inset-*` padding, zoom-safe inputs, mobile bottom tabs/sheets, inset table cards, `44x44px` targets, and zero overflow across breakpoints.
5. **Spring Physics & Motion ([`apple-motion-polish`](./apple-motion-polish/SKILL.md)):** Apply Apple sheet/enter-exit curves (zero `ease-in`), trigger-anchored popovers, isolated `:active` press scale, compositor-only transitions, scroll-snap containment, and `prefers-reduced-motion`.
