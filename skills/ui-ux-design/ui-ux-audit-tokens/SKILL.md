---
name: ui-ux-audit-tokens
description: >-
  Build 2-layer CSS tokens, React/compound components, client state/RSC/auth
  architecture, 4 UI states, and WCAG + dynamic a11y + mobile HIG audits.
---

# UI/UX Tokens, State Architecture & HIG Audit

*Two-layer tokens, URL/server-first state, compound components, and complete accessible UI states.*

## 1. Two-Layer Design Token System
Define tokens in `:root` and `[data-theme="dark"]` / `prefers-color-scheme: dark`—never scatter raw hex/px values:
1. **Primitives:** Base palette (`--gray-50..950`, `--blue-500`), spacing (`4/8/12/16/24/32/48px`), radii (`--radius-sm: 8px`, `md: 12px`, `lg: 20px`), and safe areas (`--safe-top`, `--safe-bottom` via `env(safe-area-inset-*, 0px)`).
2. **Semantic Tokens (Component-Only Interface):** `--bg-canvas`, `--bg-surface`, `--bg-inset`, `--bg-glass`, `--text-primary`, `--text-secondary`, `--border-hairline`, `--accent-primary`.

## 2. React Composition, Client State & Auth Architecture
1. **Primitives & Compound Composition:** Default to accessible headless primitives (Base UI, Radix, React Aria) over hand-rolled dialogs/popovers/selects; merge Tailwind classes via `cn()` on scale tokens (avoid arbitrary magic values); replace `4+` layout booleans (`isCompact`, `hideFooter`) with explicit `variant` unions or compound slots (`<Sheet><Sheet.Header/><Sheet.Body/></Sheet>`).
2. **State Ownership & Fetches:** Keep shareable filters/tabs/pagination in URL search params, async data in server cache/RSC (`Promise.all`/Suspense to avoid waterfalls) with mutation invalidation, and local/global stores only for strictly client state. Push `'use client'` boundaries down to interactive leaves, abort stale filter/search fetches (`AbortController`), and lock mutating submits (`pending` + idempotency).
3. **Client Auth Safety:** Prefer `HttpOnly` cookies (never store long-lived auth tokens in `localStorage`/`sessionStorage`) and surface explicit recovery on `401` expiry without silently losing drafts.
4. **4 UI States:** Implement **Loading** (matched skeleton), **Empty** (prompt + CTA), **Error** (inline retry), and **Populated** (`min-width: 0`, `text-overflow: ellipsis`, `tabular-nums`).

## 3. WCAG, Dynamic A11y & Mobile Audit
Report as `File:Line | Issue | Fix`:
- **Contrast & Dynamic A11y:** `>= 4.5:1` body (`>= 3:1` large/icons) in Light + Dark; `--accent-primary` `:focus-visible`; semantic landmarks (`<main>`, `<nav>`, `<dialog>`); query `modern-web-guidance` plugin (when active) for native HTML/CSS Baseline APIs; accessible names on all controls, full keyboard/arrow navigation, linked form errors (`aria-describedby`), `aria-live="polite"` on async toasts/status; focus-trap, `Escape` close, and focus-restore on dialogs/drawers.
- **Mobile Readiness:** Verify [`apple-mobile-responsive`](../apple-mobile-responsive/SKILL.md) (`100dvh`, safe areas, `>= 16px` inputs, `>= 44x44px` targets, zero `375/393px` overflow).
