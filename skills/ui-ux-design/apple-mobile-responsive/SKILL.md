---
name: apple-mobile-responsive
description: >-
  Build 375px-first iOS & Android responsive UIs: 100dvh, safe areas, >=16px
  inputs, keyboard-safe CTAs, bottom tabs/sheets with Back/Esc close, and Windows scrollbars.
---

# Cross-Platform Mobile-Responsive & Safe-Area Ergonomics

*Design for a 375px thumb first across iOS and Android, keep desktop Windows scrollbars overflow-free, and adapt overlays cleanly.*

## 1. Viewport, Safe Areas & Virtual Keyboard Parity
1. **Dynamic Height & Scrollbar Gutters:** Never use `100vh` (clips behind iOS/Android address bars) or `100vw` (causes horizontal bleed on Windows `15–17px` classic scrollbars); use `min-height: 100dvh` (`100svh` for fixed-chrome shells), `width: 100%`, and `scrollbar-gutter: stable` where centered modals open.
2. **Notch & Cutout Safe Areas:** Set `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">`; pad sticky headers, bottom bars, and drawers with `env(safe-area-inset-top)` and `padding-bottom: max(16px, env(safe-area-inset-bottom))` (backgrounds bleed edge-to-edge; controls stay clear).
3. **Zero iOS Auto-Zoom & Android Keyboard Overlap:** Keep `<input>`, `<select>`, `<textarea>` at `font-size >= 16px` (`1rem`) with `inputmode` and `enterkeyhint`. Never pin `position: fixed; bottom: 0` bars inside text-entry forms without hiding/reflowing on virtual keyboard resize (`interactive-widget=resizes-content`), preventing Android Chrome from pushing fixed CTAs over inputs.

## 2. Adaptive Navigation & Component Morphing
1. **Sidebar -> Bottom Tab Bar:** Keep sidebar/segmented toolbar at `>= 1024px`; on `< 768px`, use a sticky translucent Bottom Tab Bar (`3–5` items max, icon + `10–11px` label, Liquid Glass + fallback per [`apple-ui`](../apple-ui/SKILL.md), above bottom safe area)—no hamburger menu when `<= 5` top destinations exist.
2. **Dialog/Dropdown -> Bottom Sheet (`< 640px`):** Morph modals/menus into a bottom sheet (`border-radius: 20px 20px 0 0`), `36x5px` drag pill, sticky CTA, **plus** visible close control, `Escape`, and `popstate`/history support so **Android's Back gesture** closes the sheet instead of leaving the page.
3. **Wide Tables -> Inset Grouped Cards (`< 640px`):** Convert wide tables into stacked inset grouped lists (`12px` radius, `16px` margin, `1px` dividers) or isolate horizontal scroll inside a contained `overflow-x: auto` wrapper.

## 3. Touch Physics, Thumb Zone & Breakpoint Matrix
1. **Hit Area & Thumb Zone:** Enforce `>= 44x44px` (`48x48px` mobile for Android Material parity) with `>= 8px` gap; keep primary CTAs in the bottom thumb zone.
2. **Touch vs. Mouse Parity:** Gate hover styles behind `@media (hover: hover) and (pointer: fine)`; apply `touch-action: manipulation`, `-webkit-tap-highlight-color: transparent`, and trigger-isolated `:active` scale per [`apple-motion-polish`](../apple-motion-polish/SKILL.md).
3. **4-Breakpoint Check:** Zero root horizontal overflow (never mask layout bugs with `overflow-x: hidden`) across `375px`, `393–430px`, `768–834px`, and `1280px+` (including non-overlay Windows scrollbars).
