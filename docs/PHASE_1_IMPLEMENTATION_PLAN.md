# Phase 1 Implementation Plan — Football Player Development & Remote Coaching Platform

## Overview
This implementation plan outlines the architecture, design token mapping, localization strategy, reusable component list, navigation system, mock models, and implementation sequence for Phase 1 of the Football Player Development & Remote Coaching Platform Flutter application.

All visual designs, color codes, typography scales, layout structures, and screen mapping are strictly derived from the approved reference pack in `design_reference/`.

---

## 1. Environment & Tools Diagnostics
- **Flutter SDK**: `3.41.6` (Channel stable)
- **Dart SDK**: `3.11.4`
- **Platform OS**: Windows 11 (`25H2`)
- **Flutter Doctor Status**: `[√] No issues found!` (Android SDK 36.1.0, Chrome, Visual Studio 2026, connected devices, and network resources operational).

---

## 2. Inspected Reference Files
The following approved reference documents were completely inspected:
1. `design_reference/README.md`
2. `design_reference/00_design_system/DESIGN.md`
3. `design_reference/docs/manifest.json`
4. `design_reference/docs/SCREEN_MAP.md`
5. `design_reference/docs/ANTIGRAVITY_HANDOFF.md`
6. `design_reference/docs/MISSING_SCREENS.md`
7. `design_reference/docs/EXCLUDED_EXPORTS.md`
8. `design_reference/01_authentication_and_role_selection/welcome/code.html` (and other HTML reference files)

---

## 3. Proposed Flutter Folder Architecture (Feature-First Structure)

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/
│   │   ├── app_colors.dart          # Direct mapping of material 3 / Stitch tokens
│   │   ├── app_typography.dart      # Hanken Grotesk & Noto Sans styles
│   │   ├── app_spacing.dart         # 8px grid tokens (xs:4, base:8, sm:12, md:24, lg:48, xl:80)
│   │   ├── app_radii.dart           # Border radiuses (sm:4, DEFAULT:8, md:12, lg:16, xl:24, full:9999)
│   │   └── app_theme.dart           # ThemeData with pitch dark surface styling
│   ├── widgets/
│   │   ├── app_button.dart          # Primary (Volt Green), Secondary (Ghost/Outline), Bento Button
│   │   ├── app_text_field.dart      # Deep charcoal input with Volt Green focus border & RTL support
│   │   ├── app_card.dart            # Tonal charcoal container with optional border
│   │   ├── app_badge.dart           # Hexagonal and pill-shaped development status badges
│   │   ├── app_progress_bar.dart    # High-contrast Volt Green XP and progress tracking bars
│   │   ├── app_header.dart          # App header & glassmorphism app bar
│   │   └── pitch_grid_background.dart # Ambient pitch-grid overlay painter/widget
│   ├── l10n/
│   │   ├── app_localizations.dart
│   │   ├── app_en.arb               # English translations
│   │   ├── app_ar.arb               # Arabic (RTL) translations
│   │   └── app_tr.arb               # Turkish translations
│   └── navigation/
│       ├── app_router.dart          # GoRouter route definitions & shell navigation
│       └── routes.dart              # Named route paths constants
├── models/
│   ├── user_role.dart               # Typed enum/class for Roles & Org Types
│   ├── player_profile.dart          # Typed onboarding data model
│   ├── exercise.dart                # Training session & exercise detail model
│   └── leaderboard.dart             # Player stats & ranking model
├── repositories/
│   ├── mock_auth_repository.dart    # In-memory authentication & role state
│   ├── mock_onboarding_repository.dart # In-memory onboarding flow state
│   └── mock_exercise_repository.dart   # Seed data for exercises & player dashboard
└── features/
    ├── auth_and_roles/
    │   ├── presentation/
    │   │   ├── welcome_screen.dart
    │   │   ├── language_selection_screen.dart
    │   │   ├── role_selection_screen.dart
    │   │   ├── organization_type_selection_screen.dart
    │   │   └── coach_type_selection_screen.dart
    ├── player_onboarding/
    │   ├── presentation/
    │   │   ├── onboarding_personal_screen.dart
    │   │   ├── onboarding_football_screen.dart
    │   │   ├── onboarding_physical_screen.dart
    │   │   ├── onboarding_invitation_screen.dart
    │   │   └── onboarding_privacy_screen.dart
    └── player_dashboard/
        ├── presentation/
        │   ├── player_dashboard_screen.dart
        │   ├── player_exercises_screen.dart
        │   └── exercise_details_screen.dart
```

---

## 4. Design Token Mapping

### Color System (`AppColors`)
- **Background / Pitch Surface**: `#111317` (`surface`), `#0C0E12` (`surface-container-lowest`), `#1A1C1F` (`surface-container-low`)
- **Card Fills / Raised Surface**: `#1E2023` (`surface-container`), `#282A2E` (`surface-container-high`), `#333539` (`surface-container-highest`)
- **Primary Accent (Volt Green)**: `#C3F400` / `#ABD600` / `#CCFF00`
- **Text & Foreground**: `#E2E2E7` (`on-surface`), `#C4C9AC` (`on-surface-variant`), `#8E9379` (`outline`)
- **On Primary**: `#161E00` (`on-primary-fixed`), `#283500` (`on-primary`)
- **Functional**: Error (`#FFB4AB`), Error Container (`#93000A`), On Error (`#690005`)

### Typography (`AppTypography`)
- **Headlines & Headers**: `Hanken Grotesk`
  - `display-lg`: 48px, bold (800), line height 56px, letter spacing -0.02em
  - `display-lg-mobile`: 32px, bold (800), line height 40px, letter spacing -0.01em
  - `headline-md`: 24px, bold (700), line height 32px
  - `label-caps`: 12px, bold (700), line height 16px, letter spacing 0.08em, UPPERCASE
  - `stats-num`: 20px, bold (800), line height 24px, tabular numbers
- **Body & Controls**: `Noto Sans` (with full support for Latin, Cyrillic, Turkish, and Arabic scripts)
  - `body-lg`: 18px, regular (400), line height 28px
  - `body-md`: 16px, regular (400), line height 24px

### Grid & Spacing (`AppSpacing`)
- Base Grid Unit: `8px`
- `xs`: 4px | `base`: 8px | `sm`: 12px | `md`: 24px | `lg`: 48px | `xl`: 80px | `gutter`: 24px

### Corner Radius (`AppRadii`)
- `sm`: 4px (`0.25rem`) | `defaultRadius`: 8px (`0.5rem`) | `md`: 12px (`0.75rem`) | `lg`: 16px (`1.0rem`) | `xl`: 24px (`1.5rem`) | `full`: 9999px (Pill shape)

---

## 5. Localization Strategy (English, Arabic RTL, Turkish)

1. **Flutter Localization Engine**:
   - Utilize standard `flutter_localizations` with `.arb` translation keys.
   - Configure supported locales: `const [Locale('en'), Locale('ar'), Locale('tr')]`.

2. **RTL & Directionality Handling**:
   - Dynamic locale switching updates `MaterialApp` locale and `Directionality`.
   - Structural mirroring for Arabic: Cards, lists, paddings, and alignment mirror automatically via Flutter's `EdgeInsetsDirectional` and `AlignmentDirectional`.
   - **Icon Rules**: Directional icons (e.g. `chevron_right`, `arrow_forward`) flip automatically in RTL. Non-directional icons (e.g. `person`, `sports_soccer`, `shield`) remain static.
   - **Arabic Typography Rule**: For Arabic text, headline font weights are slightly reduced (from 800 to 700) as specified in `DESIGN.md` to maintain visual weight parity.

---

## 6. Navigation Architecture

Using `go_router` for declarative type-safe navigation:

```
[ Welcome Screen ] (`/`)
      ├──> [ Language Selection ] (`/language-selection`)
      └──> [ Role Selection ] (`/role-selection`)
                 ├──> [ Organization Type Selection ] (`/org-type-selection`)
                 ├──> [ Coach Type Selection ] (`/coach-type-selection`)
                 └──> [ Player Onboarding Step 1: Personal ] (`/onboarding/personal`)
                            └──> [ Step 2: Football ] (`/onboarding/football`)
                                       └──> [ Step 3: Physical ] (`/onboarding/physical`)
                                                  └──> [ Step 4: Invitation ] (`/onboarding/invitation`)
                                                             └──> [ Step 5: Privacy ] (`/onboarding/privacy`)
                                                                        └──> [ Main App Shell / Player Dashboard ] (`/dashboard`)
                                                                                   ├──> [ Today's Exercises ] (`/exercises`)
                                                                                   │          └──> [ Exercise Details ] (`/exercises/:id`)
                                                                                   ├──> [ Player Progress ] (`/progress`)
                                                                                   ├──> [ Leaderboard ] (`/leaderboard`)
                                                                                   ├──> [ Health Check ] (`/health-check`)
                                                                                   ├──> [ Privacy Center ] (`/privacy`)
                                                                                   └──> [ AI Football Assistant ] (`/ai-assistant`)
```

---

## 7. Reusable Widget List

1. `AppButton.primary`: Pill-shaped Volt Green primary button with dark text.
2. `AppButton.secondary`: Transparent pill button with Volt Green border.
3. `AppButton.bento`: Bento-grid dark container button with icon and uppercase caption.
4. `AppTextField`: Dark charcoal input card with bottom accent border and trailing/leading icon support.
5. `AppCard`: Layered dark surface container with subtle border.
6. `PitchGridBackground`: CustomPainter rendering the signature geometric pitch grid pattern.
7. `GlassmorphicContainer`: Semi-transparent surface with backdrop blur effect (`BackdropFilter`).
8. `AppProgressRing` & `AppProgressBar`: High-contrast Volt Green progress indicators.
9. `AppHeader`: Consistent top navigation bar supporting title, back button, and language selector.

---

## 8. Typed Mock Models

1. **`UserRole`**: Enum (`player`, `coach`, `scout`, `organizationManager`).
2. **`OrganizationType`**: Enum (`academy`, `club`, `federation`, `school`).
3. **`CoachType`**: Enum (`headCoach`, `assistantCoach`, `fitnessCoach`, `goalkeeperCoach`).
4. **`PlayerProfile`**: Model containing personal details (name, age, country), football details (preferred foot, position, jersey #), physical metrics (height, weight), invitation code, and privacy preferences.
5. **`Exercise`**: Model containing id, title, category, duration, difficulty, instructions, video reference, and completion status.
6. **`LeaderboardEntry`**: Model containing rank, player name, team, XP points, and avatar URL.

---

## 9. Phase-One Implementation Order

1. **Infrastructure & Setup**: Initialize folder hierarchy, dependencies in `pubspec.yaml`, design system tokens (`AppColors`, `AppTypography`, `AppSpacing`, `AppRadii`, `AppTheme`).
2. **Localization Layer**: Setup `.arb` translation files for EN, AR, TR and `LocaleNotifier`.
3. **Core Reusable Components**: Build `AppButton`, `AppTextField`, `AppCard`, `PitchGridBackground`, `GlassmorphicContainer`.
4. **Authentication & Role Selection Flow** (5 Screens):
   - `welcome`
   - `language_selection`
   - `role_selection`
   - `organization_type_selection`
   - `coach_type_selection`
5. **Player Onboarding Flow** (5 Screens):
   - `player_onboarding_personal`
   - `player_onboarding_football`
   - `player_onboarding_physical`
   - `player_onboarding_invitation`
   - `player_onboarding_privacy`
6. **Player Dashboard & Exercises Flow** (3 Screens):
   - `player_dashboard`
   - `player_exercises`
   - `exercise_details`
7. **Navigation Shell & Inter-screen Routing**: Connect all Phase-1 screens via GoRouter with dynamic language/RTL toggling.

---

## 10. Testing Strategy

1. **Unit Tests**:
   - Verify `AppColors`, `AppTypography`, and theme data configurations.
   - Verify mock repositories and model serialization/deserialization.
2. **Widget Tests**:
   - Test `AppButton` states (enabled, disabled, primary, secondary, bento).
   - Test `AppTextField` with LTR and RTL text directions.
   - Test `Directionality` flipping and locale switching.
3. **Screen Layout Tests**:
   - Test rendered output of `welcome`, `role_selection`, `player_onboarding_personal`, and `player_dashboard` under LTR and RTL.
4. **Static Analysis & Formatting**:
   - `dart format --output=none --set-exit-if-changed .`
   - `flutter analyze`
   - `flutter test`

---

## 11. Missing-Design & Excluded-Export Handling

### Postponed Screens (Per `MISSING_SCREENS.md`)
- `exercise_result_coach_review`: Postponed until camera workflow phase.

### Missing Designs Handled via Clean Fallbacks
- `player_profile` & `player_profile_edit`: Implemented with clean fallback UI following `00_design_system/DESIGN.md` design tokens.
- `player_privacy_ar`: Arabic privacy center derived from English `player_privacy`.
- `exercise_result_success_tr`: Turkish success screen derived from English `exercise_result_success`.

### Excluded Source Folders (Strictly Ignored Per `EXCLUDED_EXPORTS.md`)
- `account_type_selection`
- `player_dashboard_turkish`
- `player_onboarding`
- `player_onboarding_step_2_ar`

---

## 12. Risks and Assumptions

- **Assumptions**:
  - Phase 1 relies strictly on typed mock data; backend APIs, Firebase, payments, camera AI, and Gemini are explicitly excluded.
  - The design system requires Google Fonts (`Hanken Grotesk` and `Noto Sans`), which can be bundled as local assets or downloaded via `google_fonts`.
- **Risks**:
  - Sub-pixel font weight rendering differences across devices for Arabic script; mitigated by using `Noto Sans Arabic` with explicit weight parameters.
  - Directional mirroring issues in complex cards; mitigated by strictly using `EdgeInsetsDirectional` and `AlignmentDirectional`.
