---
name: apple-ui
description: >-
  Primary UI/UX design skill enforcing Apple Human Interface Guidelines (HIG),
  macOS/iOS Cupertino aesthetics, and restrained Liquid Glass surfaces (distilled
  from naplesblue/apple-design-skill, dickwu/apple-design-skill, wondelai/skills
  ios-hig-design, and anthropics/skills). Activate as the default design system
  when building, styling, or redesigning any UI, web app, or component.
---

# Apple UI: Cupertino HIG & Liquid Glass Design System

*Calm, tactile, content-first interfaces with optical precision and surgical restraint.*

## 1. Surface & Color Hierarchy (Light & Dark Adaptive)
1. **Unified Surfaces Over Card Clutter:** Group related content using whitespace, subtle `1px` hairlines (`rgba(0,0,0,0.06)` light / `rgba(255,255,255,0.08)` dark), or iOS-style inset grouped lists (`#FFFFFF` rows on `#F2F2F7`/`#F5F5F7` canvas)—never wrap every item in a heavy bordered/shadowed card.
2. **Tonal Neutral Canvas (4-Level Apple Surface Scale):**
   - **Light Mode:** Canvas `#F5F5F7`, Primary Grouped Surface `#FFFFFF`, Secondary Inset Fill `#EFEFF4`, Primary Text `#1D1D1F`, Secondary Text `#6E6E73`.
   - **Dark Mode:** Canvas `#000000`, Elevated Primary `#1C1C1E`, Elevated Secondary `#2C2C2E`, Elevated Tertiary `#3A3A3C`, Primary Text `#F5F5F7`, Secondary Text `#86868B`.
3. **Single Semantic Accent:** Use one crisp accent color (`#0071E3` Apple Blue or brand primary) for primary actions and active states; reserve `#FF3B30` (red), `#FF9500` (amber), and `#34C759` (green) strictly for semantic status.

## 2. Liquid Glass Restraint (`naplesblue/apple-design-skill`)
1. **Only Where Layers Overlap:** Apply translucent glass (`backdrop-filter: blur(20px) saturate(180%)`; `-webkit-backdrop-filter: blur(20px) saturate(180%)`) **only** on floating chrome that scrolls over content (sticky navbars, bottom tab bars, floating toolbars, sheets, popovers)—never on static body cards.
2. **Specular Hairline Rim:** Pair glass surfaces with a subtle inner/top highlight (`border: 1px solid rgba(255,255,255,0.22)` in light / `rgba(255,255,255,0.12)` in dark) and soft ambient elevation (`0 8px 30px rgba(0,0,0,0.08)`).

## 3. Optical Geometry, Typography & HIG Layout (`dickwu/apple-design-skill` + `wondelai/skills`)
1. **Concentric Corner Radii:** Nested elements must share optical curvature: `R_outer = R_inner + padding` (e.g., `20px` outer card with `8px` padding uses `12px` inner button radius).
2. **Fluid Apple Typography (`clamp()`):** Use `-apple-system, BlinkMacSystemFont, "SF Pro Display", "SF Pro Text", "Inter", sans-serif`. Scale headings fluidly across mobile/desktop (`clamp(1.5rem, 2.5vw + 1rem, 2.5rem)`), apply tight tracking (`-0.025em`) on display titles, `1.45–1.6` line-height on body copy (`max-width: 65ch`), and `font-variant-numeric: tabular-nums` on all metrics/tables.
3. **Adaptive Bento Grid & Hit Targets:** Use asymmetric Bento grids (`12`-column CSS Grid on desktop -> `2`-column on tablet -> `1`-column stack on `<640px` mobile, `16px–24px` gap). Enforce >= 44x44px hit targets on all interactive controls.
