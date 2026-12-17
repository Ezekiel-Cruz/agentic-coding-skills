---
name: ui-ux-pro-max
description: >-
  Set product surface modes & palettes, enforce SVG/typography/RTL/IME
  form/chart & Core Web Vitals craft, state priority, anti-slop bans, and multi-viewport live QA.
---

# UI/UX Pro Max: Design Intelligence & Pro Craft (`/ui-ux-pro-max`)

*Lock one coherent product direction first, enforce craft across icons/forms/layout/charts, and verify live in a browser.*

## 1. Visual Plan, Surface Modes & Design Dials
Before styling screens or apps, lock one `MASTER` direction (+ optional page overrides):
- **Surface Mode:** Match craft to surface job—`Persuade`/`Experience` (landing/showcase: bold art direction) vs. `Operate`/`Read` (dashboards/settings/docs: precision & scanability). **Refinements** keep incumbent identity; **redesigns** replace the old visual language cleanly.
- **Direction Dials:** Pick one product-matched tone, contrast-verified Light/Dark palette (+ modal scrims), heading/body font pair (`font-display: swap`), spacing density (`spacious 24-96px | standard 16-64px | dense 8-32px`), and one signature motif—reject generic unbranded templates.

## 2. Pro Craft & Anti-Slop Floor
- **Icons:** Zero emojis as UI icons; one uniform-stroke SVG icon set (`>= 3:1` contrast), `aria-hidden="true"` next to labels, explicit `aria-label`/state on icon controls.
- **Anti-Slop Bans & Browser Surfaces:** Ban decorative kickers/eyebrows, filler `01/02/03` numbers, `>1px` colored card side-accents, gradient text, decorative tag-badges (reserve badges for counts/status; render dense data as table/list rows), and nested cards unless earned. Theme `::selection`, `caret-color`, scrollbars, `text-underline-offset`, and `:focus-visible`, checking `modern-web-guidance` plugin (when active) before authoring custom HTML/CSS/DOM fallbacks.
- **Measure, Wrapping, RTL & Locale (`Intl`):** Keep prose `60–75ch` desktop (`35–60ch` mobile); wrap long IDs/URLs via `overflow-wrap: anywhere` inside `min-width: 0` flex/grid items (never `word-break: break-all` on prose); use CSS logical properties (`margin-inline`, `inset-inline`) when RTL applies; format dates, numbers, and currency via `Intl.DateTimeFormat`/`Intl.NumberFormat` with explicit timezone handling (never raw string slices or implicit host TZ).
- **Forms, IME & OS Shortcuts:** Pair inputs with visible `<label>` and `autocomplete`; validate on blur (`aria-describedby` + concrete fix); focus linked top summary on multi-error submit; call `preventDefault()` before checking `e.isComposing || e.keyCode === 229` on `Enter`; normalize `e.metaKey || e.ctrlKey` (labeling `⌘` on Apple vs `Ctrl` on Windows/Linux); confirm unsaved modal/sheet discard.
- **Perf, Metadata, Nav & Charts:** Profile Synthetic (DevTools/Lighthouse) + RUM (`web-vitals`) before tuning; hit `LCP <= 2.5s`, `INP <= 200ms`, `CLS <= 0.1` via explicit aspect boxes, `WebP/AVIF`, virtualized `50+` lists, `1` primary CTA (`<= 5` bottom tabs), non-color chart encodings, keyboard tooltips, and accessible data tables. On public web routes, enforce complete SEO metadata (`<title>`, `meta description`, canonical URL, OG/Twitter cards, favicon, robots, JSON-LD).

## 3. State Priority & Evidence-First Live QA
- **State Hierarchy:** `disabled > loading > active > focus > hover > default`; transitions interruptible (`exit` faster than `enter`, zero logic gated on `animationend`).
- **Live Browser Review:** Drive real interactive flows across `375 / 768 / 1024 / 1440px` (via [`browser-devtools`](../../qa-debugging/browser-devtools/SKILL.md) / installed Chrome DevTools plugin when connected), checking Light/Dark contrast (`>= 4.5:1`), `:focus-visible` never masked by sticky bars, `prefers-reduced-motion`, empty/extreme inputs, and zero console/404 errors—block only on reproducible `Blocker`/`High` defects.
