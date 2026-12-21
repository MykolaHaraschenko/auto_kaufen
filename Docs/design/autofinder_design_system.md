---
name: "AutoFinder"
description: "Clean, calm Material 3 design system for German used car search, price tracking, and side-by-side comparison."
---

## Overview

AutoFinder is a calm, trustworthy mobile-first product built on Material 3 (`useMaterial3: true`) for used-car buyers in Germany looking for vehicles up to 30.000 €. Buying a car is a major financial decision, so the interface prioritizes clarity over urgency: generous whitespace, crisp `de_DE`-formatted numbers (`18.990 €`, `85.000 km`), zero aggressive promotional banners, and predictable Material 3 navigation and controls.

## Colors

The color system is built on a high-trust, high-contrast automotive palette: clean white (`#FFFFFF`) and cool light gray (`#F3F4F6`) surfaces (~70%), deep graphite (`#15181D`) for headers, footers, headings, and prices (~20%), steel (`#5B626C`) for captions, specs, and supporting icons, crimson red (`#D90A1E`, with `#A80616` for hover/pressed states) for primary CTAs, brand accents, and discount badges (up to 10%), and forest green (`#0B7A4B`) as a spot accent for savings and availability. Color is never used as the sole carrier of meaning: price drops always pair green with a downward arrow (`↓ 500 €`), and sold or increased prices pair red with text (`Verkauft`) or an upward arrow.

```yaml
colors:
  brand-seed: "#D90A1E"
  light:
    primary: "#D90A1E"
    primary-hover: "#A80616"
    on-primary: "#FFFFFF"
    primary-container: "#FDE8EA"
    on-primary-container: "#7A0410"
    secondary: "#15181D"
    on-secondary: "#FFFFFF"
    secondary-container: "#E5E7EB"
    on-secondary-container: "#15181D"
    tertiary: "#5B626C"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#F3F4F6"
    on-tertiary-container: "#15181D"
    error: "#D90A1E"
    on-error: "#FFFFFF"
    error-container: "#FDE8EA"
    on-error-container: "#7A0410"
    background: "#F3F4F6"
    on-background: "#15181D"
    surface: "#F3F4F6"
    surface-dim: "#E5E7EB"
    surface-bright: "#FFFFFF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F9FAFB"
    surface-container: "#F3F4F6"
    surface-container-high: "#E5E7EB"
    surface-container-highest: "#D1D5DB"
    on-surface: "#15181D"
    surface-variant: "#E5E7EB"
    on-surface-variant: "#5B626C"
    outline: "#5B626C"
    outline-variant: "#E2E5EA"
    inverse-surface: "#15181D"
    inverse-on-surface: "#F3F4F6"
    inverse-primary: "#FF8A93"
    price-drop: "#0B7A4B"
    on-price-drop: "#FFFFFF"
    price-drop-container: "#E6F4EE"
    on-price-drop-container: "#095C38"
    price-up: "#D90A1E"
    on-price-up: "#FFFFFF"
    price-up-container: "#FDE8EA"
    on-price-up-container: "#7A0410"
    best-value: "#E6F4EE"
    on-best-value: "#095C38"
  dark:
    primary: "#B7C4FF"
    on-primary: "#002681"
    primary-container: "#1E4FD8"
    on-primary-container: "#DCE1FF"
    secondary: "#B7C4FF"
    on-secondary: "#1D2D62"
    secondary-container: "#35437A"
    on-secondary-container: "#DCE1FF"
    tertiary: "#FFB59B"
    on-tertiary: "#5C1A00"
    tertiary-container: "#822800"
    on-tertiary-container: "#FFDBCF"
    error: "#EF6B6B"
    on-error: "#410002"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#11131B"
    on-background: "#E2E1ED"
    surface: "#11131B"
    surface-dim: "#11131B"
    surface-bright: "#373942"
    surface-container-lowest: "#0C0E15"
    surface-container-low: "#1A1B23"
    surface-container: "#1E1F27"
    surface-container-high: "#282A32"
    surface-container-highest: "#33343D"
    on-surface: "#E2E1ED"
    surface-variant: "#434655"
    on-surface-variant: "#C4C5D7"
    outline: "#8E90A0"
    outline-variant: "#434655"
    inverse-surface: "#E2E1ED"
    inverse-on-surface: "#2E3039"
    inverse-primary: "#1E4FD8"
    price-drop: "#4CC38A"
    on-price-drop: "#00391A"
    price-drop-container: "#1F3A2C"
    on-price-drop-container: "#91F8AD"
    price-up: "#EF6B6B"
    on-price-up: "#410003"
    price-up-container: "#93000E"
    on-price-up-container: "#FFDAD6"
    best-value: "#1F3A2C"
    on-best-value: "#91F8AD"
```

## Typography

**Inter** is used across all typographic roles so prices, mileage figures, and German compound words (`Kilometerstand`, `Erstzulassung`, `Preisalarm aktivieren`) stay crisp and legible at 360 dp and up to 130% system font scaling. Numeric readouts use `tabular-nums` (`font-variant-numeric: tabular-nums`) so prices align cleanly in lists and comparison tables.

Icons: Material Symbols Rounded

```yaml
typography:
  headline-md:
    fontFamily: "Inter"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-sm:
    fontFamily: "Inter"
    fontSize: 24px
    fontWeight: 600
    lineHeight: 32px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Inter"
    fontSize: 22px
    fontWeight: 700
    lineHeight: 28px
    letterSpacing: 0px
  title-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0.15px
  title-sm:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  body-lg:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0.15px
  body-md:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0.25px
  body-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 16px
    letterSpacing: 0.4px
  label-lg:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.5px
  label-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.5px
```

## Layout & Spacing

The layout uses an **8 px spatial grid** (`8 px` / `16 px` / `24 px`) with `16 px` horizontal screen margins on mobile portrait (`360–430 dp`). At `600 dp` and wider, the search feed transitions to a 2-column grid and bottom `NavigationBar` transitions to a left-hand `NavigationRail`. All interactive icon targets (card bell, compare toggle, back, share) maintain at least `48×48 dp` hit areas.

```yaml
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  screen-margin: 16px
```

## Elevation & Depth

Cards use **zero drop shadow** (`elevation: 0`) and rely on `surface-container-lowest` (`#FFFFFF` in light mode) framed by a `1 px` `outline-variant` border or subtle `surface-container-low` tonal separation. Sticky bottom action bars and the `NavigationBar` use `surface-container` with a crisp top hairline border rather than heavy shadows or blur.

## Shapes

Consistent Material 3 corner radii: `16 px` on listing cards, `12 px` on buttons, filter chips, and 4:3 card thumbnails, and `24 px` on modal bottom sheets.

```yaml
rounded:
  sm: 8px
  md: 12px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Transitions use standard Material 3 emphasized easing without decorative loops or custom gestures. Interactive taps respond within `100 ms`; modal sheets and drawers enter over `250 ms` and exit in `150 ms`.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 250ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Language & tone:** German (`de_DE`) by default, addressing the user informally with *du* (e.g., *"Wir benachrichtigen dich, sobald der Preis sinkt oder das Fahrzeug verkauft ist."*). Calm, factual, and transparent.
- **Formatting:** Prices in `de_DE` format (`18.990 €`), mileage (`85.000 km`), dates (`12.11.2026`).
- **Numbers first:** Every listing card displays title, year · mileage · fuel · transmission, and price without requiring a tap.
- **Every state designed:** Loading skeletons (shimmer), empty states (single large Material Symbols icon + concise message + primary recovery button), and error states (`Erneut versuchen`) are first-class views.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **Searchbar** → `@components/searchbar.html` — `searchbar-standard`, `searchbar-with-suggestions`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
