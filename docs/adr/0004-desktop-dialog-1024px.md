# 0004 — Desktop dialog 1024px

- **Status:** Accepted
- **Date:** 2026-10-02
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

Following on from ADR-0003: at the `lg` breakpoint (≥1024px) the portfolio bottom sheet becomes a dialog in the middle of the screen. The M3 basic dialog specification caps the maximum width at 560dp, while the content composition here needs far more room — the 1024px dialog is a deliberate deviation approved by the owner.

## Decision

- Dialog width **1024px**, and `lg:max-w-5xl` is applied to the wrapper **and** the dialog. A 640px wrapper would clip the 1024px child because a flex item does not shrink on its own.
- Desktop grid: `lg:grid lg:grid-cols-2 lg:items-start lg:gap-6 lg:p-6`, column padding reset with `lg:p-0`; `lg:max-h-[90dvh]` is only a safety net, not a design limit.
- Three M3 spec violations (m3.material.io) fixed: title→body spacing 8px → **16dp**; action gap 12px → **8dp**; close button 44px/20px icon → **48dp target / 24dp icon**. The 48dp target applies at all breakpoints because that is the M3 minimum touch target.
- A bug that also surfaced: with the drag handle `lg:hidden`, the header row collapsed to 16px (the leftover `pt-3 pb-1`) so the absolute close button overflowed 36px into the content. Fixed with `lg:h-18` (72dp = 24 padding + 48 button) plus the `lg:top-6 lg:right-6` inset; verified with `closeBottom == contentTop`.
- Dead space removed with `lg:items-stretch`, text column `lg:flex lg:h-full lg:flex-col`, and actions `lg:mt-auto` — the M3 dialog anatomy puts actions at the bottom of the container.
- Desktop media aspect ratio **4:3** (`lg:aspect-[4/3]`, 476×357). This is the only number not taken from the M3 spec; M3 does not govern media aspect ratios and this is a composition choice approved by the owner.

## Consequences

- Final result **1024×477 (2.15:1)** with `scrollHeight == clientHeight` (zero internal scroll). The previous revision was 1024×332 (3.09:1): text column 178px vs image 268px, ~100px dead space, header only 16px.
- At wide viewports M3 actually recommends a side sheet or supporting pane rather than a 1024dp dialog in the middle — this deviation must be called out as such.
- Verification: `bun run verify:sheet`, 42 assertions in real Chromium at 390×844 and 1440×900. Reversing this decision means redoing all the spacing tuning and re-measuring the assertions.
