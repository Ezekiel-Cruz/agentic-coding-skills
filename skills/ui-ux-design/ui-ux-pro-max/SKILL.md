---
name: ui-ux-pro-max
description: >-
  Product design intelligence, visual craft, form/IME/RTL/chart UX patterns, and
  evidence-first multi-viewport design review (distilled from
  nextlevelbuilder/ui-ux-pro-max-skill). Activate when planning a product visual
  direction, auditing forms/icons/charts/navigation, or running a browser UI review.
---

# UI/UX Pro Max: Design Intelligence & Pro Craft (`/ui-ux-pro-max`)

*Pick one coherent visual direction first, enforce craft across icons/forms/layout/charts, and verify live in a browser.*

## 1. Product Visual Plan, Surface Modes & Design Dials (`design-plan`)
Before writing components for a new screen or app, lock one concise direction (`MASTER` + optional page overrides):
- **Surface Mode (`impeccable`):** Match ambition to the surface's job—`Persuade`/`Experience` (landing, showcase: bold art direction) vs. `Operate`/`Read` (dashboards, settings, docs: precision & scanability first). **Refinements** preserve incumbent identity/layout in scope; **redesigns** replace the visual world cleanly instead of half-polishing the old look.
- **Aesthetic & Density Dials:** Select product-appropriate tone, one contrast-verified Light/Dark palette (+ modal scrims), one heading/body font pair (`font-display: swap`), spacing density (`spacious 24-96px | standard 16-64px | dense 8-32px`), and one signature visual motif—reject generic unbranded defaults.

## 2. Pro Max Craft & Anti-Slop Floor (`quick-reference` + `craft-floor`)
- **Icons & Visuals:** Never use emojis as UI icons; pick one uniform-stroke SVG icon family (`>= 3:1` icon contrast), hide decorative icons beside labels (`aria-hidden="true"`), and name/expose state on icon controls.
- **Anti-Slop Bans & Browser Surfaces (`impeccable` + `astryx`):** Never use decorative kickers/eyebrows above headings, filler `01/02/03` numbering, `>1px` colored left/right card accent borders, gradient text, decorative tag-badges (reserve badges for counts/status; show dense data as table/list rows), or nested cards unless the brief earns them. Explicitly theme forgotten browser surfaces (`::selection`, `caret-color`, custom scrollbars, `text-underline-offset`, `:focus-visible`).
- **Measure, Wrapping & RTL:** Limit prose to `60–75ch` desktop (`35–60ch` mobile); wrap long IDs/URLs with `overflow-wrap: anywhere` inside `min-width: 0` flex/grid items (never `word-break: break-all` on prose); apply CSS logical properties (`margin-inline`, `inset-inline`) when `dir="rtl"` is needed.
- **Forms & IME Safety:** Always pair inputs with visible `<label>` and `autocomplete`; validate on blur (`aria-describedby` + concrete fix); on multi-error submit, focus a linked top error summary; for custom `Enter` shortcuts, prevent default before guarding `e.isComposing || e.keyCode === 229`; confirm unsaved modal/sheet discard.
- **Performance, Nav & Charts:** Profile Synthetic (DevTools/Lighthouse) + RUM (`web-vitals`) before optimizing; keep `LCP <= 2.5s`, `INP <= 200ms`, `CLS <= 0.1` via explicit aspect boxes, serve `WebP/AVIF`, virtualize `50+` item lists, limit views to `1` primary CTA (`<= 5` bottom nav tabs), and back charts with non-color encodings, keyboard tooltips, and accessible data tables.

## 3. State Priority & Evidence-First Live Design Review (`design-review`)
- **Interactive State Hierarchy:** Enforce `disabled > loading > active > focus > hover > default`; transitions must remain interruptible (`exit` faster than `enter`, never blocking input or gating logic on `animationend`).
- **Live Browser Pro Check:** Drive real interactive flows (not code inspection alone) across `375 / 768 / 1024 / 1440px`, verifying Light + Dark contrast (`>= 4.5:1`), `:focus-visible` not hidden under sticky bars, `prefers-reduced-motion`, extreme text/empty inputs, and zero console/404 errors—blocking merge only on evidence-backed `Blocker`/`High` defects.
