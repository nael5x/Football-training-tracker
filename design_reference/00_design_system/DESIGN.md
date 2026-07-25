---
name: PROJECT NAME — Player MVP
colors:
  surface: '#111317'
  surface-dim: '#111317'
  surface-bright: '#37393d'
  surface-container-lowest: '#0c0e12'
  surface-container-low: '#1a1c1f'
  surface-container: '#1e2023'
  surface-container-high: '#282a2e'
  surface-container-highest: '#333539'
  on-surface: '#e2e2e7'
  on-surface-variant: '#c4c9ac'
  inverse-surface: '#e2e2e7'
  inverse-on-surface: '#2e3034'
  outline: '#8e9379'
  outline-variant: '#444933'
  surface-tint: '#abd600'
  primary: '#ffffff'
  on-primary: '#283500'
  primary-container: '#c3f400'
  on-primary-container: '#556d00'
  inverse-primary: '#506600'
  secondary: '#c6c6c9'
  on-secondary: '#2f3133'
  secondary-container: '#454749'
  on-secondary-container: '#b4b5b7'
  tertiary: '#ffffff'
  on-tertiary: '#2e3135'
  tertiary-container: '#e1e2e7'
  on-tertiary-container: '#626469'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#c3f400'
  primary-fixed-dim: '#abd600'
  on-primary-fixed: '#161e00'
  on-primary-fixed-variant: '#3c4d00'
  secondary-fixed: '#e2e2e5'
  secondary-fixed-dim: '#c6c6c9'
  on-secondary-fixed: '#1a1c1e'
  on-secondary-fixed-variant: '#454749'
  tertiary-fixed: '#e1e2e7'
  tertiary-fixed-dim: '#c4c6cb'
  on-tertiary-fixed: '#191c20'
  on-tertiary-fixed-variant: '#44474b'
  background: '#111317'
  on-background: '#e2e2e7'
  surface-variant: '#333539'
typography:
  display-lg:
    fontFamily: Hanken Grotesk
    fontSize: 48px
    fontWeight: '800'
    lineHeight: 56px
    letterSpacing: -0.02em
  display-lg-mobile:
    fontFamily: Hanken Grotesk
    fontSize: 32px
    fontWeight: '800'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Hanken Grotesk
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  body-lg:
    fontFamily: Noto Sans
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Noto Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-caps:
    fontFamily: Hanken Grotesk
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.08em
  stats-num:
    fontFamily: Hanken Grotesk
    fontSize: 20px
    fontWeight: '800'
    lineHeight: 24px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  xs: 4px
  sm: 12px
  md: 24px
  lg: 48px
  xl: 80px
  container-max: 1280px
  gutter: 24px
---

## Brand & Style

The design system is engineered for professional football development, targeting elite athletes, scouts, and coaches. The aesthetic balances the high-octane energy of the pitch with the clinical precision of sports science. 

The visual style is **Modern Corporate with an Athletic Edge**. It utilizes deep, charcoal surfaces to reduce eye strain during high-intensity data analysis, punctuated by high-visibility accents that mirror training apparel and stadium lighting. The interface remains sophisticated through generous whitespace and rigorous alignment, avoiding "gamified" tropes in favor of a performance-dashboard feel. Subtle geometric patterns—inspired by pitch markings and technical ball textures—provide depth and brand character.

## Colors

The palette is anchored by **Pitch Black** (#0A0B0C) and **Deep Charcoal** (#1A1C1E) to establish a premium, "night-match" atmosphere. The primary accent is **Volt Green** (#CCFF00), used exclusively for calls to action, progress indicators, and critical data points.

- **Primary:** Volt Green for high-visibility highlights.
- **Surface (Dark):** Layered shades of charcoal to define hierarchy.
- **Surface (Light):** A clean, cool-grey secondary mode for administrative or document-heavy views.
- **Functional:** Success and Error colors are desaturated slightly to prevent clashing with the Volt Green primary.

## Typography

This design system uses a dual-font strategy to ensure global legibility across English, Turkish, and Arabic. **Hanken Grotesk** provides a sharp, technical feel for headlines and data labels, while **Noto Sans** handles long-form body text with exceptional multi-script support.

For RTL layouts (Arabic), the font weight for headlines is slightly reduced to maintain visual weight parity with Latin scripts. Numeric data (player stats, XP) should always use **tabular-nums** to ensure alignment in performance tables.

## Layout & Spacing

The system follows a strict **8px grid**. Layouts use a 12-column fluid grid on desktop and a 4-column grid on mobile. 

- **Margins:** 24px on mobile, scaling to 48px/fluid on desktop.
- **RTL Support:** All horizontal spacing, padding, and positioning are mirrored for Arabic locales. Directional icons (arrows, chevrons) must be flipped, while non-directional icons (profile, soccer ball) remain static.
- **Density:** High-density views are used for scout reports (12px gutters), while dashboard overviews use spacious 48px padding to allow the brand's geometric patterns to breathe in the background.

## Elevation & Depth

Hierarchy is established through **Tonal Layering** rather than traditional shadows. In dark mode, higher-elevation elements (like cards or modals) use progressively lighter charcoal fills to "pull" them toward the user.

- **Level 0 (Pitch):** #0A0B0C (Background)
- **Level 1 (Card):** #1A1C1E (Raised surface)
- **Level 2 (Float):** #2C2F33 (Modals/Popovers)
- **Accents:** Inner glows (1px stroke) in Volt Green are used sparingly to indicate "active" or "focused" states, simulating a backlit stadium screen.

## Shapes

The design system uses **Rounded (0.5rem / 8px)** corners as the standard. This maintains a professional "software" feel while appearing more modern than sharp corners. 

Buttons and progress bars utilize "Pill" shapes (rounded-xl) to evoke the movement and aerodynamics of football equipment. Decorative background elements use 45-degree angled shears to imply speed and forward momentum.

## Components

### Buttons & Inputs
- **Primary Action:** Volt Green fill with Pitch Black text. High-contrast, pill-shaped.
- **Secondary:** Ghost style with a 1px Volt Green border.
- **Inputs:** Deep charcoal fills with bottom-only borders that "light up" in Volt Green upon focus. Supports right-aligned icons for RTL.

### Cards & Navigation
- **Player Cards:** Feature a subtle geometric mesh background. Stats are displayed in Hanken Grotesk for maximum impact.
- **Navigation:** A persistent sidebar (Left in LTR, Right in RTL) with icon-only or icon+label states. Active states use a thick vertical Volt Green indicator.

### Gamification Elements
- **XP Bars:** High-contrast progress bars using Volt Green against a Deep Charcoal track.
- **Badges:** Hexagonal containers with semi-transparent fills and vector icons.
- **Level Indicators:** Circular "ring" progress indicators used in player profiles to show development towards the next professional tier.

### Data Visualization
- **Heatmaps:** Use a gradient from Pitch Black to Volt Green to display player movement.
- **Radar Charts:** Minimalist line-based charts with semi-transparent Volt Green fills.