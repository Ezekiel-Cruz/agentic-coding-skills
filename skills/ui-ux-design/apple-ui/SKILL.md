---
name: apple-ui
description: >-
  Default Cupertino HIG & Liquid Glass design system (when no brand system
  overrides): Light/Dark scales, blur fallbacks, bundled fonts, concentric radii, Bento grids.
---

# Apple UI: Cupertino HIG & Cross-Platform Liquid Glass

*Calm, tactile, content-first interfaces with optical precision and crisp fallbacks across macOS, iOS, Windows, and Android.*

## 1. Surface & Color Hierarchy (Light & Dark Default)
Apply as the baseline aesthetic whenever the brief does not specify another brand or OS-native system:
1. **Surfaces Over Card Clutter:** Group content via whitespace, `1px` hairlines (`rgba(0,0,0,0.06)` light / `rgba(255,255,255,0.08)` dark), or inset grouped lists (`#FFFFFF` on `#F5F5F7`)—never wrap every item in heavy bordered cards.
2. **4-Level Tonal Neutral Scale:**
   - **Light:** Canvas `#F5F5F7`, Grouped `#FFFFFF`, Inset `#EFEFF4`, Text `#1D1D1F` / `#6E6E73`.
   - **Dark:** Canvas `#000000`, Elevated `#1C1C1E` / `#2C2C2E` / `#3A3A3C`, Text `#F5F5F7` / `#86868B`.
3. **Single Semantic Accent:** One primary accent (`#0071E3` or brand accent); reserve `#FF3B30`, `#FF9500`, and `#34C759` strictly for semantic status.

## 2. Liquid Glass Restraint & Opacity Fallbacks
1. **Floating Overlap Only:** Apply `backdrop-filter: blur(20px) saturate(180%)` (`-webkit-` prefixed) **strictly** on chrome scrolling over content (navbars, tab bars, toolbars, sheets, popovers)—never on static body cards.
2. **Specular Rim & Cross-Platform Fallback:** Pair glass with `border: 1px solid rgba(255,255,255,0.22)` (light) / `rgba(255,255,255,0.12)` (dark) and shadow `0 8px 30px rgba(0,0,0,0.08)`. Provide a high-opacity fallback (`>= 0.92` alpha) under `@supports not (backdrop-filter: blur(1px))` and `@media (prefers-reduced-transparency: reduce)` so Windows (*Transparency off*) and low-tier Android stay legible and 60fps.

## 3. Optical Geometry, Cross-Platform Fonts & Layout
1. **Concentric Radii:** `R_outer = R_inner + padding` (e.g., `20px` outer + `8px` pad -> `12px` inner).
2. **Consistent Typography Across OSes:** Self-host/bundle `Inter` (`font-display: swap`) before system fallbacks (`-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif`) so Windows and Android match macOS/iOS metrics; scale display headings via `clamp(1.5rem, 2.5vw + 1rem, 2.5rem)` (`-0.025em`), `1.45–1.6` body (`<= 65ch`), and `tabular-nums` on metrics/tables.
3. **Bento Grid & Hit Targets:** `12` cols desktop -> `2` tablet -> `1` mobile (`< 640px`), `16–24px` gap; enforce `>= 44x44px` (`48x48px` touch targets on mobile for Android parity).
