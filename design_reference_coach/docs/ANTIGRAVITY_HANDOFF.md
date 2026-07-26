# Antigravity Handoff — Coach UI Planning

Use this pack as the sole approved visual reference for the coach experience.

## Required first action

Do **not** implement immediately. Inspect every approved screen's `code.html`, `screen_original.png`, the design tokens, and the manifest. Then create:

`docs/PHASE_2_COACH_IMPLEMENTATION_PLAN.md`

The plan must describe how the coach features will be added to the existing Flutter app without breaking or duplicating Phase 1 player features.

## Non-negotiable rules

- Do not modify `design_reference/` or this coach reference pack.
- Reuse the existing Flutter design tokens and shared widgets where compatible.
- Keep player and coach navigation/routes separated by role.
- Use `PROJECT NAME` as temporary branding.
- Implement English first; localization keys must still be created for English, Arabic, and Turkish.
- Do not implement Firebase, real authentication, camera, MediaPipe, Gemini, payments, subscriptions, uploads, QR scanning, messaging backend, or notifications backend in the UI phase.
- Use typed mock data and repositories only.
- Do not implement missing program-builder steps 2–5 without an explicit approved design decision.
- Exclude deprecated/light exports listed in `EXCLUDED_EXPORTS.md`.
- Run `dart format .`, `flutter analyze`, and `flutter test` after each implementation batch.

## Suggested implementation batches

1. Coach onboarding and dashboard
2. Teams and players
3. Programs and exercise library
4. Assignments and tracking
5. AI review
6. Invitations and communication
7. Arabic RTL and Turkish validation
