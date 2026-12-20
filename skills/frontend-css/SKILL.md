---
name: frontend-css
description: Write or change CSS within the project's tokens and browser policy, with fallbacks for newer features. Use when writing or editing CSS.
---

## Fit the project

- Reuse the project's tokens, layout patterns and styling conventions. A small
  style fix does not call for a new palette, layout system or animation library.
- Modern color spaces suit new palettes; don't convert existing tokens to oklch
  just because you can.
- Prefer CSS over extra JavaScript when behavior and support fit. Native
  dialogs and popovers still need labels and focus handling.
- Keep a functional fallback for optional enhancements. A required interaction
  never depends on an unsupported feature.

## Check support every time

Follow the project's browser policy, not "newly available". Check MDN
compatibility data, Can I Use or the
[Web Features Explorer](https://web-platform-dx.github.io/web-features-explorer/groups/)
before relying on a feature, and gate enhancements with `@supports`.

These look standard but have partial or Chromium-only support. Treat them as
enhancements and check their current status before use:

- `if()`, `calc-size()` and `interpolate-size`
- `sibling-index()` and `sibling-count()`
- `corner-shape`
- Customizable select (`appearance: base-select`, `::picker(select)`)
- Anchored and scroll-state container queries
- Scroll buttons and markers for carousels
- Cross-document view transitions

## Stacking

- Take z-index from the project's scale, or define one, not literals like
  `9999`.
- An overlay buried by an ancestor's `transform`, `filter` or `opacity`
  (stacking context) or clipped by its `overflow` belongs in the top layer
  (`<dialog>`, `popover`) or a portal; a bigger z-index won't get it out.

## Verify

Respect reduced motion, keyboard focus, forced colors, zoom, and content that
wraps or grows. Check the affected states and viewport sizes; broaden only when
the change or a failure justifies it.
