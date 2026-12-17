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

1. **Direction, Craft, Metadata & Live QA ([`ui-ux-pro-max`](./ui-ux-pro-max/SKILL.md)):** Lock surface mode (`Persuade` vs `Operate`), palette, typography, and density; enforce SVG icon, wrapping/RTL/`Intl`, blur/IME/Cmd-Ctrl shortcuts, anti-slop bans, Core Web Vitals, public-route SEO metadata (title/canonical/OG/JSON-LD), state priority, and live browser QA across desktop/tablet/mobile.
2. **Tokens, Primitives, State & A11y ([`ui-ux-audit-tokens`](./ui-ux-audit-tokens/SKILL.md)):** Bind components to 2-layer semantic CSS variables across Light/Dark themes; prefer accessible headless primitives (Base UI/Radix/React Aria) + `cn()` + compound slots, URL/server-first state, RSC leaf push-down, `AbortController`/double-submit guards, cookie auth hygiene, `Loading | Empty | Error | Populated`, and WCAG + dynamic A11y (`aria-live`, keyboard/focus-trap) + mobile checks.
3. **Apple HIG Default & Fallbacks ([`apple-ui`](./apple-ui/SKILL.md)):** Default to Apple tonal Light/Dark surfaces when no brand system overrides, whitespace/hairlines over card clutter, Liquid Glass on overlapping floating chrome with `@supports`/reduced-transparency fallbacks, concentric radii, bundled cross-OS fonts, `clamp()` typography, and Bento grids.
4. **iOS, Android & Windows Ergonomics ([`apple-mobile-responsive`](./apple-mobile-responsive/SKILL.md)):** Design `375px` thumb-first with `100dvh`, `100%`/`scrollbar-gutter: stable` (zero `100vw` Windows overflow), `safe-area-inset-*`, zoom-safe inputs, Android keyboard-safe CTAs, mobile bottom tabs/sheets (`popstate` Back + Esc/close button), inset table cards, `44–48px` targets, and zero overflow across breakpoints.
5. **Spring Physics & Motion Perf ([`apple-motion-polish`](./apple-motion-polish/SKILL.md)):** Apply Apple sheet/enter-exit curves (zero `ease-in`, mobile-only `< 640px` background scale), trigger-anchored popovers, isolated `:active` press scale, `scroll-snap` + mouse/keyboard prev/next controls, compositor-only `transform`/`opacity` (zero layout-thrashing scroll listeners), and `prefers-reduced-motion`. For deeper targeted UI audits, optionally fetch specific rules via `npx ui-skills get <baseline-ui|fixing-accessibility|fixing-motion-performance|fixing-metadata>`.
