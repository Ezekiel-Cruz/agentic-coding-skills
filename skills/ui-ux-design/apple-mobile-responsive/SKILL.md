---
name: apple-mobile-responsive
description: >-
  Build 375px-first iOS/iPadOS UIs: 100dvh, env(safe-area-inset-*), >=16px
  inputs, bottom tab bars/sheets, inset cards, and >=44x44px touch targets.
---

# Apple Mobile-Responsive & iOS Safe-Area Ergonomics Skill

*Design for a 375px iPhone thumb first, respect notch/Home Indicator safe areas, and morph desktop overlays into bottom sheets.*

## 1. iOS Viewport, Safe Areas & Input Ergonomics
1. **Dynamic Height (`100dvh` / `100svh`):** Never use `100vh` on mobile shells (clips behind Safari's collapsible bar); use `min-height: 100dvh` (`100svh` for fixed-chrome layouts).
2. **Safe-Area Insets:** Set `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">`; pad sticky headers, bottom bars, and full-screen drawers with `env(safe-area-inset-top)` and `padding-bottom: max(16px, env(safe-area-inset-bottom))` (backgrounds bleed edge-to-edge; controls stay clear).
3. **Prevent iOS Auto-Zoom:** Keep `<input>`, `<select>`, and `<textarea>` at `font-size >= 16px` (`1rem`) on mobile with semantic `inputmode` and `enterkeyhint`.

## 2. Adaptive Navigation & Component Morphing
1. **Sidebar -> Bottom Tab Bar:** Keep sidebar/segmented toolbar at `>= 1024px`; on `< 768px`, use a sticky translucent Bottom Tab Bar (`3–5` items max, icon + `10–11px` label, Liquid Glass surface per [`apple-ui`](../apple-ui/SKILL.md), above bottom safe area)—no hamburger menu when `<= 5` top destinations exist.
2. **Dialog/Dropdown -> Bottom Sheet (`< 640px`):** Morph center modals and multi-option menus into a bottom-anchored sheet (`border-radius: 20px 20px 0 0`), `36x5px` top drag grabber (`rgba(120,120,128,0.36)`), and sticky bottom CTA.
3. **Wide Tables -> Inset Grouped Cards (`< 640px`):** Convert wide tables into stacked inset grouped lists (`12px` radius, `16px` margin, `1px` dividers) or isolate horizontal scroll inside `-webkit-overflow-scrolling: touch`.

## 3. Touch Physics, Thumb Zone & Breakpoint Matrix
1. **Hit Area & Thumb Zone:** Enforce `>= 44x44px` targets with `>= 8px` gap between adjacent controls; keep primary CTAs in the bottom thumb zone.
2. **Touch vs. Hover Parity:** Gate hover styles behind `@media (hover: hover) and (pointer: fine)`; apply `touch-action: manipulation`, `-webkit-tap-highlight-color: transparent`, and trigger-isolated `:active` scale per [`apple-motion-polish`](../apple-motion-polish/SKILL.md).
3. **4-Breakpoint Check:** Zero root horizontal overflow (never mask layout bugs with `overflow-x: hidden`) across `375px` (iPhone Mini/SE), `393–430px` (Pro/Pro Max), `768–834px` (iPad Portrait), and `1280px+` (Desktop).
