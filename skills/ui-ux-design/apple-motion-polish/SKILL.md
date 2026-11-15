---
name: apple-motion-polish
description: >-
  Apple-grade spring physics, micro-interactions, mobile sheet gestures, and
  easing discipline (distilled from Emil Kowalski's emilkowalski/skills:
  emil-design-eng, apple-design & animate). Activate alongside apple-ui when
  adding transitions, modals, bottom sheets, popovers, hover/press states, or
  polishing UI feel.
---

# Apple Motion & Design Engineering Polish

*Motion should feel physical, interruptible, and fast—never sluggish or decorative.*

## 1. Easing Curves & Duration Laws (`emilkowalski/skills`)
1. **Apple Sheet & Spring Curves:**
   - **Sheets, Drawers & Modals:** Use Apple's iOS sheet curve `cubic-bezier(0.32, 0.72, 0, 1)` (`350ms–450ms`). On mobile bottom sheets, scale the background layer subtly (`scale(0.97)`, `border-radius: 12px`) when a deep modal sheet is presented.
   - **Enter / Exit UI Elements:** Use `cubic-bezier(0.22, 1, 0.36, 1)` (`150ms–220ms`).
   - **Never Use `ease-in` on UI:** `ease-in` starts slow and feels unresponsive to user input.
2. **Sub-220ms Micro-Interactions:** Hover, focus, toggle, and button feedback must complete within `120ms–200ms`.

## 2. Spatial Origin, Touch Physics & Compositor Discipline
1. **Trigger-Anchored `transform-origin`:** Dropdowns, popovers, and context menus must scale from the trigger element's direction (e.g., `transform-origin: top right`) starting at `scale(0.96)` + `opacity: 0`—never scale from `0` or center-screen unless it is a dialog.
2. **Tactile Press & Mobile Momentum:** Interactive buttons, list rows, and cards must respond to `:active` with an immediate physical depression (`transform: scale(0.98)`) applied only to the trigger visual (keep anchored popovers/menus outside the scaled wrapper). Scrollable mobile carousels and sheets must use CSS `scroll-snap-type: x mandatory` and `overscroll-behavior: contain` to prevent rubber-band bleed into the background page.
3. **Compositor-Only Properties:** Animate only `transform` and `opacity` (or `filter` sparingly). Never animate `width`, `height`, `top`, `left`, or `margin` (causes layout thrashing on mobile GPUs).
4. **Reduced Motion Respect:** Always wrap non-essential spatial motion in `@media (prefers-reduced-motion: no-preference)` and fall back to simple opacity crossfades.
