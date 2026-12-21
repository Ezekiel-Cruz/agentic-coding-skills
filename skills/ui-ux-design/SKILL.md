---
name: design
description: >-
  Master UI/UX workflow (/design): visual direction & Pro Max craft, 2-layer CSS
  tokens, React state/RSC/auth & 4 states, Cupertino HIG defaults with cross-platform Windows/Android parity, and motion.
---

# Workflow: Cross-Platform Apple UI/UX, Pro Max Craft, Mobile & Motion (`/design`)

*Product direction & craft first, tokens & client state second, Cupertino HIG + fallbacks third, iOS/Android/Windows ergonomics fourth, spring motion & live QA fifth.*

## Workflow Execution Steps
Load each sub-skill when designing, engineering, styling, or auditing UI:

1. **Direction, Craft, Metadata & Live QA ([`ui-ux-pro-max`](./ui-ux-pro-max/SKILL.md)):** If direction is ambiguous, clarify via `/grill-me` / `ask_question`; lock surface mode, palette, typography, anti-slop bans, SVG/RTL/`Intl`/IME/shortcuts, CWV, SEO metadata, state priority, and live browser QA.
2. **Tokens, Primitives, State & A11y ([`ui-ux-audit-tokens`](./ui-ux-audit-tokens/SKILL.md)):** Bind 2-layer Light/Dark tokens; prefer headless primitives (Base UI/Radix/React Aria) + `cn()` + compound slots, URL/server state, RSC leaf push-down, `AbortController`/double-submit guards, cookie auth, `Loading | Empty | Error | Populated`, and WCAG + dynamic A11y.
3. **Apple HIG & Fallbacks ([`apple-ui`](./apple-ui/SKILL.md)):** Tonal Light/Dark surfaces, hairlines over card clutter, restrained Liquid Glass with `@supports`/reduced-transparency fallbacks, concentric radii, bundled cross-OS fonts, `clamp()`, and Bento grids.
4. **iOS, Android & Windows Ergonomics ([`apple-mobile-responsive`](./apple-mobile-responsive/SKILL.md)):** `375px` thumb-first with `100dvh`, `scrollbar-gutter: stable` (zero `100vw` overflow), safe areas, zoom-safe inputs, mobile bottom tabs/sheets (`popstate` Back + Esc), inset table cards, and `44–48px` targets.
5. **Spring Physics & Motion ([`apple-motion-polish`](./apple-motion-polish/SKILL.md)):** Sheet/enter-exit curves (zero `ease-in`, `<640px` background scale only), trigger-anchored popovers, `:active` press, `scroll-snap` + keyboard controls, compositor-only `transform`/`opacity`, `prefers-reduced-motion`, and optional `npx ui-skills get <baseline-ui|fixing-accessibility|fixing-motion-performance|fixing-metadata>`.
