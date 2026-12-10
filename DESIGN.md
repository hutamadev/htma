# DESIGN SYSTEM — Material 3 Expressive (htma.my.id)

> **Last Updated:** 2026-09-23
> **Main Reference:** [Material 3 Expressive — Google Research](https://design.google/library/expressive-material-design-google-research)
> **Official Docs:** [m3.material.io](https://m3.material.io/)
> **Constraint:** The vertical layout REMAINS as is. Portfolio data DOES NOT change. Implementation via Tailwind CSS utility classes, NOT the MUI/Material Web library.

---

## Table of Contents

1. What Is M3 Expressive?
2. The 5 Official M3 Expressive Pillars
3. M3 Standard vs M3 Expressive
4. Color System
5. Typography
6. Shape System
7. Size & Visual Hierarchy
8. Containment
9. Motion & Animation (Motion Physics System)
10. Elevation & Surface (Tone-Based Surface Model)
11. State Layers & Interaction
12. Component Mapping — Tailwind Implementation
13. Dark Mode Strategy
14. Accessibility
15. Tailwind Config Reference
16. Loading Skeletons (M3 Expressive Placeholder)

---

## 1. What Is M3 Expressive?

M3 Expressive is the latest evolution of Material Design 3 by Google (2025). Its main focus: **building UI that evokes emotion** without sacrificing usability.

Core principles:

- **Vibrant colors** — Bolder and more expressive use of color
- **Contrasting shapes** — Contrasting and varied shapes (35 new shapes)
- **Intuitive motion** — Physics-based motion system, spring animations
- **Adaptive components** — Components that change shape on interaction (shape morphing)
- **Flexible typography** — More expressive typography, supporting variable fonts

The research behind M3 Expressive:

- 46 separate research studies
- 18,000+ participants from around the world
- Methods: eye tracking, heuristic evaluation, unmoderated usability testing, longitudinal diary studies

**Research conclusion:** Users consistently prefer expressive design (vibrant, playful) over "clean but boring" design, as long as functionality is preserved.

---

## 2. The 5 Official M3 Expressive Pillars

Based on the official documentation and research of Google Material Design 3 (`m3.material.io`), M3 Expressive is built on 5 main pillars:

1. **Vibrant Color (Dynamic Tonal Palettes):**
   - HCT (Hue, Chroma, Tone) palettes with sharper and more vivid contrast.
   - _Primary Container_ and _Secondary Container_ are used more expressively and prominently to draw visual attention instantly.

2. **Contrasting Shapes & Shape Morphing:**
   - A broad shape scale (from `rounded-none` to `rounded-full`) with larger curve angles (16px to 28px).
   - Adaptive shape transitions (_shape morphing_) when an element receives interaction (hover, focus, pressed).

3. **Intuitive Motion Physics:**
   - Replaces static time durations and bezier curves with a **Spring Physics System**.
   - Splits animation into two specifications: **Spatial Specs** (with calibrated overshoot/bounce) and **Effects Specs** (no bounce, for opacity and color).

4. **Tone-Based Containment:**
   - Groups content visually (_visual grouping_) using **Tone-based Surface Containers** (`surface-container-lowest` to `surface-container-highest`) instead of thick box-shadow shadows.
   - Google's eye-tracking data proves users find key elements 4x faster in clear containment.

5. **Flexible & Expressive Typography:**
   - Full variable font support with extreme size contrast between heading text (_Display/Headline_) and body text (_Body/Label_).

---

## 3. M3 Standard vs M3 Expressive

| Aspect               | M3 Standard             | M3 Expressive                                            |
| -------------------- | ----------------------- | -------------------------------------------------------- |
| **Color**            | Tonal palette, subtle   | Vibrant, higher emphasis, bolder primary container usage |
| **Shape**            | 5 rounded scale (XS→XL) | 35+ shapes, shape morphing on interaction                |
| **Size**             | Moderate contrast       | Extreme size contrast, CTA significantly larger          |
| **Motion**           | Standard easing curves  | Physics-based springs, shape morphing on interaction     |
| **Containment**      | Implicit grouping       | Explicit visual grouping via background/shape/border     |
| **Typography**       | Static type scale       | Flexible, variable font emphasis, optical sizing         |
| **Components**       | Static appearance       | Adaptive — changes shape on hover/press/focus            |
| **Elevation**        | Shadow-based            | Tonal surface tint + shadow hybrid                       |
| **Emotional impact** | Neutral, functional     | Intentionally emotional, "delightful"                    |
| **Usability**        | Good                    | Better — 4x faster element discovery (eye-tracking data) |

### What We Take for This Portfolio

Because this is a web portfolio (not an Android app), we take the **principles and visual language** of M3 Expressive, not the native component library implementation. Specifically:

- ✅ **Color:** Vibrant tonal palette from a seed color, primary container more prominent
- ✅ **Shape:** Larger rounded corners, shape morphing via CSS border-radius transition
- ✅ **Size:** Explicit size contrast — larger CTA, more prominent heading
- ✅ **Motion:** Spring physics via Motion/Framer Motion (already in the project)
- ✅ **Containment:** Visual grouping via background color, surface containers
- ✅ **Typography:** Variable font, expressive sizing with the M3 type scale
- ✅ **State layers:** Hover/focus/pressed overlay opacity
- ✅ **Surface tint elevation:** Tonal color shift, not pure box-shadow
- ⚠️ **Shape morphing:** Partial — CSS `border-radius` transition (not native shape morph)
- ❌ **35 new shapes (concave, cut, convex):** Skip — not practical in pure CSS

---

## 4. Color System

### 4.1 Seed Color

**Seed:** `#D3F36A` (lime green, energetic — underpins `primary-container` in light and `primary` in dark)

The official tonal palette below is generated directly using `@material/material-color-utilities` (Mathematical M3 HCT Model).

### 4.2 M3 Expressive Color Roles (Accurate Values)

#### Light Mode

| Role                          | Token                       | Hex       | Usage in Portfolio                         |
| ----------------------------- | --------------------------- | --------- | ------------------------------------------ |
| **Primary**                   | `primary`                   | `#526600` | CTA buttons, active nav links, main accent |
| **On Primary**                | `on-primary`                | `#FFFFFF` | Text/icons on top of primary               |
| **Primary Container**         | `primary-container`         | `#D0EF67` | Hero badge, highlighted name, chip bg      |
| **On Primary Container**      | `on-primary-container`      | `#171E00` | Text in primary container                  |
| **Secondary**                 | `secondary`                 | `#5B6146` | Supporting elements, subtitle              |
| **On Secondary**              | `on-secondary`              | `#FFFFFF` | Text on top of secondary                   |
| **Secondary Container**       | `secondary-container`       | `#E0E6C4` | Social button bg, secondary cards          |
| **On Secondary Container**    | `on-secondary-container`    | `#191E08` | Text in secondary container                |
| **Tertiary**                  | `tertiary`                  | `#3A665E` | Decorative accent (brain icon, etc)        |
| **Tertiary Container**        | `tertiary-container`        | `#BCECE1` | Tertiary bg elements                       |
| **On Tertiary Container**     | `on-tertiary-container`     | `#00201B` | Text in tertiary container                 |
| **Surface**                   | `surface`                   | `#FDFCFA` | Main page background                       |
| **Surface Dim**               | `surface-dim`               | `#DADBD1` | Darker surface (scroll area)               |
| **Surface Bright**            | `surface-bright`            | `#FDFCFA` | Brightest surface                          |
| **Surface Container Lowest**  | `surface-container-lowest`  | `#FFFFFF` | Brightest card background                  |
| **Surface Container Low**     | `surface-container-low`     | `#F7F6F2` | Low elevation container                    |
| **Surface Container**         | `surface-container`         | `#F1F1EC` | Default card/container bg                  |
| **Surface Container High**    | `surface-container-high`    | `#EBEBE6` | Elevated card, portfolio card hover        |
| **Surface Container Highest** | `surface-container-highest` | `#E5E5E0` | Highest elevation (nav rail bg)            |
| **On Surface**                | `on-surface`                | `#1B1C17` | Main body text                             |
| **On Surface Variant**        | `on-surface-variant`        | `#46483C` | Secondary text, subtitle, caption          |
| **Outline**                   | `outline`                   | `#76786B` | Border, divider                            |
| **Outline Variant**           | `outline-variant`           | `#C7C8B8` | Subtle border, section separator           |
| **Error**                     | `error`                     | `#BA1A1A` | Form validation error state                |
| **On Error**                  | `on-error`                  | `#FFFFFF` | Text in error                              |
| **Error Container**           | `error-container`           | `#FFDAD6` | Error bg container                         |
| **Inverse Surface**           | `inverse-surface`           | `#30312B` | Tooltip bg, snackbar                       |
| **Inverse On Surface**        | `inverse-on-surface`        | `#F3F1E9` | Text on inverse surface                    |
| **Inverse Primary**           | `inverse-primary`           | `#B4D34E` | Primary in inverse context                 |

#### Dark Mode

| Role                          | Token                       | Hex       | Usage                       |
| ----------------------------- | --------------------------- | --------- | --------------------------- |
| **Primary**                   | `primary`                   | `#B4D34E` | CTA, accent                 |
| **On Primary**                | `on-primary`                | `#293500` | Text on top of primary      |
| **Primary Container**         | `primary-container`         | `#3D4D00` | Primary container           |
| **On Primary Container**      | `on-primary-container`      | `#D0EF67` | Text in container           |
| **Secondary**                 | `secondary`                 | `#C4CAA9` | Supporting elements         |
| **On Secondary**              | `on-secondary`              | `#2D331B` | Text on top of secondary    |
| **Secondary Container**       | `secondary-container`       | `#444930` | Secondary container         |
| **On Secondary Container**    | `on-secondary-container`    | `#E0E6C4` | Text in secondary container |
| **Tertiary**                  | `tertiary`                  | `#A1D0C5` | Decorative                  |
| **Tertiary Container**        | `tertiary-container`        | `#214E46` | Tertiary container          |
| **On Tertiary Container**     | `on-tertiary-container`     | `#BCECE1` | Text in tertiary container  |
| **Surface**                   | `surface`                   | `#1B1C17` | Page background             |
| **Surface Dim**               | `surface-dim`               | `#131410` | Darker surface              |
| **Surface Bright**            | `surface-bright`            | `#3A3A35` | Bright surface in dark      |
| **Surface Container Lowest**  | `surface-container-lowest`  | `#0E0F0B` | Deepest bg                  |
| **Surface Container Low**     | `surface-container-low`     | `#1B1C17` | Low container               |
| **Surface Container**         | `surface-container`         | `#1F201B` | Default container           |
| **Surface Container High**    | `surface-container-high`    | `#2A2A25` | Elevated container          |
| **Surface Container Highest** | `surface-container-highest` | `#353530` | Highest container           |
| **On Surface**                | `on-surface`                | `#E4E3DA` | Main text                   |
| **On Surface Variant**        | `on-surface-variant`        | `#C7C8B8` | Secondary text              |
| **Outline**                   | `outline`                   | `#909283` | Border                      |
| **Outline Variant**           | `outline-variant`           | `#46483C` | Subtle border               |
| **Error**                     | `error`                     | `#FFB4AB` | Error state                 |
| **On Error**                  | `on-error`                  | `#690005` | Error text                  |
| **Error Container**           | `error-container`           | `#93000A` | Error container             |
| **Inverse Surface**           | `inverse-surface`           | `#E4E3DA` | Snackbar bg                 |
| **Inverse On Surface**        | `inverse-on-surface`        | `#30312B` | Inverse text                |
| **Inverse Primary**           | `inverse-primary`           | `#526600` | Primary in inverse          |

### 4.3 Old → New Color Mapping

Slice 1.3 already re-pointed every `custom-*` alias to the **exact same M3 values**,
so migrating to M3 roles does not change a single pixel. The left column holds the
ACTUAL values in `globals.css` while the aliases were still alive — not the values
before migration (the old table wrote `#24282C` / `#EAE9E2` / `#D3F36A`, which are
now stale).

| Old alias              | Actual value (light / dark)               | Replacement M3 role                            |
| ---------------------- | ----------------------------------------- | ---------------------------------------------- |
| `custom-black`         | `#1B1C17` / `#1B1C17`                     | `on-surface` (light) / `surface` (dark)        |
| `custom-white-2`       | `#FDFCFA` / `#1F201B`                     | `surface` (light) / `surface-container` (dark) |
| `custom-white`         | `#FFFFFF` / `#0E0F0B`                     | `surface-container-lowest`                     |
| `custom-green`         | `#D0EF67` / `#B4D34E`                     | `primary-container` (light) / `primary` (dark) |
| `custom-blue`          | `#BCECE1` / `#214E46`                     | — (zero consumers)                             |
| `color-lime`           | `#D0EF67` / `#B4D34E`                     | — (zero consumers)                             |
| `shadow-custom-shadow` | `1.95px 1.95px 2.6px rgba(0, 0, 0, 0.15)` | — (one consumer, now inline in `error.tsx`)    |

> **Status: DONE.** All aliases above have been removed from `@theme` after
> every caller was migrated to M3 roles (`not-found.tsx`, `error.tsx`,
> `navigation.tsx`, `loading-skeleton.tsx`, and the `.loader` CSS in `globals.css`).
> Do not use them again — use the M3 roles in the right column.

**Why `custom-black` needs two roles:** its value is constant `#1B1C17` in light and
dark, whereas M3 roles change per mode (`on-surface` light `#1B1C17` → dark
`#E4E3DA`). One class is not enough, so the "dark box + lime content" pattern uses
the pair `bg-on-surface text-primary-container dark:bg-primary dark:text-surface`.
This pattern is used in three places: the navbar button (12.1), the 404 button, and the
"Try again" button on the error page.

### 4.4 M3 Expressive Color Emphasis

M3 Expressive encourages **bolder** color usage than M3 standard:

- **Primary Container** is used more often and prominently (not just chip/badge)
- **Higher color contrast** between surface and container
- **Vibrant accent** on interactive elements (button, link, active icon)
- **Tonal variety** — don't only use primary, use secondary and tertiary for depth

**Implementation in the portfolio:**

- Section header hover → `bg-primary-container` (not `bg-primary/8`)
- Portfolio card → `bg-surface-container` (resting) / `bg-surface-container-high` (hover), full-bleed thumbnail on top, text below. The old bottom-bar overlay has been removed.
- Active sidebar link → `bg-primary-container text-on-primary-container rounded-full`
- Hero badge "--web developer" → `bg-primary-container text-on-primary-container`

---

## 5. Typography

### 5.1 Font Selection

M3 Expressive supports variable fonts and optical sizing.

**Decision: Full M3 Expressive — Google Sans Flex**

- Body: **Google Sans Flex** (fallback: **Google Sans Text**, the official design for M3 Expressive)
- Heading: **Google Sans Flex** (fallback: **Google Sans Text**, with weight/size/opsz variation for hierarchy)
- One font family = visual consistency, smaller bundle, optimal loading
- Has 6 full variable axes (`wght`, `wdth`, `opsz`, `slnt`, `GRAD`, `ROND`) that generic fonts do not have.
- Replaces: Kata Grotesk (body) and Neutral Face (heading) — both removed

### 5.2 M3 Expressive Type Scale

M3 Expressive extends the type scale with emphasis on **size contrast** that is greater between hierarchy levels.

| Role            | Size | Line Height | Weight | Tracking | Tailwind Class     |
| --------------- | ---- | ----------- | ------ | -------- | ------------------ |
| Display Large   | 57px | 64px        | 400    | -0.25px  | `text-display-lg`  |
| Display Medium  | 45px | 52px        | 400    | 0        | `text-display-md`  |
| Display Small   | 36px | 44px        | 400    | 0        | `text-display-sm`  |
| Headline Large  | 32px | 40px        | 400    | 0        | `text-headline-lg` |
| Headline Medium | 28px | 36px        | 400    | 0        | `text-headline-md` |
| Headline Small  | 24px | 32px        | 400    | 0        | `text-headline-sm` |
| Title Large     | 22px | 28px        | 400    | 0        | `text-title-lg`    |
| Title Medium    | 16px | 24px        | 500    | 0.15px   | `text-title-md`    |
| Title Small     | 14px | 20px        | 500    | 0.1px    | `text-title-sm`    |
| Body Large      | 16px | 24px        | 400    | 0.5px    | `text-body-lg`     |
| Body Medium     | 14px | 20px        | 400    | 0.25px   | `text-body-md`     |
| Body Small      | 12px | 16px        | 400    | 0.4px    | `text-body-sm`     |
| Label Large     | 14px | 20px        | 500    | 0.1px    | `text-label-lg`    |
| Label Medium    | 12px | 16px        | 500    | 0.5px    | `text-label-md`    |
| Label Small     | 11px | 16px        | 500    | 0.5px    | `text-label-sm`    |

### 5.3 Type Usage in the Portfolio

| Element                                 | Current                               | M3 Expressive                                                              |
| --------------------------------------- | ------------------------------------- | -------------------------------------------------------------------------- |
| Hero "hutama"                           | `text-4xl font-bold` (Neutral Face)   | `text-display-sm` or `text-display-md` (heading font)                      |
| Hero "hello, I'm"                       | `text-lg`                             | `text-title-lg`                                                            |
| Hero "--web developer"                  | `text-2xl font-thin`                  | `text-headline-sm font-normal`                                             |
| Section header ("about", "skills", etc) | `text-xl` / `text-2xl` (Neutral Face) | `text-headline-sm` (heading font)                                          |
| About body text                         | `text-sm` / `text-base`               | `text-body-lg`                                                             |
| Skill subheading ("Main", "Library")    | `text-base`                           | `text-title-md`                                                            |
| Portfolio card title                    | `text-sm font-semibold`               | `text-title-md` (16px) → `sm:text-title-lg` (22px)                         |
| Portfolio card description              | —                                     | `text-body-sm` (12px) → `sm:text-body-md` (14px) `text-on-surface-variant` |
| Footer text                             | `text-xs` / `text-base`               | `text-body-sm`                                                             |
| Contact form label                      | `text-sm font-medium`                 | `text-label-lg`                                                            |
| Navigation logo "HTMA"                  | `text-lg font-semibold`               | `text-title-md font-semibold`                                              |
| Sidebar nav links                       | `text-base`                           | `text-label-lg`                                                            |

---

## 6. Shape System

### 6.1 M3 Expressive Shape Scale

M3 Expressive introduces **35 new shapes** and expands the shape scale. For web (CSS), we focus on the rounded corner scale:

| Shape Token | Radius | Tailwind Class                          | Usage                                             |
| ----------- | ------ | --------------------------------------- | ------------------------------------------------- |
| None        | 0px    | `rounded-none`                          | Flat edges                                        |
| Extra Small | 4px    | `rounded-xs` (custom)                   | Small chips, badges                               |
| Small       | 8px    | `rounded-sm` or `rounded-lg`            | Input fields, small cards                         |
| Medium      | 12px   | `rounded-xl`                            | Buttons, medium cards                             |
| Large       | 16px   | `rounded-2xl`                           | Cards, containers                                 |
| Extra Large | 28px   | `rounded-3xl` (custom `rounded-[28px]`) | Bottom sheet top corners, dialog, prominent cards |
| Full        | 9999px | `rounded-full`                          | FAB, pills, avatar, chips                         |

### 6.2 M3 Expressive Shape Morphing (CSS Implementation)

Shape morphing = border-radius changes on interaction. CSS implementation:

```css
/* Resting state */
.card {
  border-radius: 16px; /* Large */
  transition: border-radius 300ms cubic-bezier(0.2, 0, 0, 1);
}

/* Hovered state — more rounded */
.card:hover {
  border-radius: 28px; /* Extra Large */
}

/* Pressed state — back to medium */
.card:active {
  border-radius: 12px; /* Medium */
}
```

### 6.3 Shape Usage in Portfolio

| Element                   | Current             | M3 Expressive                                                                                   |
| ------------------------- | ------------------- | ----------------------------------------------------------------------------------------------- |
| Navigation logo           | `rounded` (4px)     | `rounded-xl` (12px)                                                                             |
| Portfolio card            | `rounded` (4px)     | `rounded-[24px]`, hover: `rounded-[28px]`, active: `rounded-[16px]`                             |
| Bottom sheet (portfolio)  | `rounded-xl` (28px) | `rounded-t-xl` 28px top / 0 bottom; `lg:rounded-xl` 28px all corners when centered (Session 15) |
| Social button             | `rounded-3xl`       | `rounded-full` (pill)                                                                           |
| Skill icon container      | `rounded-sm` (2px)  | `rounded-xl` (12px)                                                                             |
| Input fields              | Border-bottom only  | `rounded-t-xs` (4px top) filled style                                                           |
| Send button               | `rounded` (4px)     | `rounded-full` (pill)                                                                           |
| Scroll-to-top             | `rounded` (4px)     | `rounded-xl` (12px)                                                                             |
| Active sidebar link       | `rounded` (4px)     | `rounded-full` (pill)                                                                           |
| Sidebar rail (desktop)    | `rounded-t-full`    | `rounded-t-[28px]` (Extra Large top)                                                            |
| Highlighted name "Hutama" | `rounded` (4px)     | `rounded-lg` (8px)                                                                              |

---

---

## 7. Size & Visual Hierarchy

### 7.1 Size Contrast Principle (M3 Expressive)

M3 Expressive uses **more extreme size contrast** between elements to make the hierarchy clearer. This differs from M3 Standard, which is more moderate.

**Key rules:**

- **CTA (Call-to-Action) must be significantly larger** than the surrounding elements — not just slightly larger
- **Main heading vs body text** — a larger gap (not a linear proportion)
- **Icon in an important context** → `text-2xl` or larger
- **Non-important elements (footer, caption)** → explicitly smaller (`text-body-sm`, `text-label-sm`)

**Google research data:** Users find the CTA button 4x faster when the button is significantly larger and uses a contrasting secondary color, versus being placed small in a toolbar.

### 7.2 Size Hierarchy in Portfolio

| Element                     | M3 Standard Size   | M3 Expressive Size                            | Reason                             |
| --------------------------- | ------------------ | --------------------------------------------- | ---------------------------------- |
| Hero name "hutama"          | `text-headline-lg` | `text-display-sm` (36px)                      | Most important element on the page |
| Section header              | `text-title-lg`    | `text-headline-sm` (24px)                     | Clear navigation hierarchy         |
| Body text                   | `text-body-md`     | `text-body-lg` (16px)                         | Readability, not the minimum       |
| Send button                 | `px-4 py-2`        | `px-8 py-3 rounded-full` (larger, pill shape) | CTA must be prominent              |
| Skill icon container        | `w-10 h-10`        | `w-12 h-12 md:w-16 md:w-16`                   | More expressive visual grid        |
| Arrow icon (section header) | `text-base`        | `text-2xl`                                    | Icon as visual anchor              |
| Footer text                 | `text-sm`          | `text-body-sm` (12px)                         | Explicit de-emphasize              |
| Nav logo "HTMA"             | `text-sm`          | `text-title-md` (16px)                        | Stronger brand presence            |

### 7.3 Responsive Size Scaling

M3 Expressive encourages sizes that adapt per breakpoint, not just linear scaling:

```
Mobile:  hero name → text-display-sm (36px)
Tablet:  hero name → text-display-md (45px)  [not the default]
Desktop: hero name → text-display-md/lg (45px-57px)
```

**Tailwind implementation:**

```html
<h1 class="text-[36px] leading-tight md:text-[45px] lg:text-[57px]">hutama</h1>
```

### 7.4 Standard Breakpoints & Responsive Typography Inventory

All breakpoints follow **Tailwind CSS v4 defaults** as-is — the project does not
define `--breakpoint-*` in `@theme`, so there are no custom breakpoints.

| Prefix | Minimum width  | CSS                       | Used in the project for                          |
| ------ | -------------- | ------------------------- | ------------------------------------------------ |
| (none) | 0              | —                         | Mobile — base value (mobile-first)               |
| `sm`   | 40rem (640px)  | `@media (width >= 40rem)` | Portfolio cards, skill icon                      |
| `md`   | 48rem (768px)  | `@media (width >= 48rem)` | Body copy, 2-column grid, navbar                 |
| `lg`   | 64rem (1024px) | `@media (width >= 64rem)` | Sidebar rail, hero (bottom sheet stays 1 column) |
| `xl`   | 80rem (1280px) | `@media (width >= 80rem)` | (not used yet)                                   |
| `2xl`  | 96rem (1536px) | `@media (width >= 96rem)` | Hero display-lg, large skill icon                |

Source: `https://tailwindcss.com/docs/responsive-design` (Tailwind v4 docs, table
"Breakpoint prefix / Minimum width"). Tailwind mobile-first: a utility without a
prefix = mobile, a prefix = that breakpoint **and above**.

**Body copy convention:** `text-body-md md:text-body-lg` (14px mobile → 16px `md:`).
Used consistently in About, Contact subtitle, GitHub Portfolio paragraphs, modal
description, and the 404 body.

**Inventory — what scales:**

| Element              | Classes                                                      | Mobile → breakpoint         |
| -------------------- | ------------------------------------------------------------ | --------------------------- |
| Hero "hello, I'm"    | `text-xs md:text-sm lg:text-title-md`                        | 12px → 14px → 16px          |
| Hero "hutama"        | `text-xl md:text-3xl lg:text-display-md 2xl:text-display-lg` | 20px → 30px → 45px → 57px   |
| Hero socials         | `text-label-lg md:text-title-sm`                             | 14px (size changes at `md`) |
| Body copy (5 places) | `text-body-md md:text-body-lg`                               | 14px → 16px                 |
| Portfolio card title | `text-title-md sm:text-title-lg`                             | 16px → 22px                 |
| Portfolio card desc  | `text-body-sm sm:text-body-md`                               | 12px → 14px                 |
| Bottom sheet title   | `text-headline-sm md:text-headline-md`                       | 24px → 28px                 |
| Bottom sheet desc    | `text-body-md md:text-body-lg`                               | 14px → 16px                 |
| Footer icon          | `text-xl md:text-2xl`                                        | 20px → 24px                 |

**Deliberately NOT scaling (with reasons):**

| Element           | Classes                          | Reason                                                                                                   |
| ----------------- | -------------------------------- | -------------------------------------------------------------------------------------------------------- |
| Section header    | `text-headline-sm` (24px)        | Spec 7.2; short text, stays on 1 line at 390px                                                           |
| Skills subheading | `text-title-md` (16px)           | More legible if it does not shrink on mobile                                                             |
| Form text input   | `text-body-lg` (16px)            | **MUST be 16px or above** — below that, iOS Safari auto-zooms when the field is focused. Do not lower it |
| Label / helper    | `text-label-lg` / `text-body-sm` | UI text, deliberately small and stable                                                                   |
| Footer text       | `text-body-sm` (12px)            | Spec 7.2 — explicit de-emphasize                                                                         |
| Nav logo "HTMA"   | `text-title-md` (16px)           | Brand presence, stable at every size                                                                     |
| Sidebar link      | `text-label-lg` (14px)           | Rail; consistent with the active indicator                                                               |

---

## 8. Containment

### 8.1 Containment Principle (M3 Expressive)

**Containment** = visual grouping — grouping related elements into a visually clear "container". This is one of the most important pillars of M3 Expressive, and one that is often overlooked.

**Why it matters (Google data):**

- Users spot key UI elements **4x faster** in designs with clear containment
- Reduces cognitive load — the brain immediately knows which elements belong to one group
- Aids navigation without having to read all the text

**How to implement containment:**

1. **Different background color** — Container with `bg-surface-container` vs page `bg-surface`
2. **Border/outline** — `border border-outline-variant` to delimit the area
3. **Shape** — Rounded corners that are consistent within one group
4. **Elevation** — Different surface levels signal different grouping
5. **Spacing** — Spacing within a group is smaller than spacing between groups

### 8.2 Containment Usage in Portfolio

| Element                      | Containment Method           | CSS Implementation                                                       |
| ---------------------------- | ---------------------------- | ------------------------------------------------------------------------ |
| Portfolio card               | Background + shape           | `bg-surface-container rounded-[24px] overflow-hidden`                    |
| Skills icon grid             | Background container         | `bg-surface-container rounded-xl p-2.5` per icon                         |
| Hero badge "--web developer" | Background + shape           | `bg-primary-container rounded-lg px-3 py-1`                              |
| Bottom sheet (portfolio)     | Elevation + shape + backdrop | `bg-surface-container-low rounded-t-xl (28px top) shadow-2xl` + scrim    |
| Contact form fields          | Filled container             | `bg-surface-container-highest rounded-t-xs border-b-2 border-outline`    |
| Active sidebar link          | Background + pill shape      | `bg-primary-container rounded-full px-4`                                 |
| Navigation bar               | Transparent (Session 6)      | `bg-transparent pointer-events-none` + logo/toggle `pointer-events-auto` |
| Highlighted name "Hutama"    | Inline containment           | `bg-primary-container rounded-lg px-2 py-0.5 inline`                     |
| Section separator            | Border containment           | `border-t border-outline-variant`                                        |

### 8.3 Spacing as a Containment Signal

Spacing (whitespace) is a powerful containment tool:

```
Within one group:  gap-2 / gap-3  (tight — "these belong together")
Between groups:    gap-8 / gap-12 (loose — "these are separate")
Section separator: py-8 / py-12   (breathing room between sections)
```

**Important:** Do not use uniform spacing across the whole page — spacing variation is a signal of hierarchy and grouping.

---

## 9. Motion & Animation (Motion Physics System)

### 9.1 M3 Expressive Motion Physics Principles

Based on the official documentation `m3.material.io/styles/motion/overview/specs` and `m3.material.io/blog/m3-expressive-motion-theming`, M3 Expressive officially moves away from the legacy static duration/easing curves to the **Motion Physics System (Spring Tokens)**.

This system splits animations into two main specifications:

1. **Spatial Animation Specs:**
   - Used to animate physical changes: position (_position_), size (_scale_), and shape (_shape morphing / border-radius_).
   - Characteristics: Uses a spring (_spring_) with **calibrated overshoot/bounce** that bounces softly into the final position.

2. **Effects Animation Specs:**
   - Used to animate purely visual attributes: color (_color_) and opacity (_opacity / alpha_).
   - Characteristics: Uses a spring **without bounce (No Bouncy)** so that no flicker or color artefacts occur.

### 9.2 Motion Velocity Tokens & Specs

| Speed (_Speed_) | Target Component                                                        | Spatial Character (Bounce)             | Effect Character (No Bounce)           |
| :-------------- | :---------------------------------------------------------------------- | :------------------------------------- | :------------------------------------- |
| **Fast**        | Small elements & micro-interactions (button press, switch, icon toggle) | `dampingRatio: 0.6`, `stiffness: 1400` | `dampingRatio: 1.0`, `stiffness: 3800` |
| **Default**     | Content components, cards (_cards_), modal dialogs, sheets              | `dampingRatio: 0.6`, `stiffness: 700`  | `dampingRatio: 1.0`, `stiffness: 1600` |
| **Slow**        | Full page transitions, full screen enter, hero entrance                 | `dampingRatio: 0.6`, `stiffness: 300`  | `dampingRatio: 1.0`, `stiffness: 800`  |

### 9.3 Motion / Framer Motion Implementation Mapping

Direct implementation into the `motion` engine (v12/v13) in Next.js:

```typescript
// M3 Expressive Official Spring Motion Specs
export const m3Motion = {
  // Spatial: position, scale, layout, border-radius (with natural overshoot)
  spatial: {
    fast: { type: 'spring', stiffness: 1400, damping: 22 },
    default: { type: 'spring', stiffness: 700, damping: 16 },
    slow: { type: 'spring', stiffness: 300, damping: 10 },
  },
  // Effects: opacity, background color (no bounce, clean settling)
  effect: {
    fast: { type: 'spring', stiffness: 3800, damping: 120 },
    default: { type: 'spring', stiffness: 1600, damping: 80 },
    slow: { type: 'spring', stiffness: 800, damping: 55 },
  },
} as const;

// CSS Transition Fallbacks (for non-JS transitions / pure CSS utilities)
export const m3Easing = {
  emphasized: 'cubic-bezier(0.2, 0, 0, 1)',
  emphasizedDecel: 'cubic-bezier(0.05, 0.7, 0.1, 1)',
  emphasizedAccel: 'cubic-bezier(0.3, 0, 0.8, 0.15)',
} as const;
```

### 9.4 Animation Usage in the Portfolio

| Element                     | Target Properties    | M3 Expressive Motion Token       | Implementation                                                                          |
| :-------------------------- | :------------------- | :------------------------------- | :-------------------------------------------------------------------------------------- |
| **Hero Title Reveal**       | y, opacity           | Spatial Default + Effect Default | `m3Motion.spatial.default` + stagger                                                    |
| **Hero Images Reveal**      | scale, opacity       | Spatial Slow + Effect Slow       | `m3Motion.spatial.slow`                                                                 |
| **Page Wrapper Enter**      | y (transform only)   | Spatial Default, **no opacity**  | `m3Motion.spatial.default` + `duration: 0.7`                                            |
| **Portfolio Card Hover**    | scale, border-radius | Spatial Fast                     | `m3Motion.spatial.fast` (hover scale & morph)                                           |
| **Bottom Sheet Open/Close** | y, opacity           | Spatial Default + Effect Default | `m3Motion.spatial.default` + **damping 53**; close = slide down (y 0→100%) + scrim fade |
| **Theme Toggle**            | rotate, scale        | Spatial Fast                     | `m3Motion.spatial.fast`                                                                 |
| **Custom Cursor**           | x, y                 | Spring (High Stiffness)          | `damping: 30, stiffness: 700` (rAF throttle)                                            |

**Important note (Slice 5.2 / Session 12):** the `PageWrapper` entrance animation **no longer
animates opacity**. `motion` writes the `initial` styles into the SSR HTML, and `opacity: 0` on
the wrapper element keeps the entire page content unpainted until hydration — mobile LCP
stalls at ~4 s. With transform-only animation the content is already painted on the first
frame (mobile `/` LCP 4.3 s → 2.7 s). Do not put `opacity: 0` back on this wrapper; if a
fade is needed, apply it to elements inside it that are not LCP candidates.

**Important note (Session 15):** the **Bottom Sheet Open/Close** row uses the
`m3Motion.spatial.default` spring with `damping: 53` (dampingRatio 1.0), **not** the sample
`damping: 16` (ratio 0.6) used by the other rows. An overshoot of ±9% on a vertical translation
pinned to the bottom edge of the viewport lifts the sheet off the bottom edge and reveals
a glimpse of the page behind it. `scale`-based animations (e.g. cards) still use the
bouncy values; only edge-anchored translation is locked down.

---

## 10. Elevation & Surface (Tone-Based Surface Model)

### 10.1 Official Shift: Tone-Based Surfaces vs Legacy Elevation

Based on the official documentation `m3.material.io/blog/tone-based-surface-color-m3`:

> _"Tone-based surface color roles have replaced the previous 'surfaces at +1 to +5 elevation' approach. The new color roles are not tied to elevation, and offer more flexibility and support for containment."_

M3 Expressive removes the dependency on numeric elevation opacity layers (+1 to +5) as well as thick box-shadow. Container and visual grouping are fully controlled by **5 Surface Container Color Roles**:

| M3 Token Role                 | Tailwind Token                 | Characteristics & Role                        | Usage in the Portfolio                             |
| :---------------------------- | :----------------------------- | :-------------------------------------------- | :------------------------------------------------- |
| **Surface**                   | `bg-surface`                   | Base page canvas (primary background)         | Body background, header container                  |
| **Surface Container Lowest**  | `bg-surface-container-lowest`  | Lowest contrast / purest surface              | High-contrast area in light mode (e.g. inner card) |
| **Surface Container Low**     | `bg-surface-container-low`     | Subtle grouping without distraction           | Skill icon resting container                       |
| **Surface Container**         | `bg-surface-container`         | **Default container** for isolated components | Portfolio card resting state, about card           |
| **Surface Container High**    | `bg-surface-container-high`    | Container with a higher hierarchy             | Portfolio card hover state                         |
| **Surface Container Highest** | `bg-surface-container-highest` | Highest surface hierarchy                     | Sidebar Navigation Rail, Filled Input background   |

### 10.2 Shadow Role in M3 Expressive

- **Surface shift as the primary foundation:** Depth differences and grouping are achieved 90% through the `surface-container` token shift.
- **Shadow purely as a floating accent:** Box-shadow (`shadow-md`, `shadow-xl`) is ONLY used when an element genuinely floats above other content (_overlapping scrim_), such as the **Bottom Sheet**, the **Floating Action Button (FAB)**, or when a card is actively hovered.

### 10.3 Surface Mapping in the Portfolio

| Element              | Resting State                  | Hover / Active State        | Shadow Accent                                        |
| :------------------- | :----------------------------- | :-------------------------- | :--------------------------------------------------- |
| **Page Background**  | `bg-surface`                   | —                           | None                                                 |
| **Navigation Bar**   | `bg-transparent` (Session 6)   | —                           | None (logo & toggle have their own solid background) |
| **Portfolio Cards**  | `bg-surface-container`         | `bg-surface-container-high` | Resting: `none`, Hover: `shadow-lg`                  |
| **Bottom Sheet**     | `bg-surface-container-low`     | —                           | `shadow-2xl` + Scrim `bg-on-surface/32`              |
| **Sidebar Rail**     | `bg-surface-container-highest` | —                           | None (Slice 3.5)                                     |
| **Skill Containers** | `bg-surface-container-low`     | `bg-surface-container`      | Resting: `none`, Hover: subtle scale                 |
| **Gradient Masks**   | `bg-surface`                   | —                           | None (fade gradient)                                 |

---

## 11. State Layers & Interaction

### 11.1 M3 Expressive State Layer Opacity

State layers = a semi-transparent overlay on top of an element during interaction:

| State             | Overlay Opacity | CSS Implementation                              |
| ----------------- | --------------- | ----------------------------------------------- |
| Enabled (default) | 0%              | —                                               |
| Hovered           | 8%              | `hover:bg-primary/8` or `hover:bg-on-surface/8` |
| Focused           | 10%             | `focus-visible:bg-primary/10`                   |
| Pressed           | 10%             | `active:bg-primary/10`                          |
| Dragged           | 16%             | `bg-primary/16`                                 |
| Disabled          | —               | `opacity-38` (38% total opacity, M3 standard)   |

### 11.2 State Layer Implementation Strategy

For Tailwind, state layers are implemented via a pseudo-element or bg opacity:

```html
<!-- Approach 1: Background opacity (simpel, recommended) -->
<button
  class="bg-primary text-on-primary hover:bg-primary/92 focus-visible:bg-primary/90 active:bg-primary/90"
>
  Send
</button>

<!-- Approach 2: Relative pseudo for complex shapes -->
<div class="relative overflow-hidden">
  <div
    class="absolute inset-0 bg-on-surface/0 transition-colors hover:bg-on-surface/8 active:bg-on-surface/10"
  />
  <!-- content -->
</div>
```

### 11.3 Disabled State (M3 Expressive)

```
Disabled container: bg-on-surface/12
Disabled content: text-on-surface/38
```

Tailwind:

```html
<button
  disabled
  class="cursor-not-allowed bg-on-surface/[0.12] text-on-surface/[0.38]"
>
  Send
</button>
```

---

## 12. Component Mapping — Tailwind Implementation

Implementation detail of every portfolio component using M3 Expressive + Tailwind CSS.

### 12.1 Navigation Bar

```
Container: bg-transparent + pointer-events-none (Session 6)
  Content scrolls through from the very top; logo & toggle wrapped in pointer-events-auto
Logo box: bg-on-surface text-primary-container (light) / dark:bg-primary dark:text-surface
  rounded-xl px-3 py-1.5 text-title-md font-semibold
Theme toggle: MdLightMode / MdDarkMode
  h-10 w-10 rounded-full bg-surface-container-high text-on-surface shadow-sm
  hover: bg-surface-container-highest
  focus-visible: outline-2 outline-primary
  aria-label: "Switch to light/dark mode"
```

### 12.2 Hero Section

```
Title "hello, I'm": text-title-lg text-on-surface / dark:text-primary
Name "hutama": text-display-sm font-bold text-on-surface / dark:text-primary (heading font)
Badge "--web developer" (M3 Assist Chip):
  Container: bg-primary-container text-on-primary-container rounded-lg px-3 py-1 text-label-md
Social button (M3 Filled Tonal Button):
  Container: bg-secondary-container text-on-secondary-container rounded-full px-6 py-3
  State layer: hover:bg-secondary-container/92 active:scale-95 transition-all
SVG illustrations: text-on-surface / dark:text-primary
Grid: lg:col-start-1 lg:col-end-5 (4 columns, Session 6 — previously started at column 2)
```

### 12.3 Section Headers (About, Skills, Portfolio, Contact)

Uses a two-stage interaction system (_Two-Stage Section Interaction_):

1. **Stage 1 — Cursor Enters the Section Area (_Section Context Activation_):**
   - As soon as the mouse cursor enters the section area (About, Skills, or Portfolio), the section title container activates automatically:
     - The background lights up to `bg-primary-container text-on-primary-container`.
     - The arrow icon rotates `-rotate-45`.
   - **The custom dot cursor REMAINS PRESENT and floats freely** above the section content (`opacity: 1, scale: 1`).

2. **Stage 2 — Cursor Enters the Title Pill Directly (_Header Direct Hover & Absorption_):**
   - When the cursor is aimed exactly at the section title pill (`.section-header`):
     - The dot cursor **shrinks smoothly & fluidly (_smooth fluid shrink_)** into the pill (`scale: 1 → 0` together with `opacity: 1 → 0`).
     - The section title responds with an elastic magnetic shift (_Magnetic Parallax_ `translate(var(--parallax-x), var(--parallax-y))` max 3.5px) and a _subtle spring lift_ (`scale-[1.03]`).

```
Container (Interactive Magnetic Pill):
  flex items-center gap-x-2 px-3 py-1.5 rounded-xl cursor-pointer w-fit origin-left ml-1 sm:ml-1.5
  transition: all 300ms cubic-bezier(0.2, 0, 0, 1)
  section-hover: bg-primary-container text-on-primary-container
  direct-hover: scale-[1.03] + magnetic translate + cursor smooth shrink
Arrow icon:
  text-primary text-2xl transition-transform duration-300
  section-hover / direct-hover: -rotate-45 text-on-primary-container
Title text:
  text-headline-sm font-medium text-on-surface transition-colors duration-300
  section-hover / direct-hover: text-on-primary-container
  dark default: text-primary
```

### 12.4 About Section

```
Separator: border-outline-variant
Body text: text-body-md md:text-body-lg text-on-surface leading-relaxed
  dark: text-on-surface (auto via dark mode palette)
Name "Hutama": font-semibold text-on-surface (natural inline, no background colour)
```

### 12.5 Skills Section

```
Separator: border-outline-variant
Subheading: text-title-md text-on-surface-variant
Icon container (M3 Surface Container Low):
  bg-surface-container-low rounded-xl p-2.5
  hover: bg-surface-container scale-105 transition-all duration-200
  Tailwind: flex items-center justify-center w-12 md:w-16 2xl:w-[4.5rem]
```

### 12.6 Portfolio Cards (M3 Filled Card — following the design reference)

The values below are measured from the card reference (light & dark) and validated at runtime:

```
Card container (M3 Filled Card):
  bg-surface-container rounded-[24px] overflow-hidden h-full
  motion: m3Motion.spatial.fast (scale & shape morphing)
  hover: rounded-[28px] bg-surface-container-high shadow-lg
  active: rounded-[16px] scale-[0.98]

Anatomy (thumbnail on top → text below):
  Thumbnail: rounded-[inherit] (24px), aspect-[16/9], object-cover
  Content block: p-6 (padding 24px) + text-left
    (the UA default text-align:center MUST be overridden with text-left)
    Title:  text-title-md font-medium text-on-surface sm:text-title-lg
    Desc:   mt-2 text-body-sm text-on-surface-variant sm:text-body-md
    (Below 640px the card is only ~197px wide with ~149px of inner content
     — a 22px title forces heavy wrapping, so it drops to Title Medium 16px
     and the desc to Body Small 12px. From `sm:` (640px) up the card is >= 366px,
     and both return to the DESIGN sizes of 22px / 14px.)

Grid:
  ul: grid-cols-1 md:grid-cols-2, gap-4
  li: auto rows (row height follows content — no squeezed cards)
  card index 0: md:col-span-2 (featured, wider)
  All cards: consistent 16:9 image ratio

Interaksi kursor:
  Kursor dot menyusut fluid ke dalam card (scale 1→0, opacity 1→0)
  Magnetic parallax via .magnetic-item + button (maks 3.5px)
  Card menyala bg-surface-container-high sebagai penanda kursor masuk

Dark mode: bg-surface-container (#1F201B), desc text-on-surface-variant (#C7C8B8)
GitHub paragraph: text-center text-body-md text-on-surface-variant md:flex-row md:text-body-lg
GitHub link: text-primary underline (ukuran mengikuti paragraf induk)
```

### 12.7 Portfolio Bottom Sheet (M3 Modal Bottom Sheet)

Session 15: the portfolio modal changed from a centered dialog (all sizes) into a **bottom
sheet** attached to the bottom edge of the viewport, **except on desktop (`lg`, ≥1024px)** which
returns to a **centered** dialog with all four corners rounded. The spec refers to the official
M3 documentation — [m3.material.io/components/bottom-sheets/specs](https://m3.material.io/components/bottom-sheets/specs):

| Item                   | Official M3 spec                                             | Project implementation                                                       |
| :--------------------- | :----------------------------------------------------------- | :--------------------------------------------------------------------------- |
| Top corners            | 28dp (Extra Large)                                           | `rounded-t-xl` (28px)                                                        |
| Bottom corners         | 0dp                                                          | `lg:rounded-xl` (28px all corners on desktop)                                |
| Container              | `surface-container-low`                                      | `bg-surface-container-low`                                                   |
| Drag handle            | 32×4dp, `on-surface-variant`, ≥48dp hit target, padding 22dp | `h-1 w-8 rounded-full bg-on-surface-variant` inside `h-12 w-12`              |
| Scrim                  | token `scrim`                                                | `bg-on-surface/32` (old DESIGN spec, see note)                               |
| Max width              | 640dp                                                        | `max-w-[640px]`                                                              |
| >640dp                 | top & side margin min 56dp                                   | `sm:px-14` — 56px sides, **0px bottom** (deliberate deviation)               |
| ≥1024px (`lg`)         | — (M3 has no centered variant)                               | **centered** dialog, **1024px** width, **2 columns**, height follows content |
| ≤640dp                 | edge-to-edge, 0 side margin                                  | no padding (default)                                                         |
| Initial height (modal) | cap 50% screen height                                        | **60–65dvh band** on mobile, cap 50dvh ≥640px, **content at `lg`**           |
| Maximum height         | can be fully expanded + internal scroll                      | `max-h-[90dvh]` (safety net when content is long)                            |

```
Wrapper positioning:
  section  fixed inset-0 z-[1300] flex items-end justify-center lg:items-center
           sm:px-14                      (56dp sides only above 640px; bottom 0)
  motion.div  max-w-[640px] lg:max-w-5xl flex justify-center

Sheet container (native <dialog> — still <dialog open inert> + aria-label):
  static m-0 flex w-full max-w-[640px] lg:max-w-5xl flex-col overflow-hidden
  rounded-t-xl lg:rounded-xl border-0 bg-surface-container-low p-0
  min-h-[60dvh] sm:min-h-0
  peek   max-h-[65dvh] sm:max-h-[50dvh] lg:max-h-[90dvh]   (content, not a cap)
  expand max-h-[90dvh]
  shadow-2xl
  enter: y 100% → 0 + opacity 0 → 1   (m3Motion.spatial.default, damping 53)
  exit : y 0 → 100% + opacity 1 → 0   (slide down, reverse of enter)

Content — 2-column grid from lg (single column below):
  div  min-h-0 overflow-y-auto overscroll-contain
       lg:grid lg:grid-cols-2 lg:items-stretch lg:gap-6 lg:p-6
  Column 1: thumbnail 16/9 (lg: 4/3 = `lg:aspect-[4/3]`) — padding px-4 sm:px-6 lg:p-0
  Column 2: title + description + buttons — lg:flex lg:h-full lg:flex-col
           (padding px-4 pt-5 pb-6 sm:px-6 lg:p-0)
  Title → description : mt-2 lg:mt-4   (M3 16dp)
  Description → buttons: mt-6           (M3 24dp)
  Buttons           : lg:mt-auto → pinned to the bottom of the column (M3 dialog anatomy)

Drag handle + close button (one row, shrink-0):
  div  relative flex items-center justify-center pt-3 pb-1
       lg:h-18 lg:pt-6 lg:pb-0        (72dp = 24dp padding + 48dp button)
  button  h-12 w-12 rounded-full, aria-expanded + aria-controls, lg:hidden
          hover:bg-on-surface/8  → berisi span h-1 w-8 rounded-full bg-on-surface-variant
  ModalClose  absolute top-3 right-3 lg:top-6 lg:right-6 h-12 w-12 rounded-full
              bg-surface-container-highest hover:bg-on-surface/8, ikon w-6 (24dp)

Isi (scroll container):
  div  id=portfolio-sheet-content, min-h-0 overflow-y-auto overscroll-contain
       data-lenis-prevent
  Thumbnail  16/9, rounded-lg, padding px-4 sm:px-6
  Title      text-headline-sm md:text-headline-md uppercase text-on-surface
  Desc       mt-2 text-body-md text-on-surface-variant md:text-body-lg
  Buttons    Demo bg-primary / Repository bg-secondary-container, rounded-full
```

**Centering on desktop (`lg`) + exit animation (Session 15, continuation 2).** User request:

- **≥1024px → centered dialog, 1024px width, 2 columns, height follows content.** `lg:items-center`
  on the wrapper; all four corners become rounded because it no longer touches the edge
  (`lg:rounded-xl` overrides `rounded-t-xl` for the top corners). The top/bottom gap comes
  automatically from centering, not from padding. `lg` (1024) was chosen as the desktop boundary
  because it is the breakpoint that already separates the desktop layout in this project; tablet
  (768) stays a bottom sheet. Measured at 1440×900: `1024×332`, `left=208`, `top=284`,
  `scrollHeight == clientHeight` (**zero scroll**); two columns `476px 476px`.
- **On desktop the peek cap is removed** (`lg:max-h-[90dvh]`) so the height follows the content —
  the 50dvh cap was what used to force scrolling. `max-h-[90dvh]` stays as a safety net: a very
  long description is still clipped and scrolled internally rather than leaving the screen.
- **The drag handle/expand button is hidden on desktop** (`lg:hidden` on the handle button):
  with 2 columns the content always fits, so the button has no function. The row still exists
  in the layout so the close button (absolute within that row) still has a place — no overlap
  with the title/image.
- **Slide-down exit animation.** `animate` already had a `closed: { y: '100%', opacity: 0 }`
  variant, but it was never visible because `key` on `<ModalCard>` included `isModalShow`:
  as soon as the sheet closed, the key changed → the component **remounted** → the exit variant
  was skipped and the sheet vanished abruptly. The key is now only `portfolioData.id` (resets
  scroll when switching project), and the height state moved to the store (`isModalExpanded` +
  `toggleModalExpandedHandler`). Reason for moving to the store: `showModalHandler` is the only
  open/close path, so the reset can be done **in the event that causes the change** — and only
  when _opening_, because shrinking the sheet while closing would change the size mid-exit-animation.

**M3 dialog spec conformance (Session 15, continuation 3).** The numbers below were verified from
computed style in the browser (`[FACT]`, 1440×900), not just from the code:

| Property                | M3 spec ([dialogs/specs](https://m3.material.io/components/dialogs/specs)) | Project                 | Status       |
| :---------------------- | :------------------------------------------------------------------------- | :---------------------- | :----------- |
| Container padding       | 24dp                                                                       | 24px (`lg:p-6`)         | ✅           |
| Title → body            | 16dp                                                                       | 16px (`lg:mt-4`)        | ✅ fixed     |
| Body → actions          | 24dp                                                                       | 24px (`mt-6`)           | ✅           |
| Gap between actions     | 8dp                                                                        | 8px (`gap-x-2`)         | ✅ fixed     |
| Icon button             | 48dp target, 24dp icon                                                     | 48px, 24px icon         | ✅ fixed     |
| Corner                  | 28dp                                                                       | 28px                    | ✅           |
| Actions below container | basic dialog anatomy                                                       | `lg:mt-auto`            | ✅           |
| Desktop media aspect    | — (not specified by M3)                                                    | 4:3 (`lg:aspect-[4/3]`) | composition  |
| Max width               | **560dp**                                                                  | **1024px**              | ⚠️ deviation |

- **Two real violations** that only surfaced after measuring: `title → body` was only **8px**
  (spec 16dp) and the gap between actions **12px** (spec 8dp); plus the close button 44px with a
  20px icon (spec 48dp/24dp). All are fixed, including on mobile/tablet for the 48dp touch target.
- **Header bug (real, from measurement):** when the handle is `lg:hidden`, the header row collapses
  to **16px** (only the leftover `pt-3 pb-1`), so the close button with `absolute top-3`
  **overflows 36px** into the content area. Fix: explicit height `lg:h-18` (72dp) + inset
  `lg:top-6 lg:right-6`. Measured now: header 72dp, `closeBottom = contentTop` (zero overlap).
- **Dead space in the text column:** the text column is only 178px while the image is 357px →
  ~179px empty below the button. Fix: `lg:items-stretch` grid + `lg:flex lg:h-full lg:flex-col`
  column + `lg:mt-auto` button. Measured: title `top=307.5` = image `top=307.5`, button ends
  `664.5` = column ends `664.5`.
- Desktop result: **1024×477** (ratio **2.15:1**, previously 1024×332 = 3.09:1), image
  **476×357** (4:3), `scrollHeight == clientHeight` (zero scroll).
- **Max width deviation** is recorded deliberately: the M3 basic dialog is capped at 560dp, and on
  wide screens M3 would use a side sheet / supporting pane instead of a 1024dp dialog. This is the
  user's choice and has been agreed; all other spacing/shape/type still follow the spec.

**Peek height & bottom margin deviation (Session 15, continuation).** Two adjustments at the user's request:

- **Mobile 60–65dvh.** A cap alone is not enough: the longest content is only ~54dvh at 390×844,
  so `max-h` never binds and the sheet stays short. `min-h-[60dvh]` was added so the sheet really
  lands in the 60–65dvh band. `min-h` must also survive in the expanded state — otherwise
  expanding short content would actually **shrink** the sheet.
- **≥640px: 0 bottom margin.** The M3 spec asks for a bottom margin of min 56dp; here it is
  deliberately zeroed (the sheet sticks to the bottom edge) at the user's request. The 56dp side
  margin stays.
- At ≥640px the 50dvh cap **binds** (the tablet content is ~600px > 512px), so the expand button
  is useful there. On mobile the content already fits, so expand does not change the height —
  that is an accepted consequence, not a bug.

**`dvh` measurement note:** in Chrome mobile emulation, `dvh` is computed from the _small viewport_
(844) while `innerHeight` reports 870, so assertions based on `innerHeight` are off by ~3%.
`scripts/portfolio-sheet-e2e.ts` therefore measures `100dvh` directly.

**IMPORTANT — `static` is load-bearing.** The UA stylesheet gives `<dialog>`
`position: absolute; inset-inline-start: 0`. With that the dialog leaves the flex flow,
so `items-end`/`justify-center` do not apply: the sheet hangs one full height below the
viewport and sticks to the left instead of centering. As a flex item (position static), its
position is determined by the ancestor. This bug once escaped to runtime and was caught by the
assertion `dialog participates in the flex layout (position static)`.

**Height toggle:** the M3 spec requires a single-pointer control when a sheet has more than one
preset height without a drag gesture. Because this sheet deliberately has no drag gesture, the
drag handle itself is the button (`aria-expanded`, `aria-controls` to the content container).

**Reset to peek:** the height state lives in the store (`isModalExpanded` +
`toggleModalExpandedHandler`) and is reset by `showModalHandler` **on open**. This replaces two
approaches that both failed: (a) `key` on the child does not reset parent state, (b) a value-based
key (`id-isModalShow`) is also wrong because the value becomes the same again when the same
project is reopened — and it actually killed the exit animation (see above).

**Dismiss:** scrim tap, close button, and `Escape` (keydown listener; `<dialog open>` is not
`showModal()` so Esc is not automatic).

**Scrim note (unchanged):** DESIGN specifies `bg-on-surface/32`. The M3 spec uses the `scrim`
token (black, 32%), which **dims** the backdrop; `on-surface/32` instead lightens the backdrop in
dark mode. The current behaviour is kept per DESIGN.

Verification: `bun run verify:sheet` — 42 assertions (mobile/tablet/desktop geometry, shape,
active token colors, peek/expand, slide-down exit animation, 2 columns without scroll on desktop,
**M3 numbers: 4:3 aspect, title→body 16dp, action gap 8dp, close button 48dp/24dp icon,
72dp header without overlap**, three dismiss paths) in real Chromium.

### 12.8 Sidebar / Navigation Rail (M3 Navigation Rail)

The values below are already applied in Slice 3.5:

```
Rail container (desktop, lg:):
  bg-surface-container-highest (light #E5E5E0, dark #353530)
  rounded-t-[28px] (M3 Extra Large top shape)
Active link (M3 Active Indicator):
  bg-primary-container text-on-primary-container rounded-full px-4 py-1.5
Inactive link:
  text-on-surface-variant hover:bg-on-surface/8 rounded-full
Link typography: text-label-lg, rotate-90, transition-colors duration-200
Scroll-to-top FAB (M3 Small FAB):
  bg-primary-container text-on-primary-container rounded-xl p-2
  hover: -translate-y-1 shadow-md
  focus-visible: outline-2 outline-primary
  aria-label: "Scroll back to top"
  data-no-magnetic (opt-out magnetic parallax — see the note below)
```

**Cascade note (important):** the magnetic parallax rule in `globals.css` is unlayered CSS, so it
always wins over Tailwind `translate-*` utilities in `@layer utilities`. Elements that need their
own `translate` must use the `data-no-magnetic` opt-out attribute, and the magnetic selector uses
`:not([data-no-magnetic])`. The scroll-top FAB uses this mechanism for its `translate-y-[999px]`
slide-out.

### 12.9 Footer

```
Text: text-body-sm text-on-surface-variant (light #46483C, dark #C7C8B8)
Brain icon: text-tertiary (light #3A665E, dark #A1D0C5)
Separator: NOT added — Portfolio already uses border-b border-outline-variant
```

### 12.10 Contact Form (M3 Filled Text Fields & Filled Button)

**Loading (Session 13):** `ContactForm` is loaded via `next/dynamic(..., { ssr: false })` from
`src/modules/contact-page/contact-form-lazy.tsx`. The reason is measured: zod + react-hook-form +
emailjs form a 113.4 KiB chunk that, when imported statically, always joins the critical path and
held mobile `/contact` at **88** (target 90). After splitting: First Load 311 → 202 kB, mobile
median **92**. The placeholder uses `LoadingSkeleton` with geometry from **DOM measurement** — field
**58 px** (`h-[3.625rem]`), textarea **161 px** (`h-[10.0625rem]`), button **45 px**
(`h-[2.8125rem]`), gap 16 px, total 370 px at `md` and above — so swapping placeholder → form
produces no CLS. Changing the field heights without updating this placeholder will introduce
layout shift.

```
Subtitle (above the form): text-center text-body-md text-on-surface-variant md:text-body-lg

Filled Text Field:
  Container: bg-surface-container-highest rounded-t-xs border-b-2 border-outline p-3
    focus-within: border-b-primary
  Label: text-label-lg text-on-surface-variant
    focus-within: text-primary text-label-sm (float up)
  Input text: text-body-lg text-on-surface bg-transparent outline-none

Send Button (M3 Filled Button):
  bg-primary text-on-primary rounded-full px-8 py-3 font-medium text-label-lg
  hover: shadow-md bg-primary/92 active:scale-95 transition-all
  disabled: bg-on-surface/[0.12] text-on-surface/[0.38] cursor-not-allowed
  loading: spinner inside button

Error State:
  Container border: border-b-error
  Label: text-error
  Helper text: text-body-sm text-error
```

### 12.11 Custom Cursor (Robbie Tilton Model + M3 Expressive Adaptation)

Adopts the cursor interaction model from `robbietilton.com/more-info`, combined with the Material 3 Expressive color palette and token system:

1. **Native Cursor Suppression:**
   - On devices with a precise pointer/mouse (`@media (pointer: fine)`), the OS/laptop default cursor is removed globally:
     ```css
     @media (pointer: fine) {
       *,
       html,
       body {
         cursor: none !important;
       }
     }
     ```
   - Only the custom web cursor is visible on screen.
   - On touch screens / mobile (`pointer: coarse`), the custom cursor is disabled (`display: none`), preserving natural touch interaction.

2. **Visual & Styling (Fixed Color Palette):**
   - Dot circle: `bg-surface` / `bg-primary` with a `mix-blend-difference` effect (preserving the palette and theme contrast currently in use).
   - Resting dimensions: `40x40px` via the `--cursor-size: 2.5rem` token (matched to the theme toggle button), `rounded-full fixed z-[1350] pointer-events-none`. The centering offset is read from the cursor element's `offsetWidth` so the size only needs to change in one place.
   - Press feedback (_pressing_): gently shrinks to `scale(0.85)` / 34px while the pointer is pressed (`mousedown`).

3. **Interactive Element Interaction (Smooth Fluid Shrink & Component Response):**
   - When the cursor is aimed at a hoverable element (section title pill, button, link, portfolio card, skill card, chip):
     - **The dot cursor shrinks fluidly (_Smooth Fluid Shrink_):** the dot cursor does not merely become transparent, it shrinks gently from full scale to zero (`scale: 1 → 0` blended with `opacity: 1 → 0`) using M3 spring physics (`stiffness: 350, damping: 26`). The visual effect: the dot cursor condenses and is absorbed smoothly into the component's physical body.
     - **The component lights up as a marker that the cursor has merged inside it:** the hovered element shows a real visual indicator:
       - _Active container:_ lights up with `bg-primary-container` (on section titles, chips, and links) or an elevated surface (`bg-surface-container-high` on cards).
       - _Elastic magnetic shift (*Magnetic Parallax*):_ the component shifts gracefully following pointer movement (`translate(var(--parallax-x), var(--parallax-y))` max 3–4px).
       - _Subtle spring lift:_ expands slightly (`scale: 1.03 - 1.04`) giving tactile feedback that the cursor is inside.
   - When the pointer leaves the element (`mouseleave`), the dot cursor expands back smoothly from the exit point (`scale: 0 → 1, opacity: 0 → 1`), and the component relaxes back to its neutral position via M3 spring physics.
   - Cursor tracking: `useCursorPosition` based on `pointermove` + `mousemove` + `requestAnimationFrame`, zero-lag.
   - Element magnetic transition: independent CSS `translate` 350ms M3 Emphasized (`cubic-bezier(0.2, 0, 0, 1)`).

### 12.12 Gradient Masks

```
Bottom mask (the only one left — Session 6):
  bg-surface fixed z-[1050] h-[8%]
  mask-image: linear-gradient(to top, #000 0%, transparent 100%)
  dark: bg-surface (auto via dark mode palette)

Top mask: REMOVED in Session 6 — the header was made transparent so content
  is visible scrolling from the very top of the viewport, with no solid layer over it.
```

---

## 13. Dark Mode Strategy

### 13.1 M3 Expressive Dark Mode

M3 Expressive dark mode differs from standard dark mode:

- **Surface** becomes very dark (`#12140E`) but NOT pure black
- **Primary** becomes a lighter shade (`#9DD835`) — more vibrant than light mode
- **Contrast stays high** — WCAG AA minimum (4.5:1 for normal text)
- **Surface containers** have a subtle gradation (Level 0→4)

### 13.2 Implementation via Tailwind `dark:` Prefix

Since the project already uses `next-themes` with `attribute="class"` and `darkMode: 'class'` in Tailwind, only the color mapping is left:

```html
<!-- Contoh button -->
<button class="bg-primary text-on-primary dark:bg-primary dark:text-on-primary">
  <!-- primary DIFFERS between light (#3E6A00) and dark (#9DD835) -->
  <!-- handled via CSS variables in the Tailwind config -->
</button>
```

### 13.3 CSS Variable Approach (Recommended)

To avoid duplicating the `dark:` prefix on every element, use CSS variables:

```css
:root {
  --color-primary: #3e6a00;
  --color-on-primary: #ffffff;
  --color-surface: #f9faf0;
  --color-on-surface: #1a1c17;
  /* ... all roles ... */
}

.dark {
  --color-primary: #9dd835;
  --color-on-primary: #1d3700;
  --color-surface: #12140e;
  --color-on-surface: #e1e3d9;
  /* ... all roles ... */
}
```

Tailwind config:

```javascript
colors: {
  primary: 'var(--color-primary)',
  'on-primary': 'var(--color-on-primary)',
  surface: 'var(--color-surface)',
  'on-surface': 'var(--color-on-surface)',
  // ... all roles ...
}
```

Then in the component just write:

```html
<button class="bg-primary text-on-primary">
  <!-- changes automatically in dark mode via the CSS variable switch -->
</button>
```

**NO NEED** for `dark:bg-xxx dark:text-xxx` on every element.

---

## 14. Accessibility

### 14.1 M3 Expressive Accessibility Requirements

M3 Expressive still follows the WCAG guidelines:

| Requirement                 | Standard                 | M3 Expressive Approach                                                                 |
| --------------------------- | ------------------------ | -------------------------------------------------------------------------------------- |
| Color contrast (text)       | WCAG AA 4.5:1            | Tonal palette auto-ensures contrast                                                    |
| Color contrast (large text) | WCAG AA 3:1              | Display/Headline sizes qualify                                                         |
| Focus indicator             | Visible                  | `focus-visible:outline-2 focus-visible:outline-primary focus-visible:outline-offset-2` |
| Touch target                | Min 44x44px              | M3: min 48x48px for interactive elements                                               |
| Motion                      | `prefers-reduced-motion` | Disable spring animations, use instant transitions                                     |
| Screen reader               | ARIA labels              | All interactive elements must have a label                                             |

### 14.2 Reduced Motion

```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

Framer Motion:

```typescript
const shouldReduceMotion = useReducedMotion();
const animationConfig = shouldReduceMotion
  ? { duration: 0 }
  : m3Tween.emphasized;
```

---

## 15. Tailwind Config Reference

### 15.1 Tailwind v4 CSS-Based Config (If Migrating)

```css
/* globals.css — Tailwind v4 */
@import 'tailwindcss';

@theme {
  /* === Colors (M3 Expressive via CSS Variables) === */
  --color-primary: var(--color-primary);
  --color-on-primary: var(--color-on-primary);
  --color-primary-container: var(--color-primary-container);
  --color-on-primary-container: var(--color-on-primary-container);
  --color-secondary: var(--color-secondary);
  --color-on-secondary: var(--color-on-secondary);
  --color-secondary-container: var(--color-secondary-container);
  --color-on-secondary-container: var(--color-on-secondary-container);
  --color-tertiary: var(--color-tertiary);
  --color-tertiary-container: var(--color-tertiary-container);
  --color-surface: var(--color-surface);
  --color-surface-dim: var(--color-surface-dim);
  --color-surface-bright: var(--color-surface-bright);
  --color-surface-container-lowest: var(--color-surface-container-lowest);
  --color-surface-container-low: var(--color-surface-container-low);
  --color-surface-container: var(--color-surface-container);
  --color-surface-container-high: var(--color-surface-container-high);
  --color-surface-container-highest: var(--color-surface-container-highest);
  --color-on-surface: var(--color-on-surface);
  --color-on-surface-variant: var(--color-on-surface-variant);
  --color-outline: var(--color-outline);
  --color-outline-variant: var(--color-outline-variant);
  --color-error: var(--color-error);
  --color-on-error: var(--color-on-error);
  --color-error-container: var(--color-error-container);
  --color-inverse-surface: var(--color-inverse-surface);
  --color-inverse-on-surface: var(--color-inverse-on-surface);
  --color-inverse-primary: var(--color-inverse-primary);

  /* === Shape Scale === */
  --radius-xs: 4px;
  --radius-sm: 8px;
  --radius-md: 12px;
  --radius-lg: 16px;
  --radius-xl: 28px;

  /* === Typography Scale === */
  --font-display: 'Google Sans Flex', 'Google Sans Text', system-ui, sans-serif;
  --font-body: 'Google Sans Flex', 'Google Sans Text', system-ui, sans-serif;

  --text-display-lg: 57px;
  --text-display-md: 45px;
  --text-display-sm: 36px;
  --text-headline-lg: 32px;
  --text-headline-md: 28px;
  --text-headline-sm: 24px;
  --text-title-lg: 22px;
  --text-title-md: 16px;
  --text-title-sm: 14px;
  --text-body-lg: 16px;
  --text-body-md: 14px;
  --text-body-sm: 12px;
  --text-label-lg: 14px;
  --text-label-md: 12px;
  --text-label-sm: 11px;
}
```

### 15.2 CSS Variables for Light/Dark (globals.css)

```css
:root {
  --color-primary: #526600;
  --color-on-primary: #ffffff;
  --color-primary-container: #d0ef67;
  --color-on-primary-container: #171e00;
  --color-secondary: #5b6146;
  --color-on-secondary: #ffffff;
  --color-secondary-container: #e0e6c4;
  --color-on-secondary-container: #191e08;
  --color-tertiary: #3a665e;
  --color-tertiary-container: #bcece1;
  --color-on-tertiary-container: #00201b;
  --color-surface: #fdfcfa;
  --color-surface-dim: #dadbd1;
  --color-surface-bright: #fdfcfa;
  --color-surface-container-lowest: #ffffff;
  --color-surface-container-low: #f7f6f2;
  --color-surface-container: #f1f1ec;
  --color-surface-container-high: #ebebe6;
  --color-surface-container-highest: #e5e5e0;
  --color-on-surface: #1b1c17;
  --color-on-surface-variant: #46483c;
  --color-outline: #76786b;
  --color-outline-variant: #c7c8b8;
  --color-error: #ba1a1a;
  --color-on-error: #ffffff;
  --color-error-container: #ffdad6;
  --color-inverse-surface: #30312b;
  --color-inverse-on-surface: #f3f1e9;
  --color-inverse-primary: #b4d34e;
}

.dark {
  --color-primary: #b4d34e;
  --color-on-primary: #293500;
  --color-primary-container: #3d4d00;
  --color-on-primary-container: #d0ef67;
  --color-secondary: #c4caa9;
  --color-on-secondary: #2d331b;
  --color-secondary-container: #444930;
  --color-on-secondary-container: #e0e6c4;
  --color-tertiary: #a1d0c5;
  --color-tertiary-container: #214e46;
  --color-on-tertiary-container: #bcece1;
  --color-surface: #1b1c17;
  --color-surface-dim: #131410;
  --color-surface-bright: #3a3a35;
  --color-surface-container-lowest: #0e0f0b;
  --color-surface-container-low: #1b1c17;
  --color-surface-container: #1f201b;
  --color-surface-container-high: #2a2a25;
  --color-surface-container-highest: #353530;
  --color-on-surface: #e4e3da;
  --color-on-surface-variant: #c7c8b8;
  --color-outline: #909283;
  --color-outline-variant: #46483c;
  --color-error: #ffb4ab;
  --color-on-error: #690005;
  --color-error-container: #93000a;
  --color-inverse-surface: #e4e3da;
  --color-inverse-on-surface: #30312b;
  --color-inverse-primary: #526600;
}
```

---

## 16. Loading Skeletons (M3 Expressive Placeholder)

```css
/* Base: on-surface 8% over surface */
background-color: color-mix(
  in srgb,
  var(--color-on-surface) 8%,
  var(--color-surface)
);

/* Sweep: on-surface 35% -> 65% */
background-image: linear-gradient(
  90deg,
  transparent 0%,
  transparent 35%,
  var(--color-on-surface) 50%,
  transparent 65%,
  transparent 100%
);

/* Viewport-anchored wave: sapuan serempak di seluruh layar */
--skeleton-wave-span: 40vw;
background-attachment: fixed;
background-size: calc(100vw + var(--skeleton-wave-span) * 2) 100%;
animation: skeleton-wave 2100ms linear infinite;
```

- **Scope**: the skeleton is used in the hero (`hero-title`, `hero-images`, `hero-socials`) and as the **contact form placeholder** at `/contact` (`contact-form-lazy.tsx`, since the form was code-split so that zod + react-hook-form + emailjs do not ride the critical path — see 12.10). The hydration gate for About/Skills/Portfolio/Footer **was removed in Slice 5.2** — those four are rendered via SSR directly from `src/app/page.tsx`, because that gate held all content back until hydration (the SSR HTML contained only the skeleton ⇒ LCP = hydration time).
- **Accessibility**: the placeholder is purely decorative with `aria-hidden="true"`; the container is given `aria-busy="true"` during the pre-hydration phase (`!isClient`).
- **Degradation & forced modes** (verified from `src/styles/globals.css`, not yet tested in non-Chromium browsers):
  - `background-attachment: fixed` being ignored by the browser (iOS Safari) makes the sweep fall back to **per-block** mode — the default behavior, not a separate `@supports`.
  - `prefers-reduced-motion: reduce` → `animation: none` on `::after`. Chosen to turn the animation off, **not** to run it at 0.01 ms via the global rule, so that the wave does not loop endlessly.
  - `forced-colors: active` → the base container becomes `GrayText` and the wave (`::after`) is hidden.
- **Layout Stability**: the bar dimensions are matched to the original copy's `leading-relaxed` so that the layout-shift delta at hydration = 0px on tablet & desktop. Re-verified after the gate was removed: CLS stayed 0 across all four audits, so the skeleton is not the stabilization contributor — the old residual delta came from the `motion` entrance of `PageWrapper` (see Section 9.4).

---

> **Token Status:** The hex values above are already 100% final and accurate, generated directly from the `#D3F36A` seed using Google's official `@material/material-color-utilities`. Ready to be moved straight into `src/styles/globals.css` in Phase 1.
