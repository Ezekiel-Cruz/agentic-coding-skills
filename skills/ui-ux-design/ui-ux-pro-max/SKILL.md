---
name: ui-ux-pro-max
description: >-
  Set product surface modes & palettes, enforce SVG/typography/RTL/IME
  form/chart & Core Web Vitals craft, state priority, anti-slop bans, and multi-viewport live QA.
---

# UI/UX Pro Max: Design Intelligence & Pro Craft (`/ui-ux-pro-max`)

*Lock one coherent product direction first, enforce craft across icons/forms/layout/charts, and verify live in a browser.*

## 1. Visual Plan, Surface Modes & Design Dials
Lock one `MASTER` direction (+ page overrides) first:
- **Surface Mode:** `Persuade`/`Experience` (landing/showcase: bold art) vs. `Operate`/`Read` (dashboards/settings/docs: precision/scanability). **Refinements** keep incumbent identity; **redesigns** replace it cleanly.
- **Direction Dials:** Pick one matched tone, contrast-verified Light/Dark palette (+ scrims), heading/body font (`font-display: swap`), spacing density (`spacious 24-96px | standard 16-64px | dense 8-32px`), and one signature motif—reject generic templates.

## 2. Pro Craft & Anti-Slop Floor
- **Icons & Surfaces:** Zero emoji UI icons; one uniform-stroke SVG set (`>= 3:1` contrast, `aria-hidden="true"` next to labels, `aria-label` on controls). Ban eyebrows, filler `01/02/03` numbers, `>1px` card side-accents, gradient text, decorative tag-badges (use table/list rows for dense data), and nested cards. Theme `::selection`, `caret-color`, scrollbars, `text-underline-offset`, and `:focus-visible`; check `modern-web-guidance` before custom HTML/CSS/DOM fallbacks.
- **Measure, Wrapping, RTL & `Intl`:** Keep prose `60–75ch` desktop (`35–60ch` mobile); wrap long IDs/URLs via `overflow-wrap: anywhere` inside `min-width: 0` (never `word-break: break-all` on prose); CSS logical props for RTL; format dates/numbers/currency via `Intl` + explicit TZ.
- **Forms, IME & Shortcuts:** Visible `<label>` + `autocomplete`; blur validation (`aria-describedby` + fix); focus top summary on multi-error submit; `preventDefault()` before `e.isComposing || e.keyCode === 229` on `Enter`; normalize `e.metaKey || e.ctrlKey` (`⌘` vs `Ctrl`); confirm unsaved discard.
- **Perf, SEO & Charts:** Profile DevTools + RUM (`web-vitals`) first; hit `LCP <= 2.5s`, `INP <= 200ms`, `CLS <= 0.1` via aspect boxes, `WebP/AVIF`, virtualized `50+` lists, `1` primary CTA (`<= 5` bottom tabs), non-color chart encodings, keyboard tooltips, and public-route SEO metadata (`<title>`, description, canonical, OG/Twitter, favicon, robots, JSON-LD).

## 3. State Priority & Live QA
- **State Hierarchy:** `disabled > loading > active > focus > hover > default`; interruptible transitions (`exit < enter`, zero logic on `animationend`).
- **Live Browser Review:** Drive interactive flows via [`browser-devtools`](../../qa-debugging/browser-devtools/SKILL.md) (with [`apple-mobile-responsive`](../apple-mobile-responsive/SKILL.md) breakpoints & [`ui-ux-audit-tokens`](../ui-ux-audit-tokens/SKILL.md) contrast) checking `prefers-reduced-motion`, extreme inputs, and zero console/404 errors—block only on reproducible `Blocker`/`High` defects.
