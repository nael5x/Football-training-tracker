import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/coach/coach_shell.dart';
import '../../features/auth_and_roles/presentation/coach_type_selection_screen.dart';
import '../../features/auth_and_roles/presentation/language_selection_screen.dart';
import '../../features/auth_and_roles/presentation/organization_type_selection_screen.dart';
import '../../features/auth_and_roles/presentation/role_selection_screen.dart';
import '../../features/auth_and_roles/presentation/welcome_screen.dart';
import '../../features/coach_dashboard/presentation/coach_notifications_screen.dart';
import '../../features/coach_onboarding/presentation/coach_affiliation_setup_screen.dart';
import '../../features/coach_onboarding/presentation/coach_profile_setup_screen.dart';
import '../../features/coach_onboarding/presentation/coach_team_setup_screen.dart';
import '../../features/player_dashboard/presentation/exercise_details_screen.dart';
import '../../features/player_dashboard/presentation/player_dashboard_screen.dart';
import '../../features/player_dashboard/presentation/player_exercises_screen.dart';
import '../../features/player_onboarding/presentation/onboarding_football_screen.dart';
import '../../features/player_onboarding/presentation/onboarding_invitation_screen.dart';
import '../../features/player_onboarding/presentation/onboarding_personal_screen.dart';
import '../../features/player_onboarding/presentation/onboarding_physical_screen.dart';
import '../../features/player_onboarding/presentation/onboarding_privacy_screen.dart';
import 'routes.dart';

GoRouter createRouter({
  String initialLocation = AppRoutes.welcome,
  GlobalKey<NavigatorState>? navigatorKey,
}) {
  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.languageSelection,
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.roleSelection,
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.organizationTypeSelection,
        builder: (context, state) => const OrganizationTypeSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.coachTypeSelection,
        builder: (context, state) => const CoachTypeSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPersonal,
        builder: (context, state) => const OnboardingPersonalScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingFootball,
        builder: (context, state) => const OnboardingFootballScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPhysical,
        builder: (context, state) => const OnboardingPhysicalScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingInvitation,
        builder: (context, state) => const OnboardingInvitationScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPrivacy,
        builder: (context, state) => const OnboardingPrivacyScreen(),
      ),
      GoRoute(
        path: AppRoutes.playerDashboard,
        builder: (context, state) => const PlayerDashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.playerExercises,
        builder: (context, state) => const PlayerExercisesScreen(),
      ),
      GoRoute(
        path: AppRoutes.exerciseDetails,
        builder: (context, state) {
          final id = state.uri.queryParameters['id'] ?? 'ex-01';
          return ExerciseDetailsScreen(exerciseId: id);
        },
      ),

      // Phase 2A Coach Routes
      GoRoute(
        path: AppRoutes.coachProfileSetup,
        builder: (context, state) => const CoachProfileSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.coachAffiliationSetup,
        builder: (context, state) => const CoachAffiliationSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.coachTeamSetup,
        builder: (context, state) => const CoachTeamSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.coachDashboard,
        builder: (context, state) => const CoachShell(),
      ),
      GoRoute(
        path: AppRoutes.coachNotifications,
        builder: (context, state) => const CoachNotificationsScreen(),
      ),
    ],
  );
}

final GoRouter appRouter = createRouter();
