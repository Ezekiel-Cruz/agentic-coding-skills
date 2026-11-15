---
name: apple-ui
description: >-
  Apply Cupertino HIG & Liquid Glass defaults: tonal Light/Dark scales,
  whitespace/hairlines over card clutter, concentric radii, clamp() typography, Bento grids.
---

# Apple UI: Cupertino HIG & Liquid Glass Design System

*Calm, tactile, content-first interfaces with optical precision and surgical restraint.*

## 1. Surface & Color Hierarchy (Light & Dark)
1. **Surfaces Over Card Clutter:** Group content via whitespace, `1px` hairlines (`rgba(0,0,0,0.06)` light / `rgba(255,255,255,0.08)` dark), or iOS inset grouped lists (`#FFFFFF` on `#F5F5F7`)—never wrap every item in heavy bordered cards.
2. **4-Level Tonal Neutral Scale:**
   - **Light:** Canvas `#F5F5F7`, Grouped `#FFFFFF`, Inset `#EFEFF4`, Text `#1D1D1F` / `#6E6E73`.
   - **Dark:** Canvas `#000000`, Elevated `#1C1C1E` / `#2C2C2E` / `#3A3A3C`, Text `#F5F5F7` / `#86868B`.
3. **Single Semantic Accent:** One primary accent (`#0071E3` or brand accent); reserve `#FF3B30`, `#FF9500`, and `#34C759` strictly for semantic status.

## 2. Liquid Glass Restraint
1. **Floating Overlap Only:** Apply `backdrop-filter: blur(20px) saturate(180%)` (`-webkit-` prefixed) **strictly** on chrome scrolling over content (navbars, tab bars, toolbars, sheets, popovers)—never on static body cards.
2. **Specular Hairline Rim:** Pair glass with `border: 1px solid rgba(255,255,255,0.22)` (light) / `rgba(255,255,255,0.12)` (dark) and ambient shadow `0 8px 30px rgba(0,0,0,0.08)`.

## 3. Optical Geometry, Typography & Layout
1. **Concentric Radii:** `R_outer = R_inner + padding` (e.g., `20px` outer + `8px` pad -> `12px` inner).
2. **Fluid Typography:** Use `-apple-system, BlinkMacSystemFont, "SF Pro Display", "SF Pro Text", "Inter", sans-serif`; `clamp(1.5rem, 2.5vw + 1rem, 2.5rem)` display headings (`-0.025em`), `1.45–1.6` body (`<= 65ch`), and `tabular-nums` on metrics/tables.
3. **Bento Grid & Hit Targets:** `12` cols desktop -> `2` tablet -> `1` mobile (`< 640px`), `16–24px` gap; `>= 44x44px` hit areas.
