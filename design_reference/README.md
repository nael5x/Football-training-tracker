# PROJECT NAME — Player MVP Reference Pack

This package was curated from the uploaded Stitch ZIP export. The original ZIP was not modified.

## What was cleaned

- Selected one source export for each available MVP screen.
- Renamed folders to stable implementation-ready screen names.
- Normalized `PRO-TECT` and `Pitch Performance System` to `PROJECT NAME` inside the copied HTML files.
- Normalized HTML page titles and locale/direction metadata.
- Separated English master references from Arabic RTL and Turkish validation references.
- Excluded duplicate and deprecated exports from the approved reference set.

## Important limitation

The files are **Stitch HTML design exports**, not Flutter production code. They use Tailwind CDN, Google Fonts, Material Symbols, and some remote Google-hosted images. They should be treated as design/reference input for Antigravity, not copied directly into the mobile application.

The original screenshots are included as `screen_original.png`. Some screenshots still visually contain old branding because screenshots are raster images; the copied HTML files have normalized branding.

## Recommended Antigravity use

1. Start a new Flutter project.
2. Provide `00_design_system/DESIGN.md` and `docs/manifest.json` as the design source of truth.
3. Implement one feature group at a time using the approved HTML as visual reference.
4. Do not implement Firebase, camera AI, payments, or Gemini in the first UI pass.
5. Use mock repositories and typed models during the interface phase.

## Missing screens

- **exercise_result_coach_review** — Not present in the Stitch ZIP export.
- **player_profile** — Not present as an exported folder.
- **player_profile_edit** — Not present as an exported folder.
- **player_privacy_ar** — English privacy center exists, Arabic export is missing.
- **exercise_result_success_tr** — Turkish result screen is not present.

## Naming rule

Antigravity should use only the canonical folder names in this package. The source folder names are retained only in `docs/manifest.json` for traceability.
