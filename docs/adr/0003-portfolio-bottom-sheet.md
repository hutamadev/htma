# 0003 — Portfolio detail as a bottom sheet

- **Status:** Accepted
- **Date:** 2026-10-02
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

The portfolio detail previously appeared as a dialog in the middle of the screen. The owner asked for that view to slide up from the bottom and sit flush against the bottom edge, following the behaviour of the Material 3 bottom sheet. This change touches presentation only, not the portfolio data.

## Decision

- Implemented in `src/components/portfolio/modal-card.tsx` (together with `modal.tsx`, `modal-backdrop.tsx`, `modal-close.tsx`).
- Element: a native `<dialog open>` — deliberately **not** `showModal()`. Because of that the `static` class is **mandatory** on the dialog: the UA stylesheet gives `<dialog>` `position: absolute; inset-inline-start: 0` so it drops out of the flex flow; without `static` the sheet hangs one full height below the viewport and sticks to the left edge.
- Dismissal, an explicit owner decision: scrim click, close button, and `Escape`. Because it is not opened with `showModal()`, the browser does not handle `Escape` — `modal.tsx` wires it in manually. No drag gesture (explicit owner decision).
- Instead of the single-pointer affordance the spec asks for, a drag handle (32×4dp, `on-surface-variant`) is rendered inside an `h-12 w-12` button with `aria-expanded` and `aria-controls`, which toggles the sheet between peek and expanded instead of dragging it. At `lg` (≥1024px) the sheet becomes a two-column dialog in the middle — see ADR-0004 — so the handle gets `lg:hidden`.
- Height: the mobile peek is a band of `min-h-[60dvh] max-h-[65dvh]`; from `sm:` (640px) it becomes `min-h-0` and `max-h-[50dvh]`; expanded is `max-h-[90dvh]`. A cap alone is not enough — the longest content is ~54dvh at 390×844, so `max-h` never binds and the sheet never changes height. Scrolling inside needs `data-lenis-prevent` because Lenis intercepts wheel events.
- Expansion state lives in the Zustand `modalSlice` (`isModalExpanded` + `toggleModalExpandedHandler`) and is reset by `showModalHandler` only when opening. Two previous approaches failed: a `key` on the child cannot reset parent state, and a value-based `key` returns to the same value when the same project is reopened (which also kills the exit animation).
- Verification: `bun run verify:sheet` (42 assertions, real Chromium, 390×844 and 1440×900).

## Consequences

- Because it does not use `showModal()`, all modal behaviour (Escape, focus, dismiss) is the code's responsibility, not the browser's.
- Removing the `static` class immediately breaks the sheet's position; this is not a cosmetic detail. The sheet height depends on the `min-h`/`max-h` pair across several breakpoints, so any change to long content must be re-checked through `bun run verify:sheet`.
