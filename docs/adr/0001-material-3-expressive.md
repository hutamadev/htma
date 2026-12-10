# 0001 — Material 3 Expressive as the design system

- **Status:** Accepted
- **Date:** 2026-08-30
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

The site is being redesigned, but with two hard constraints from the owner: the vertical layout must not change at all, and the portfolio data (photos, list, titles, URLs, repos) must not change — only the UI changes. A design system is needed that gives a new visual character without breaking the structure and content visitors already recognise.

## Decision

- Use **Material 3 Expressive** (Google) for its principles only, **not** the MUI / Material Web component libraries.
- Implementation: Tailwind CSS utility classes + M3 design tokens. All five official pillars are applied: **Color, Shape, Size, Motion, Containment**.
- The palette is generated from the seed color `#D3F36A` using `@material/material-color-utilities`, replacing the hex values previously estimated by hand.
- Tokens are exposed as CSS variables in the `@theme` block of the CSS-first Tailwind v4 setup in `src/styles/globals.css`. There is no longer a `tailwind.config.js` (it has been deleted).
- Legacy token aliases (`custom-black`, `custom-white`, `custom-white-2`, `custom-green`, `custom-blue`, `custom-shadow`, `lime`) were only a temporary bridge so the 51 legacy components kept rendering during the migration, then deleted in Session 8 (commit `948742d`). From now on only M3 role names are allowed: `surface`, `on-surface`, `surface-container-low/high/highest`, `primary`, `on-primary`, `primary-container`, `on-primary-container`, `secondary-container`, `tertiary`, `error`, `outline`, `outline-variant`.
- Specification reference: `DESIGN.md` at the repo root (15 sections).

## Consequences

- Starting from the Expressive variant rather than standard M3, because the brand is a solo developer portfolio that does want character; the main constraint remains that layout and content must stay recognisable.
- Legacy token names are now forbidden — legacy components that have not been migrated lose their styles and must be changed to M3 roles.
- The palette is no longer edited by hand; colour changes must go through the seed color and the generator, not direct hex. Tailwind is configured through CSS (`@theme`), so tokens that do not pass through that block are not registered.
