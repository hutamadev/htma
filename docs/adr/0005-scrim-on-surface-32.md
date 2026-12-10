# 0005 — Scrim uses on-surface/32

- **Status:** Accepted
- **Date:** 2026-10-02
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

The M3 spec uses the `scrim` token (32% black) behind a modal, which means darkening the backdrop. `DESIGN.md` section 12.7 instead specifies `bg-on-surface/32`. In dark mode `on-surface` is a light colour, so the backdrop actually becomes lighter — the opposite of the spec's intent. This difference has to be decided and recorded, not left floating.

## Decision

- Keep the DESIGN value: `bg-on-surface/32`.
- Recorded as a known and accepted deviation. Behaviour is unchanged; it is revisited only if the owner asks.
- Verification of the surrounding tokens is done by `bun run verify:sheet`, which compares against the currently active theme token rather than a hardcoded hex.

## Consequences

- This is the only modal-related rule that does **not** enforce itself: no test, lint rule, or config will object if someone "fixes" it to the `scrim` token per spec — and conversely, DESIGN can be reverted to the spec without an owner decision.
- Anyone touching the scrim must read this ADR first; otherwise this deviation easily disappears without a trace.
- Reverting to `scrim` changes how the backdrop looks in dark mode (from brightening to dimming) and clashes with DESIGN 12.7 as long as DESIGN has not been revised.
