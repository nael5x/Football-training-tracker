# PROJECT NAME — Player MVP Mobile Application

A modern Flutter mobile application for a football player development and remote coaching platform, adhering strictly to the Stitch Pitch Dark design system.

## Features Implemented (Phase 1 Scope)

### 1. Authentication & Role Selection
- `welcome`: Welcome screen with hero layout, value proposition, and bento-grid shortcut tiles.
- `language_selection`: Language selection screen supporting English (`en`), Arabic (`ar` RTL), and Turkish (`tr`).
- `role_selection`: Role choice screen (Player, Coach, Scout & Recruiter, Sports Organization).
- `organization_type_selection`: Structure selection for sports organizations (Academy, Club, Federation, School).
- `coach_type_selection`: Coaching specialization selection (Head Coach, Assistant Coach, Fitness Coach, Goalkeeper Coach).

### 2. Player Onboarding Flow
- `player_onboarding_personal`: Personal details form (Full Name, Date of Birth, Country) with step indicator & form validation.
- `player_onboarding_football`: Football profile form (Primary/Secondary Position, Preferred Foot, Jersey Number).
- `player_onboarding_physical`: Physical attributes form (Height, Weight, Wingspan).
- `player_onboarding_invitation`: Team invitation code entry with skip functionality.
- `player_onboarding_privacy`: Privacy preferences (Video analytics sharing, public leaderboard display).

### 3. Player Dashboard & Exercises
- `player_dashboard`: Comprehensive stats overview, active streak counter, level & XP points display, daily goal tracker, and exercise list.
- `player_exercises`: Exercises list with filter chips (All, Dribbling, Passing, Shooting, Fitness).
- `exercise_details`: Exercise detail view with duration, XP rewards, step-by-step instructions, and key focus areas.

## Design System & Architecture

- **Theme**: Dark charcoal surfaces (`#111317`, `#0C0E12`, `#1A1C1F`, `#1E2023`, `#282A2E`, `#333539`), high-contrast Volt Green (`#C3F400`) primary accent.
- **Typography**: `Hanken Grotesk` (Headlines & Labels) and `Noto Sans` (Body text across EN, AR, TR).
- **Grid & Spacing**: Strict 8px grid system (`AppSpacing`) and standardized border radiuses (`AppRadii`).
- **Navigation**: Declarative type-safe routing via `go_router`.
- **Localization**: Full multi-script support for English, Arabic (RTL directional mirroring and icon flipping), and Turkish via `flutter_localizations` and `.arb` bundles.
- **State & Data**: In-memory typed mock repositories (`MockAuthRepository`, `MockOnboardingRepository`, `MockExerciseRepository`) retaining onboarding form state.

## Getting Started

### Prerequisites
- Flutter SDK `3.41.6` or higher
- Dart SDK `3.11.4` or higher

### Running the Application
```bash
# Navigate to mobile app directory
cd mobile_app

# Install dependencies & generate localizations
flutter pub get

# Run on Chrome / Web
flutter run -d chrome

# Run on Windows Desktop
flutter run -d windows
```

### Running Tests & Static Analysis
```bash
# Code formatting
dart format .

# Static analysis
flutter analyze

# Unit & Widget tests
flutter test
```
