# 0002 — Google Sans Flex as the single typeface

- **Status:** Accepted
- **Date:** 2026-09-20
- **Deciders:** user (repo owner) + agent
- **Supersedes:** the earlier interim decision that used Inter

## Context

The old typography rested on legacy fonts that had to be dropped during the migration to Material 3 Expressive. A previous session had settled on Inter, but that decision was replaced. One variable font is needed that can carry both the display and body roles at once.

## Decision

- Delete `KataGrotesk-*.woff2` (body) and `NeutralFace*.woff2` (heading) — 6 legacy font files deleted, including one broken slicing file.
- Final typeface: **Google Sans Flex** variable font, loaded via the official Google Fonts CDN with `@import url(...)` inside `src/styles/globals.css`, covering the latin unicode range and all variable axes (`wght 100–1000`, `opsz 6–144`).
- Fallback chain: `'Google Sans Flex', 'Google Sans Text', system-ui, -apple-system, sans-serif`.
- Bound to `--font-sans`, `--font-display`, `--font-body`, and the `html, body` selector.
- `src/utils/localFont.ts` now exports `{ className: 'font-sans', variable: '--font-sans' }`; 8 components were refactored to import it as `googleSansFlex`, and no old variable names remain.

## Consequences

- The `@import` is render-blocking for about 140–180 ms (Lighthouse, Session 12) — this cost is known and deliberately left as an optimisation lever not yet taken.
- All typography now depends on a single font family from the Google CDN; a CDN failure falls back to the chain above.
- The old font variable names must not be used again — imports must go through `googleSansFlex` from `src/utils/localFont.ts`.
- The reason for not choosing self-hosting is not recorded in any source.
