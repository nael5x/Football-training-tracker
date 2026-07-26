class AppRoutes {
  AppRoutes._();

  static const String welcome = '/';
  static const String languageSelection = '/language-selection';
  static const String roleSelection = '/role-selection';
  static const String organizationTypeSelection =
      '/organization-type-selection';
  static const String coachTypeSelection = '/coach-type-selection';

  static const String onboardingPersonal = '/onboarding/personal';
  static const String onboardingFootball = '/onboarding/football';
  static const String onboardingPhysical = '/onboarding/physical';
  static const String onboardingInvitation = '/onboarding/invitation';
  static const String onboardingPrivacy = '/onboarding/privacy';

  static const String playerDashboard = '/dashboard';
  static const String playerExercises = '/exercises';
  static const String exerciseDetails = '/exercises/details';

  // Phase 2A Coach Routes
  static const String coachProfileSetup = '/coach/onboarding/profile';
  static const String coachAffiliationSetup = '/coach/onboarding/affiliation';
  static const String coachTeamSetup = '/coach/onboarding/team';
  static const String coachDashboard = '/coach/dashboard';
  static const String coachNotifications = '/coach/notifications';
}
