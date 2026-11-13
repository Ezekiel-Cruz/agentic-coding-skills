---
name: apple-mobile-responsive
description: >-
  Apple iOS & iPadOS mobile-responsive layout, Dynamic Island / Home Indicator
  safe-area insets, 100dvh viewport stability, thumb-zone ergonomics, and
  adaptive navigation patterns (distilled from dickwu/apple-design-skill,
  wondelai/skills ios-hig-design, wshobson/agents ios, and Emil Kowalski's vaul).
  Activate whenever building, styling, or auditing mobile-responsive views, web
  apps, modals/sheets, or touch interactions.
---

# Apple Mobile-Responsive & iOS Safe-Area Ergonomics Skill

*Design for a 375px iPhone thumb first, respect Dynamic Island & Home Indicator safe areas, and adapt desktop modals into bottom sheets.*

## 1. iOS Viewport, Safe Areas & Input Discipline (`wshobson/agents/ios` + `ios-hig-design`)
1. **Dynamic Viewport Height (`100dvh`):** Never use `100vh` on mobile containers (clips behind iOS Safari's collapsible address bar). Always use `min-height: 100dvh` (`100svh` for fixed-chrome shells).
2. **Notch, Dynamic Island & Home Indicator Safe Areas:** Ensure `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">` is set, and pad sticky headers, bottom bars, and full-screen drawers using `env(safe-area-inset-top)` and `padding-bottom: max(16px, env(safe-area-inset-bottom))`. Background fills bleed edge-to-edge; interactive controls never sit inside safe-area insets.
3. **Zero iOS Auto-Zoom & Keyboard Ergonomics:** Enforce `font-size >= 16px` (`1rem`) on all `<input>`, `<select>`, and `<textarea>` elements on mobile so iOS Safari never triggers jarring viewport auto-zoom on focus. Pair inputs with semantic `inputmode` (`numeric`, `email`, `tel`, `search`) and `enterkeyhint`.

## 2. Adaptive Apple Navigation & Component Morphing (`dickwu/apple-design-skill` + `vaul`)
1. **Desktop Sidebar -> Mobile Bottom Tab Bar:**
   - **Desktop (`>= 1024px`) / iPad Landscape:** Translucent sidebar or top segmented toolbar.
   - **Mobile (`< 768px`):** Sticky translucent **Bottom Tab Bar** (`3–5` top-level destinations max, icon + `10–11px` label, `backdrop-filter: blur(20px) saturate(180%)`, padded above `env(safe-area-inset-bottom)`). Never hide primary navigation behind a top-left hamburger menu on mobile if `<= 5` destinations exist.
2. **Desktop Dialog -> Mobile Bottom Sheet:** Center modals and multi-option dropdowns on desktop must morph on mobile (`< 640px`) into an **iOS Bottom Sheet** anchored to the bottom edge (`border-radius: 20px 20px 0 0`), featuring a centered `36x5px` pill drag grabber (`rgba(120,120,128,0.36)`) and sticky bottom primary CTA.
3. **Wide Tables -> Inset Grouped Mobile Cards:** Never force horizontal page scroll on `< 640px`. Transform multi-column tables into stacked iOS **Inset Grouped Lists** (`border-radius: 12px`, `16px` horizontal margin, `1px` hairline dividers) or isolate horizontal scrolling inside a self-contained container with `-webkit-overflow-scrolling: touch`.

## 3. Touch Targets, Thumb Zone & Responsive Breakpoint Matrix
1. **44x44px Minimum Hit Area & Thumb Zone:** Every tappable button, icon, chip, or row action must have a `>= 44x44px` touch area with `>= 8px` gap between adjacent targets. Place primary CTAs in the bottom thumb zone (`bottom: env(safe-area-inset-bottom)`).
2. **Hover & Touch Parity:** Gate hover styles behind `@media (hover: hover) and (pointer: fine)` so touch taps never leave "stuck" hover states on iOS; use `touch-action: manipulation` and `-webkit-tap-highlight-color: transparent` with an explicit `:active` press state (`scale(0.98)`).
3. **4-Breakpoint Verification:** Every view must render with **zero horizontal overflow (`overflow-x: hidden` on root not masking layout bugs)** across `375px` (iPhone SE/Mini), `393px–430px` (iPhone 16 / Pro Max), `768px–834px` (iPad Portrait), and `1280px+` (Mac Desktop).
