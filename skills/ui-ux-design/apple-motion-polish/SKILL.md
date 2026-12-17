---
name: apple-motion-polish
description: >-
  Add Apple spring curves, sub-220ms compositor micro-interactions,
  trigger-anchored popovers, isolated :active scale(0.98), accessible scroll-snap, and reduced motion.
---

# Apple Motion & Design Engineering Polish

*Motion should feel physical, interruptible, and fast—never sluggish, mobile-locked on desktop, or decorative.*

## 1. Easing Curves & Duration Laws (`emilkowalski/skills`)
1. **Apple Sheet & Spring Curves:**
   - **Sheets, Drawers & Modals:** Use `cubic-bezier(0.32, 0.72, 0, 1)` (`350ms–450ms`). Only scale the background layer (`scale(0.97)`, `border-radius: 12px`) on mobile (`< 640px`) deep bottom sheets—never scale desktop browser viewports.
   - **Enter / Exit UI Elements:** Use `cubic-bezier(0.22, 1, 0.36, 1)` (`150ms–220ms`).
   - **Never Use `ease-in` on UI:** `ease-in` starts slow and feels unresponsive to user input.
2. **Sub-220ms Micro-Interactions:** Hover, focus, toggle, and button feedback must complete within `120ms–200ms`.

## 2. Spatial Origin, Touch Physics & Compositor Discipline
1. **Trigger-Anchored `transform-origin`:** Dropdowns, popovers, and context menus must scale from the trigger element's direction (e.g., `transform-origin: top right`) starting at `scale(0.96)` + `opacity: 0`—never scale from `0` or center-screen unless it is a dialog.
2. **Tactile Press & Carousel Controls:** Interactive buttons, rows, and cards respond to `:active` with `transform: scale(0.98)` applied only to the trigger visual (keep anchored popovers/menus outside the scaled wrapper). Scrollable carousels/sheets use `scroll-snap-type: x mandatory` + `overscroll-behavior: contain`, plus Prev/Next controls when `@media (pointer: fine)` (Windows/macOS mouse & keyboard) matches.
3. **Compositor-Only Properties & Scroll Jank Guard:** Animate only GPU-composited `transform` and `opacity` (or `filter` sparingly) in CSS/`motion/react`—never animate `width`, `height`, `top`, `left`, `margin`, or `box-shadow` loops, and never read layout geometry inside scroll listeners.
4. **Reduced Motion Respect:** Wrap non-essential spatial motion in `@media (prefers-reduced-motion: no-preference)` and fall back to simple opacity crossfades.
