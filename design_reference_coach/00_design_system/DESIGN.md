---
name: PROJECT NAME — Coach App
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#3a3939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1c1b1b'
  surface-container: '#201f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353534'
  on-surface: '#e5e2e1'
  on-surface-variant: '#c4c9ac'
  inverse-surface: '#e5e2e1'
  inverse-on-surface: '#313030'
  outline: '#8e9379'
  outline-variant: '#444933'
  surface-tint: '#abd600'
  primary: '#ffffff'
  on-primary: '#283500'
  primary-container: '#c3f400'
  on-primary-container: '#556d00'
  inverse-primary: '#506600'
  secondary: '#c8c6c5'
  on-secondary: '#313030'
  secondary-container: '#474746'
  on-secondary-container: '#b7b4b4'
  tertiary: '#ffffff'
  on-tertiary: '#303030'
  tertiary-container: '#e4e2e1'
  on-tertiary-container: '#656464'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#c3f400'
  primary-fixed-dim: '#abd600'
  on-primary-fixed: '#161e00'
  on-primary-fixed-variant: '#3c4d00'
  secondary-fixed: '#e5e2e1'
  secondary-fixed-dim: '#c8c6c5'
  on-secondary-fixed: '#1c1b1b'
  on-secondary-fixed-variant: '#474746'
  tertiary-fixed: '#e4e2e1'
  tertiary-fixed-dim: '#c8c6c5'
  on-tertiary-fixed: '#1b1c1c'
  on-tertiary-fixed-variant: '#474746'
  background: '#131313'
  on-background: '#e5e2e1'
  surface-variant: '#353534'
typography:
  display-lg:
    fontFamily: Archivo Narrow
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  display-lg-mobile:
    fontFamily: Archivo Narrow
    fontSize: 36px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Archivo Narrow
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: 0.01em
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-sm:
    fontFamily: JetBrains Mono
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 8px
  touch-target-min: 48px
  gutter: 16px
  margin-mobile: 16px
  margin-desktop: 32px
  container-max: 1440px
---

## Brand & Style
The design system is engineered for elite football coaching and performance analysis. It centers on a **High-Performance Minimalism** aesthetic, prioritizing data density and rapid cognitive processing without visual clutter. The identity is aggressive yet disciplined, evoking the atmosphere of a tactical briefing room at a top-tier stadium.

The user experience is built to feel energetic and professional, utilizing deep blacks and high-visibility accents to maintain focus during high-pressure match scenarios. The style avoids decorative elements in favor of functional precision, using high-contrast typography and intentional whitespace to guide the coach's eye to critical metrics and tactical movements.

## Colors
The palette is optimized for low-light environments and high-intensity focus.

- **Primary (Electric Lime):** Used exclusively for call-to-action buttons, active states, and critical performance indicators. This color must maintain its high-visibility vibration against the dark background.
- **Surface Layering:** The background uses a "True Black" (#0A0A0A) to maximize OLED efficiency and contrast. Elevated components sit on "Surface Dark" (#171717) or "Surface Light" (#262626) to create a clear visual hierarchy.
- **Semantic Colors:** Success states utilize a desaturated emerald, while warnings and errors use a high-chroma orange and red respectively, ensuring they do not compete with the Electric Lime primary accent.

## Typography
Typography in this design system is split into three functional roles:

1.  **Impact (Archivo Narrow):** Used for headlines and scoreboards. Its condensed nature allows for long player names and data labels to fit in tight horizontal spaces without losing legibility or authority.
2.  **Utility (Inter):** The primary workhorse for body text, settings, and player bios. It provides a neutral, highly readable foundation that doesn't distract from the data.
3.  **Data (JetBrains Mono):** Used for technical metadata, timestamps, and coordinates. The monospaced nature ensures that fluctuating numbers (like heart rates or speeds) do not cause layout shifts.

## Layout & Spacing
The layout follows a strict 8px grid system to ensure mathematical harmony across all screen sizes. 

- **Touch Targets:** A mandatory minimum of 48x48px for all interactive elements to accommodate "sideline use" where precision may be hindered by movement or gloves.
- **Grid Model:** Use a 12-column fluid grid for desktop and a 4-column grid for mobile. 
- **Density:** While the design is minimalist, information density should remain high in "Analysis Views" by using tight 8px and 16px spacing increments, while "Dashboard Views" should utilize 32px+ margins to provide breathing room for key KPIs.

## Elevation & Depth
Depth is conveyed through **Tonal Layering** rather than traditional shadows. Because the background is near-black, shadows are ineffective.

- **Level 0:** Background (#0A0A0A).
- **Level 1:** Cards and primary containers (#171717).
- **Level 2:** Modals, popovers, and floating action buttons (#262626).
- **Accents:** Use 1px inner borders (strokes) with low opacity (10-15% white) to define the edges of surfaces, giving them a subtle "etched" or technical appearance.
- **Active State:** Physical depth is simulated by the Electric Lime primary color "lighting up" a surface, rather than lifting it.

## Shapes
The shape language is "Rounded Professional." This means UI elements use a base 8px (0.5rem) radius to feel modern and accessible, while avoiding the overly "bubbly" appearance of consumer social apps. 

- **Standard Elements:** 8px radius (Buttons, Input Fields).
- **Large Containers:** 16px radius (Cards, Modals).
- **Status Indicators:** Fully circular (Pill-shaped) for tags and badges to distinguish them from interactive buttons.

## Components
- **Buttons:** Primary buttons use a solid Electric Lime (#CCFF00) fill with black text for maximum contrast. Secondary buttons use a ghost style with a 1px white stroke. 
- **Performance Chips:** Small, pill-shaped indicators used for player positions or status. Use high-contrast backgrounds with uppercase JetBrains Mono text.
- **Data Cards:** Surfaces using #171717 with 16px padding. Titles should be in Archivo Narrow.
- **Input Fields:** Darker than the surface (#0A0A0A) with a subtle 1px stroke. On focus, the stroke changes to Electric Lime.
- **Tactical Lists:** High-density rows with a minimum height of 56px. Use subtle dividers (#262626) to separate items.
- **Interactive Pitch:** A specialized component representing the football field. Lines should be desaturated white (60% opacity) against a very dark green or black field to keep the focus on the player dots (Electric Lime).