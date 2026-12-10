# GLOSSARY

> Vocabulary for this repo. Use these exact terms in issues, ADRs, code comments and test names. Where a row names a synonym to avoid, avoid it deliberately.

## Material 3 colour roles

All 30 colour variables live in the Tailwind v4 `@theme` block of `src/styles/globals.css`, generated from the seed `#D3F36A`. They switch automatically with the theme, so a `dark:` variant is normally wrong.

| Term                                                                                        | Meaning                                                                                                                      |
| ------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| `surface`, `surface-container-lowest/low/mid/high/highest`, `surface-dim`, `surface-bright` | Background elevations, lowest to highest. Cards sit on `surface-container`; the sidebar rail on `surface-container-highest`. |
| `on-surface`, `on-surface-variant`                                                          | Foreground on a surface. `-variant` is the de-emphasised text.                                                               |
| `primary`, `on-primary`, `primary-container`, `on-primary-container`                        | The brand accent. Filled buttons use `primary`; the active nav indicator uses `primary-container`.                           |
| `secondary-container`, `on-secondary-container`                                             | Lower-emphasis filled action (e.g. the Repository button).                                                                   |
| `tertiary`, `on-tertiary`, `tertiary-container`                                             | Third accent, used sparingly (the footer "brain" glyph).                                                                     |
| `error`, `error-container`, `on-error`                                                      | Failure state: invalid field, error text.                                                                                    |
| `outline`, `outline-variant`                                                                | Borders and dividers. `outline-variant` for hairlines, `outline` for field borders.                                          |
| `inverse-surface`, `inverse-on-surface`, `inverse-primary`                                  | Rare inverse pair; check call sites before adding another.                                                                   |

**Avoid:** `custom-black`, `custom-white`, `custom-white-2`, `custom-green`, `custom-blue`, `custom-shadow`, `lime`. These legacy aliases were deleted; any occurrence is drift.

## Typography scale

Tailwind text utilities named after the M3 scale: `display-{sm,md,lg}`, `headline-{sm,md,lg}`, `title-{sm,md,lg}`, `body-{sm,md,lg}`, `label-{sm,md,lg}`. Fonts bind to `--font-sans`, `--font-display`, `--font-body` — all Google Sans Flex (ADR-0002).

**Convention:** body copy is `text-body-md md:text-body-lg`. Form inputs stay fixed at `text-body-lg` (16px), because anything smaller makes iOS Safari zoom on focus.

## Components

| Term                           | Meaning                                                                                                                                                             |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **hero**                       | The top block. Still client-gated (`isClient`), unlike the rest of the home page, which renders on the server.                                                      |
| **section header (two-stage)** | The pill header on About/Skills/Portfolio/Contact: stage one activates the pill when the cursor enters the section, stage two shrinks the cursor dot into the pill. |
| **bottom sheet**               | The portfolio detail surface. Slides up from the bottom edge (ADR-0003).                                                                                            |
| **dialog**                     | The desktop (`lg`, ≥1024px) variant of that same surface: centred, two columns, 1024px (ADR-0004).                                                                  |
| **peek band / expanded**       | The sheet's two heights: `min-h-[60dvh] max-h-[65dvh]` on mobile, `max-h-[90dvh]` when expanded. A band, not a single cap — a cap alone never bound.                |
| **drag handle**                | The 48dp button at the top of the sheet. It **toggles** peek/expanded; there is no drag gesture.                                                                    |
| **scrim**                      | The backdrop layer. Here `bg-on-surface/32`, a recorded deviation from the M3 `scrim` token (ADR-0005).                                                             |
| **custom cursor**              | The 40px dot (`--cursor-size: 2.5rem`) with magnetic parallax and press feedback. Hidden on coarse pointers.                                                        |
| **morph indicator**            | The loading spinner: a canvas loop through 7 M3 shapes. Canvas, not CSS or SVG, because the morph interpolates matching points.                                     |
| **skeleton**                   | The `.skeleton` placeholder wave (`.skeleton` class in `globals.css`).                                                                                              |
| **navigation rail**            | The sidebar at `lg`. Links use the M3 active indicator.                                                                                                             |
| **FAB**                        | The scroll-to-top floating button (`src/components/ui/scroll-top.tsx`).                                                                                             |

**Avoid:** "modal" for the bottom sheet — say bottom sheet, or dialog only for the desktop variant.

## Working vocabulary

| Term                 | Meaning                                                                                                                             |
| -------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| **gate**             | The quality commands. `bun run ci` = `lint:strict` + `typechecks` + `format:check`; CI runs the same command before deploying.      |
| **preflight**        | `scripts/preflight.sh`: refuses to build while port 3000 is held or a `next-server` is alive.                                       |
| **known-unverified** | An evidence gap accepted with a stated reason. Currently: non-Chromium browsers, because only Chromium-based engines are available. |
| **lever**            | An optional optimisation deliberately not taken, recorded with its measured size (e.g. hero client-gating, Google Fonts `@import`). |
| **drift audit**      | Re-syncing documents against git and the code, because prose outlives the truth.                                                    |
| **slice**            | A vertical unit of work from the original plan. Appears only as provenance in `docs/agents/pitfalls.md`.                            |

**Avoid:** "Phase" for new work — the phase roadmap is finished. Track work as issues.
