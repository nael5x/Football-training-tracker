# Phase 2 Coach Features Implementation Plan — Football Mobile Application

## Executive Summary
This document serves as the authoritative implementation plan for **Phase 2 (Coach Experience)** of the Football Player Development & Remote Coaching Mobile Application. Phase 2 introduces full coaching functionality into the existing Flutter codebase (`mobile_app/`) while strictly preserving the approved Phase 1 player features, design tokens, and test suites. 

All UI implementations adhere strictly to the 26 approved English dark-mode coach screens located in `design_reference_coach/`. No backend services, cloud storage, real authentication, or AI engines will be integrated in this phase; all state is managed using typed in-memory mock repositories.

---

## A. Phase 2 Scope & Approved Screen Catalog

The approved Coach MVP Reference Pack (`design_reference_coach/`) contains **26 approved screens** categorized into 7 functional domains:

### 1. Coach Onboarding (3 Screens)
- `coach_profile_setup` (`01_coach_onboarding/coach_profile_setup`): Coach personal profile, bio, coaching level, primary specialization, and photo placeholder setup.
- `coach_affiliation_setup` (`01_coach_onboarding/coach_affiliation_setup`): Organization affiliation selection (Club, Academy, Federation, School), role title, and club logo setup.
- `coach_team_setup` (`01_coach_onboarding/coach_team_setup`): First team creation, age group selection (e.g. U17), roster size, and team primary color theme.

### 2. Coach Dashboard (2 Screens)
- `coach_dashboard` (`02_coach_dashboard/coach_dashboard`): Coach central command view containing daily team overview, player submission queue, active training programs, quick action grid, and player progress highlights.
- `coach_notifications` (`02_coach_dashboard/coach_notifications`): Centralized alert center showing exercise submissions, pending AI reviews, player join requests, and team announcements.

### 3. Teams and Players (5 Screens)
- `coach_teams` (`03_teams_and_players/coach_teams`): List of all managed teams and training groups with active player counts, team stats, and creation triggers.
- `coach_team_details` (`03_teams_and_players/coach_team_details`): Deep dive into a specific team showing player rosters, assigned programs, recent team activity, and group management actions.
- `coach_players` (`03_teams_and_players/coach_players`): Comprehensive directory of players across all coach teams with filter chips (Position, Age, Status) and search.
- `coach_player_profile` (`03_teams_and_players/coach_player_profile`): Detailed individual player overview displaying personal details, position, physical stats, team affiliation, and performance badges.
- `coach_player_progress` (`03_teams_and_players/coach_player_progress`): Performance analytics dashboard for a specific player featuring metric charts, completed workouts, skill radar, and historical progress.

### 4. Programs and Exercises (5 Screens)
- `coach_programs` (`04_programs_and_exercises/coach_programs`): Training programs hub displaying active, draft, and archived multi-week training plans with participant progress metrics.
- `coach_create_program` (`04_programs_and_exercises/coach_create_program`): Multi-step program builder wizard (Step 1 approved master: basic program details, target focus, duration, difficulty).
- `coach_exercise_library` (`04_programs_and_exercises/coach_exercise_library`): Master exercise catalog search and filter interface (Dribbling, Passing, Shooting, Physical, Tactical).
- `coach_exercise_details` (`04_programs_and_exercises/coach_exercise_details`): Detailed view of a single exercise showing demonstration video placeholder, step-by-step coaching points, required equipment, and target metrics.
- `coach_create_exercise` (`04_programs_and_exercises/coach_create_exercise`): Custom drill and exercise creation form allowing coaches to add new custom drills to their library.

### 5. Assignments and Tracking (4 Screens)
- `coach_assign_exercise` (`05_assignments_and_tracking/coach_assign_exercise`): Assignment creation interface to assign drills or programs to specific teams, sub-groups, or individual players with due dates and target reps.
- `coach_assignment_summary` (`05_assignments_and_tracking/coach_assignment_summary`): High-level overview of an assigned drill showing completion rates, pending reviews, submission stats, and roster compliance.
- `coach_execution_tracking` (`05_assignments_and_tracking/coach_execution_tracking`): Real-time/daily tracking dashboard showing live execution logs, player submission status, and completion timeline.
- `coach_player_exercise_result` (`05_assignments_and_tracking/coach_player_exercise_result`): Individual submission detail screen showing player attempt video placeholder, recorded metrics (time, reps, score), and coach feedback input.

### 6. AI Review (2 Screens)
- `06_ai_review/coach_ai_review_queue`: Specialized review queue listing automated AI movement analysis results awaiting coach verification and feedback.
- `06_ai_review/coach_ai_review_details`: Detailed AI analysis breakdown screen showing pose estimation overlay placeholder, score breakdown, AI suggestions, and coach audio/text feedback controls.

### 7. Invitations and Communication (5 Screens)
- `coach_invite_players` (`07_invitations_and_communication/coach_invite_players`): Player invite code generator and invitation status tracker (Pending, Accepted, Expired).
- `coach_messages` (`07_invitations_and_communication/coach_messages`): Direct messaging inbox listing chat threads with individual players, assistant coaches, and team group chats.
- `coach_chat_details` (`07_invitations_and_communication/coach_chat_details`): Interactive chat thread conversation view supporting text messages, drill attachments, and voice note placeholders.
- `coach_team_announcement` (`07_invitations_and_communication/coach_team_announcement`): Broadcast announcement builder to post priority updates to entire teams or groups.
- `coach_notifications_settings` (`07_invitations_and_communication/coach_notifications_settings`): Granular notification preferences configuration (Submission alerts, AI analysis complete, direct chat notifications, team announcements).

---

## B. Existing Architecture Assessment

### 1. Reusable Phase 1 Components
The Phase 1 architecture (`mobile_app/lib/core/`) provides a robust foundation of design tokens and core widgets that can be directly reused:
- **Design Tokens**: `AppColors` (Volt Green accent `#C3F400`, dark surfaces `#111317` to `#333539`), `AppTypography` (`Hanken Grotesk` & `Noto Sans`), `AppSpacing` (8px grid), `AppRadii` (4px to 24px).
- **Core Widgets**:
  - `AppButton`: Primary volt green action buttons, secondary outline buttons, and icon buttons.
  - `AppTextField`: Dark charcoal input fields with volt green focus ring and validation support.
  - `AppCard`: Standard dark surface containers with subtle borders and tap feedback.
  - `PitchGridBackground`: Signature tactical football pitch grid overlay `CustomPainter`.
  - `GlassmorphicContainer`: Backdrop filter blur container for overlay cards.
  - `AppProgressBar`: High-contrast linear progress bar widget.
  - `AppBadge`: Hexagonal and pill-shaped status tags.
  - `AppHeader`: Top bar with back navigation, step indicator, and inline language switcher.

### 2. Required Coach Component Variants
Coach views require specialized high-density components:
- **`CoachBottomNavigationBar`**: Role-specific bottom bar containing the 5 approved coach tabs (Dashboard, Teams, Programs, Reviews, Profile).
- **`TacticalListTile`**: High-density 56px+ list rows for player rosters, assignment lists, and chat threads.
- **`InteractivePitchView`**: Specialized tactical field view displaying player position dots and tactical lines.
- **`AIReviewMetricCard`**: Specialized score container with pose/movement confidence indicators.
- **`VoiceNotePlaceholder`**: Audio waveform preview container for coach voice notes.
- **`MultiStepWizardHeader`**: Step indicator progress tracker for coach program creation.

### 3. Model Extensions
- **`UserRole` (`mobile_app/lib/models/user_role.dart`)**: Existing enum `enum UserRole { player, coach, sportsOrganization, parent }` is already in place.
- **`CoachType`**: Already defined (`headCoach`, `assistantCoach`, `fitnessCoach`, `goalkeeperCoach`).
- **`OrganizationType`**: Already defined (`academy`, `club`, `federation`, `school`).

### 4. New Typed Mock Repositories
The coach experience will be backed by dedicated `ChangeNotifier` mock repositories in `mobile_app/lib/repositories/`:
1. `MockCoachProfileRepository`: Handles coach bio, certification level, and affiliation state.
2. `MockTeamRepository`: Manages teams, sub-groups, and rosters.
3. `MockPlayerRepository`: Manages player profiles and individual progress stats.
4. `MockProgramRepository`: Manages training programs, exercise sequences, and participant enrollments.
5. `MockCoachExerciseRepository`: Extends base exercise repository for coach drill creation and custom tag filters.
6. `MockAssignmentRepository`: Manages drill assignments, due dates, target repetitions, and completion stats.
7. `MockResultRepository`: Manages player submission attempts, video/metric results, and coach feedback logs.
8. `MockAIReviewRepository`: Manages AI analysis queue items, pose confidence scores, and review status.
9. `MockInvitationRepository`: Generates team invite codes and tracks invitation acceptance states.
10. `MockMessageRepository`: Manages chat threads, direct messages, and voice note metadata.
11. `MockAnnouncementRepository`: Manages broadcast team announcements.
12. `MockCoachNotificationRepository`: Manages coach notification feeds and settings preferences.

### 5. Player and Coach Navigation Coexistence
Player and Coach navigation shells will coexist cleanly without interfering with each other:
- **`MockAuthRepository`** acts as the central role state provider (`selectedRole`).
- **`AppRouter`** configures declarative `GoRoute` definitions separated by top-level path prefixes:
  - Player routes: `/dashboard`, `/exercises`, `/exercises/details`
  - Coach routes: `/coach/dashboard`, `/coach/teams`, `/coach/programs`, `/coach/ai-review`, `/coach/profile`, etc.
- **Role Navigation Shells**: `PlayerShell` and `CoachShell` wrap their respective tab routes in role-specific bottom navigation bars. 

### 6. User-Role Switching with Mock State
Role switching will be triggered dynamically:
- When a user selects "Coach" during onboarding or toggles role in the settings/profile screen, `MockAuthRepository.selectRole(UserRole.coach)` notifies listeners.
- The router or initial route guard evaluates `selectedRole` and redirects to `/coach/dashboard` for coaches or `/dashboard` for players.

---

## C. Proposed Flutter Folder Architecture

All Phase 2 code will be added directly into the existing `mobile_app/lib/` structure following a clean feature-first architecture:

```
mobile_app/lib/
├── core/
│   ├── l10n/
│   │   ├── app_en.arb
│   │   ├── app_ar.arb
│   │   └── app_tr.arb
│   ├── navigation/
│   │   ├── app_router.dart
│   │   └── routes.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_radii.dart
│   │   ├── app_spacing.dart
│   │   ├── app_theme.dart
│   │   └── app_typography.dart
│   └── widgets/
│       ├── app_badge.dart
│       ├── app_button.dart
│       ├── app_card.dart
│       ├── app_header.dart
│       ├── app_progress_bar.dart
│       ├── app_text_field.dart
│       ├── glassmorphic_container.dart
│       ├── pitch_grid_background.dart
│       └── coach/                       # NEW: Coach-specific shared widgets
│           ├── coach_bottom_navigation_bar.dart
│           ├── coach_header.dart
│           ├── tactical_list_tile.dart
│           ├── interactive_pitch_view.dart
│           └── ai_review_metric_card.dart
├── features/
│   ├── auth_and_roles/                  # Existing auth & role selection screens
│   ├── player_onboarding/               # Existing player onboarding
│   ├── player_dashboard/                # Existing player dashboard & exercises
│   ├── coach_onboarding/                # NEW: Coach Onboarding Feature
│   │   └── presentation/
│   │       ├── coach_profile_setup_screen.dart
│   │       ├── coach_affiliation_setup_screen.dart
│   │       └── coach_team_setup_screen.dart
│   ├── coach_dashboard/                 # NEW: Coach Dashboard Feature
│   │   └── presentation/
│   │       ├── coach_dashboard_screen.dart
│   │       └── coach_notifications_screen.dart
│   ├── coach_teams/                     # NEW: Teams & Players Feature
│   │   └── presentation/
│   │       ├── coach_teams_screen.dart
│   │       ├── coach_team_details_screen.dart
│   │       ├── coach_players_screen.dart
│   │       ├── coach_player_profile_screen.dart
│   │       └── coach_player_progress_screen.dart
│   ├── coach_programs/                  # NEW: Programs & Exercises Feature
│   │   └── presentation/
│   │       ├── coach_programs_screen.dart
│   │       ├── coach_create_program_screen.dart
│   │       ├── coach_exercise_library_screen.dart
│   │       ├── coach_exercise_details_screen.dart
│   │       └── coach_create_exercise_screen.dart
│   ├── coach_assignments/               # NEW: Assignments & Tracking Feature
│   │   └── presentation/
│   │       ├── coach_assign_exercise_screen.dart
│   │       ├── coach_assignment_summary_screen.dart
│   │       ├── coach_execution_tracking_screen.dart
│   │       └── coach_player_exercise_result_screen.dart
│   ├── coach_ai_review/                 # NEW: AI Review Feature
│   │   └── presentation/
│   │       ├── coach_ai_review_queue_screen.dart
│   │       └── coach_ai_review_details_screen.dart
│   └── coach_communication/             # NEW: Invitations & Communication Feature
│       └── presentation/
│           ├── coach_invite_players_screen.dart
│           ├── coach_messages_screen.dart
│           ├── coach_chat_details_screen.dart
│           ├── coach_team_announcement_screen.dart
│           ├── coach_notifications_settings_screen.dart
│           └── coach_profile_screen.dart   # Fallback profile screen
├── models/
│   ├── user_role.dart                   # Existing role enums
│   ├── player_profile.dart              # Existing player profile model
│   ├── exercise.dart                    # Existing exercise model
│   └── coach/                           # NEW: Typed Coach Models
│       ├── coach_profile.dart
│       ├── coach_affiliation.dart
│       ├── team.dart
│       ├── player_summary.dart
│       ├── player_progress.dart
│       ├── training_program.dart
│       ├── exercise_assignment.dart
│       ├── exercise_result.dart
│       ├── ai_review.dart
│       ├── invitation.dart
│       ├── conversation.dart
│       ├── team_announcement.dart
│       └── coach_notification.dart
└── repositories/
    ├── mock_auth_repository.dart        # Existing auth repository
    ├── mock_onboarding_repository.dart  # Existing player onboarding repository
    ├── mock_exercise_repository.dart    # Existing exercise repository
    └── coach/                           # NEW: Mock Coach Repositories
        ├── mock_coach_profile_repository.dart
        ├── mock_team_repository.dart
        ├── mock_player_repository.dart
        ├── mock_program_repository.dart
        ├── mock_coach_exercise_repository.dart
        ├── mock_assignment_repository.dart
        ├── mock_result_repository.dart
        ├── mock_ai_review_repository.dart
        ├── mock_invitation_repository.dart
        ├── mock_message_repository.dart
        ├── mock_announcement_repository.dart
        └── mock_coach_notification_repository.dart
```

---

## D. Navigation Plan

### 1. Approved Coach Bottom Navigation Bar
The approved coach bottom navigation consists of 5 dedicated tabs:
1. **Dashboard** (`/coach/dashboard`): Home dashboard & quick actions.
2. **Teams** (`/coach/teams`): Team rosters & player management.
3. **Programs** (`/coach/programs`): Training programs & exercise library.
4. **Reviews** (`/coach/ai-review`): AI submission review queue.
5. **Profile** (`/coach/profile`): Coach profile, credentials & settings.

### 2. Route Map & Connected Flows

```
[Welcome / Role Selection]
       │
       ▼ (Role: Coach)
[Coach Onboarding Flow]
   ├── /coach/onboarding/profile      (Coach Profile Setup)
   ├── /coach/onboarding/affiliation  (Affiliation Setup)
   └── /coach/onboarding/team         (Initial Team Setup)
       │
       ▼ (Complete Onboarding)
[Coach Main Shell (Bottom Navigation)]
   ├── Tab 1: /coach/dashboard
   │      ├── /coach/notifications
   │      └── Quick Action Shortcuts -> (Assign, Create Program, Review)
   │
   ├── Tab 2: /coach/teams
   │      ├── /coach/teams/details?id=:teamId
   │      ├── /coach/teams/players
   │      │      ├── /coach/teams/players/profile?id=:playerId
   │      │      └── /coach/teams/players/progress?id=:playerId
   │      └── /coach/invite-players
   │
   ├── Tab 3: /coach/programs
   │      ├── /coach/programs/create
   │      ├── /coach/programs/exercise-library
   │      │      ├── /coach/programs/exercise-details?id=:exId
   │      │      └── /coach/programs/create-exercise
   │
   ├── Tab 4: /coach/ai-review
   │      ├── /coach/ai-review/details?id=:reviewId
   │      ├── /coach/assignments/tracking?id=:assignId
   │      ├── /coach/assignments/summary?id=:assignId
   │      └── /coach/assignments/result?id=:resultId
   │
   └── Tab 5: /coach/profile
          ├── /coach/messages
          │      └── /coach/messages/chat?id=:chatId
          ├── /coach/announcements/create
          └── /coach/settings/notifications
```

---

## E. Design-System Mapping

The Coach Stitch Design System (`design_reference_coach/00_design_system/DESIGN.md`) specifies exact color tokens, typography rules, component shapes, and spacing grid that map directly into Flutter:

### 1. Color Palette Mapping (`AppColors`)
- **Primary / Volt Lime**: `primaryContainer` = `#C3F400`, `voltGreenBright` = `#CCFF00`, `voltGreenDim` = `#ABD600`. High-visibility accent for primary CTA buttons, active tab indicators, and metric highlights.
- **Surface Layering**:
  - Background (Level 0): `#131313` / `#0A0A0A`
  - Cards / Containers (Level 1): `#1C1B1B` / `#171717` (`surfaceContainerLow`)
  - Elevated Modals / Dropdowns (Level 2): `#201F1F` / `#262626` (`surfaceContainer`)
  - High Surface: `#2A2A2A` (`surfaceContainerHigh`)
  - Highest Surface: `#353534` (`surfaceContainerHighest`)
- **Typography & Text**:
  - `onSurface` = `#E5E2E1` (Primary high-contrast white text)
  - `onSurfaceVariant` = `#C4C9AC` (Muted secondary text)
  - `outline` = `#8E9379` (Card borders & dividers)

### 2. Typography Mapping (`AppTypography`)
- **Impact / Headlines**: `Archivo Narrow` (Bold 700 / SemiBold 600) — Used for screen titles, metrics, scoreboards, and header labels.
- **Utility / Body**: `Inter` (Regular 400 / Medium 500) — Used for body text, form labels, descriptions, and list item text.
- **Data / Metadata**: `JetBrains Mono` (Medium 500) — Used for timestamps, coordinates, rep counts, and technical badges.
- **Multi-Script Fallbacks**: Integrated with `Noto Sans` for seamless Arabic and Turkish rendering.

### 3. Shape & Radii System (`AppRadii`)
- **Base Elements** (Buttons, Inputs, Small Cards): `8px` (`AppRadii.md` / `0.5rem`)
- **Large Containers** (Modals, Feature Cards): `16px` (`AppRadii.lg` / `1.0rem`)
- **Extra Large Containers**: `24px` (`AppRadii.xl` / `1.5rem`)
- **Status Tags / Pill Badges**: Fully circular `9999px` (`AppRadii.full`)

### 4. Touch Targets & Spacing Grid (`AppSpacing`)
- Mandatory minimum touch target: **48x48px** for all buttons, chips, and tap areas to accommodate sideline/glove use.
- Spacing increments: 8px grid (`8px`, `16px`, `24px`, `32px`).

---

## F. Localization Strategy (EN, AR RTL, TR)

### 1. Principles
- Full string coverage across **English (`en`)**, **Arabic (`ar` RTL)**, and **Turkish (`tr`)** via `app_en.arb`, `app_ar.arb`, and `app_tr.arb`.
- Native Flutter directional mirroring (`Directionality`) automatically handles layout flipping for Arabic RTL without creating duplicate widget trees.
- `Noto Sans Arabic` and `Noto Sans` font fallbacks ensure crisp typography across all three languages.

### 2. Coach Terminology Translation Dictionary

| English Key | English Term | Arabic (RTL) Term | Turkish Term |
|-------------|--------------|-------------------|--------------|
| `coachDashboardTitle` | Coach Dashboard | لوحة تحكم المدرب | Antrenör Gösterge Paneli |
| `coachTeamsTab` | Teams | الفرق | Takımlar |
| `coachProgramsTab` | Programs | البرامج التدريبية | Programlar |
| `coachReviewsTab` | Reviews | المراجعات الذكية | İncelemeler |
| `coachProfileTab` | Profile | الملف الشخصي | Profil |
| `aiReviewQueueTitle` | AI Review Queue | قائمة المراجعة الذكية | Yapay Zeka İnceleme Kuyruğu |
| `executionTrackingTitle` | Execution Tracking | متابعة التنفيذ | Uygulama Takibi |
| `exerciseLibraryTitle` | Exercise Library | مكتبة التمارين | Egzersiz Kütüphanesi |
| `assignExerciseTitle` | Assign Exercise | تعيين تمرين | Egzersiz Ata |
| `coachAffiliationSetup` | Affiliation Setup | إعداد الانتماء المؤسسي | Kurum Bağlantı Ayarı |
| `teamAnnouncement` | Team Announcement | إعلان للفريق | Takım Duyurusu |
| `playerProgressTitle` | Player Progress | تقدم اللاعب | Oyuncu İlerlemesi |
| `programBuilderTitle` | Program Builder | مصمم البرامج التدريبية | Program Oluşturucu |
| `createCustomDrill` | Create Custom Drill | إنشاء تمرين مخصص | Özel Egzersiz Oluştur |
| `rosterCompliance` | Roster Compliance | نسبة التزام الفريق | Kadro Uyum Oranı |

---

## G. Typed Domain Models

The following 20 typed models will be created under `mobile_app/lib/models/coach/`:

```dart
// 1. CoachProfile
class CoachProfile {
  final String id;
  final String fullName;
  final String email;
  final CoachType coachType;
  final String certificationLevel;
  final int yearsOfExperience;
  final String? bio;
  final String? avatarUrl;
  final CoachAffiliation? affiliation;
}

// 2. CoachAffiliation
class CoachAffiliation {
  final String organizationName;
  final OrganizationType organizationType;
  final String roleTitle;
  final String? logoUrl;
}

// 3. Team
class Team {
  final String id;
  final String name;
  final String ageGroup; // e.g. "U17"
  final int rosterCount;
  final String primaryColorHex;
  final List<TrainingGroup> groups;
}

// 4. TrainingGroup
class TrainingGroup {
  final String id;
  final String name;
  final int memberCount;
}

// 5. PlayerSummary
class PlayerSummary {
  final String id;
  final String fullName;
  final String position;
  final int jerseyNumber;
  final String teamId;
  final double complianceRate;
  final String status; // "Active", "Injured", "Resting"
  final String? avatarUrl;
}

// 6. PlayerProgress
class PlayerProgress {
  final String playerId;
  final int completedWorkouts;
  final double overallXp;
  final double attendancePercentage;
  final Map<String, double> skillRadarScores; // e.g. {"Dribbling": 85.0}
  final List<String> recentBadges;
}

// 7. TrainingProgram
class TrainingProgram {
  final String id;
  final String title;
  final String description;
  final int durationWeeks;
  final String difficultyLevel;
  final ProgramStatus status;
  final int participantCount;
  final List<String> exerciseIds;
}

// 8. ProgramStatus (Enum)
enum ProgramStatus { draft, active, archived }

// 9. ProgramParticipant
class ProgramParticipant {
  final String playerId;
  final String teamId;
  final double progressPercentage;
  final DateTime enrolledAt;
}

// 10. ExerciseLibraryItem
class ExerciseLibraryItem {
  final String id;
  final String title;
  final String category; // "Dribbling", "Passing", etc.
  final int durationMinutes;
  final String difficulty;
  final List<String> coachingPoints;
  final List<String> equipmentNeeded;
  final String targetMetric;
  final bool isCustom;
}

// 11. ExerciseAssignment
class ExerciseAssignment {
  final String id;
  final String exerciseId;
  final String teamId;
  final List<String> assignedPlayerIds;
  final DateTime dueDate;
  final int targetReps;
  final AssignmentStatus status;
}

// 12. AssignmentStatus (Enum)
enum AssignmentStatus { pending, inProgress, completed, overdue }

// 13. ExerciseResult
class ExerciseResult {
  final String id;
  final String assignmentId;
  final String playerId;
  final DateTime submittedAt;
  final int completedReps;
  final double scorePercentage;
  final String? coachFeedback;
  final String? voiceNoteUrl;
}

// 14. AIReview
class AIReview {
  final String id;
  final String resultId;
  final String playerId;
  final String exerciseName;
  final double overallScore;
  final double poseAccuracyScore;
  final AIReviewStatus status;
  final List<String> aiSuggestions;
}

// 15. AIReviewStatus (Enum)
enum AIReviewStatus { pendingReview, approved, feedbackProvided }

// 16. Invitation
class Invitation {
  final String code;
  final String teamId;
  final DateTime createdAt;
  final DateTime expiresAt;
  final String status; // "Active", "Expired", "Used"
}

// 17. Conversation
class Conversation {
  final String id;
  final String title;
  final String? participantPlayerId;
  final String? teamId;
  final Message lastMessage;
  final int unreadCount;
}

// 18. Message
class Message {
  final String id;
  final String senderId;
  final String text;
  final DateTime sentAt;
  final String? attachmentUrl;
  final String? voiceNoteUrl;
}

// 19. TeamAnnouncement
class TeamAnnouncement {
  final String id;
  final String teamId;
  final String title;
  final String content;
  final DateTime postedAt;
  final bool isPriority;
}

// 20. CoachNotification
class CoachNotification {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isRead;
  final String category; // "submission", "ai_review", "chat", "system"
}
```

---

## H. Mock Repositories Specification

All repositories strictly extend `ChangeNotifier` to provide reactive, in-memory mock state for UI testing:

1. **`MockCoachProfileRepository`**: Retains current coach profile, handles setup forms updates.
2. **`MockTeamRepository`**: Pre-seeded with mock teams ("U17 Academy Stars", "First Team Pros"), allows team and group creation.
3. **`MockPlayerRepository`**: Pre-seeded with 15+ mock players with stats, rosters, and progress histories.
4. **`MockProgramRepository`**: Pre-seeded with multi-week training programs ("Pre-Season Dribbling Masterclass").
5. **`MockCoachExerciseRepository`**: Pre-seeded with 10+ drills, supports adding new custom drills.
6. **`MockAssignmentRepository`**: Manages drill assignments, filter by team/status.
7. **`MockResultRepository`**: Manages player drill submission attempts and coach feedback entries.
8. **`MockAIReviewRepository`**: Pre-seeded with AI review items awaiting coach feedback.
9. **`MockInvitationRepository`**: Generates and lists active invitation codes.
10. **`MockMessageRepository`**: Pre-seeded with chat threads and messages between coach and players.
11. **`MockAnnouncementRepository`**: Manages team announcement feed.
12. **`MockCoachNotificationRepository`**: Manages notification alerts and preference settings toggles.

---

## I. Missing-Design & Partial-Export Handling

To maintain design authority without inventing unapproved visuals, missing or partial screens in `design_reference_coach` are handled strictly as follows:

1. **`coach_create_program` (Multi-Step Wizard)**:
   - *Status*: The Stitch export contains only **Step 1** (Program Details).
   - *Handling*: The implementation will build a multi-step container with a wizard header. Steps 2 to 5 (Participants, Content, Schedule, Review) will reuse approved design-system form fields, list tiles, and card containers from `design_reference_coach/00_design_system/DESIGN.md` rather than visually divergent layouts.
2. **Missing Arabic RTL & Turkish Dedicated Screens**:
   - *Status*: Export contains English dark masters only.
   - *Handling*: Native Flutter RTL directional mirroring automatically lays out pages seamlessly for Arabic (`ar`), and standard text scaling handles Turkish (`tr`). No separate design files needed.
3. **Missing Main `coach_profile` Destination**:
   - *Status*: `coach_profile_setup` exists for onboarding, but no standalone main profile screen is in the export for bottom tab 5.
   - *Handling*: Build a clean `CoachProfileScreen` utilizing approved `AppCard`, `AppHeader`, and `AppButton` widgets displaying `CoachProfile` data with settings shortcuts and role-switch toggles.
4. **Missing Loading, Empty, Error, and Offline States**:
   - *Status*: No explicit empty/error exports.
   - *Handling*: Standardized reusable components (`AppLoadingIndicator`, `AppEmptyStateCard`, `AppErrorCard`) using `design_reference_coach` color tokens (`#1C1B1B` background, volt green accents) will be rendered when repository lists are empty or loading.

---

## J. Implementation Batches (2A – 2G)

Phase 2 will be executed in **7 sequential, testable batches**:

### Batch 2A: Coach Onboarding & Dashboard
- **Screens**: `coach_profile_setup`, `coach_affiliation_setup`, `coach_team_setup`, `coach_dashboard`, `coach_notifications`.
- **Models**: `CoachProfile`, `CoachAffiliation`, `Team`, `CoachNotification`.
- **Repositories**: `MockCoachProfileRepository`, `MockCoachNotificationRepository`.
- **Shared Widgets**: `CoachBottomNavigationBar`, `CoachHeader`, `QuickActionTile`.
- **Tests**: Onboarding form validation widget tests, Dashboard render test, Navigation shell test.
- **Acceptance Criteria**: Coach onboarding saves profile/team state, navigates to coach dashboard shell; bottom nav bar tab switching works cleanly.

### Batch 2B: Teams & Players
- **Screens**: `coach_teams`, `coach_team_details`, `coach_players`, `coach_player_profile`, `coach_player_progress`.
- **Models**: `Team`, `TrainingGroup`, `PlayerSummary`, `PlayerProgress`.
- **Repositories**: `MockTeamRepository`, `MockPlayerRepository`.
- **Shared Widgets**: `PlayerRosterTile`, `SkillRadarChart`, `MetricProgressCard`.
- **Tests**: Team list widget test, Player profile detail navigation test, Roster search filter test.
- **Acceptance Criteria**: Teams and player lists render mock data correctly; player details and progress radar scores display without clipping.

### Batch 2C: Programs & Exercise Library
- **Screens**: `coach_programs`, `coach_create_program`, `coach_exercise_library`, `coach_exercise_details`, `coach_create_exercise`.
- **Models**: `TrainingProgram`, `ExerciseLibraryItem`, `ProgramParticipant`.
- **Repositories**: `MockProgramRepository`, `MockCoachExerciseRepository`.
- **Shared Widgets**: `ProgramCard`, `DrillCategoryChip`, `MultiStepWizardHeader`.
- **Tests**: Program creation step wizard test, Exercise category filter test, Custom exercise form test.
- **Acceptance Criteria**: Program builder allows navigating step wizard; exercise library filters drills by category and allows creating custom drills.

### Batch 2D: Assignments & Tracking
- **Screens**: `coach_assign_exercise`, `coach_assignment_summary`, `coach_execution_tracking`, `coach_player_exercise_result`.
- **Models**: `ExerciseAssignment`, `ExerciseResult`.
- **Repositories**: `MockAssignmentRepository`, `MockResultRepository`.
- **Shared Widgets**: `AssignmentStatusChip`, `ExecutionTimelineTile`, `CoachFeedbackCard`.
- **Tests**: Assign exercise form test, Execution tracking progress test, Feedback submission test.
- **Acceptance Criteria**: Coaches can assign drills to teams/players; execution tracking lists submission attempts; feedback can be added.

### Batch 2E: AI Review
- **Screens**: `coach_ai_review_queue`, `coach_ai_review_details`.
- **Models**: `AIReview`.
- **Repositories**: `MockAIReviewRepository`.
- **Shared Widgets**: `AIReviewMetricCard`, `PoseOverlayPlaceholder`, `VoiceNotePlaceholder`.
- **Tests**: AI review queue list test, Review detail pose accuracy score test, Feedback action test.
- **Acceptance Criteria**: Queue lists pending AI reviews; details view displays score breakdown, AI suggestions, and coach feedback controls.

### Batch 2F: Invitations & Communication
- **Screens**: `coach_invite_players`, `coach_messages`, `coach_chat_details`, `coach_team_announcement`, `coach_notifications_settings`, `coach_profile`.
- **Models**: `Invitation`, `Conversation`, `Message`, `TeamAnnouncement`.
- **Repositories**: `MockInvitationRepository`, `MockMessageRepository`, `MockAnnouncementRepository`.
- **Shared Widgets**: `ChatBubble`, `InviteCodeCard`, `AnnouncementCard`.
- **Tests**: Invite code generator test, Chat thread messaging test, Announcement posting test.
- **Acceptance Criteria**: Invite codes generate dynamically; messaging thread allows sending mock text messages; announcements post to team feed.

### Batch 2G: Localization, Multi-Language & Verification
- **Audit**: Comprehensive visual verification of all 26 screens across EN, AR (RTL), and TR scripts.
- **Tests**: Full localization key audit, RTL directionality tests, full test suite run (`flutter test`).
- **Commands**: `dart format .`, `flutter analyze`, `flutter test`.
- **Acceptance Criteria**: 0 analyzer warnings/errors, 100% test pass rate, 0 unformatted files, 0 untranslated text strings.

---

## K. Testing Strategy & Verification Plan

### 1. Automated Test Suite Expansion
- **Unit Tests**: Test logic in all 12 mock repositories, data formatting, and model serialization.
- **Widget Tests**: Verify visual rendering, button tap handlers, form field validation, and tab switching across all coach screens.
- **Navigation Tests**: Verify `GoRouter` route resolution, role guards (`selectedRole`), and deep linking parameters.
- **Form State Tests**: Verify state retention across multi-step forms (`coach_create_program`, onboarding setup).
- **Role Shell Tests**: Verify `PlayerShell` vs `CoachShell` active bottom navigation bar rendering.
- **Localization Tests**: Test string key resolution for English, Arabic (RTL mirroring), and Turkish.
- **Regression Tests**: Maintain existing Phase 1 player test suite (21/21 passing) to guarantee zero regressions.

### 2. Manual Verification
- Verification on Android Emulator (e.g. Pixel 6 / 360dp–440dp width) and Chrome Web.
- Test RTL directionality switching at runtime.
- Verify touch targets meet mandatory 48x48px requirement.

---

## L. Risk Assessment & Mitigation Matrix

| Risk | Description | Impact | Mitigation Strategy |
|------|-------------|--------|---------------------|
| **1. Widget Duplication** | Creating separate widgets for player and coach screens. | High | Mandate reuse of `core/widgets/` (`AppButton`, `AppTextField`, `AppCard`) and place coach-only widgets under `core/widgets/coach/`. |
| **2. Navigation Coupling** | Mixing player and coach bottom navigation tabs or routes. | High | Enforce strict role-scoped route definitions (`/coach/*` vs `/dashboard`) and separate navigation shells (`PlayerShell` vs `CoachShell`). |
| **3. Hardcoded Strings** | Adding untranslated raw text in coach screens. | Medium | Enforce strict `.arb` bundle key creation (`l10n.coach...`) for all text labels during development. |
| **4. Overly Large Screen Files** | Bloating presentation files with inline logic. | Medium | Modularize screen layouts into small sub-widgets and keep repository logic inside `repositories/coach/`. |
| **5. Missing Stitch States** | Inventing unapproved visual designs for missing screens. | Medium | Strictly follow approved `00_design_system/DESIGN.md` design tokens and reuse standard card/form components for missing steps. |
| **6. Mock Data Inconsistency** | Disconnected mock data between teams, players, and assignments. | Low | Centralize mock data IDs across repositories so player IDs in `MockPlayerRepository` match `MockAssignmentRepository`. |
| **7. Scope Creep (Backend)** | Accidentally introducing Firebase, real auth, or network HTTP calls. | High | Restrict repository implementations strictly to `ChangeNotifier` in-memory mock state. |
| **8. Phase 1 Regressions** | Breaking existing Phase 1 player screens during coach integration. | Critical | Execute `flutter test` after every implementation batch and ensure 100% test suite pass rate. |
