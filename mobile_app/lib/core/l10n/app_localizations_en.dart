// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'PROJECT NAME';

  @override
  String get welcomeHeadline => 'Elevate Your Game';

  @override
  String get welcomeHeadlineHighlight => 'with AI Coaching';

  @override
  String get welcomeDescription =>
      'Precision analytics and elite development plans tailored to your performance.';

  @override
  String get signIn => 'Sign In';

  @override
  String get createAccount => 'Create Account';

  @override
  String get orConnectVia => 'Or connect via';

  @override
  String get invitationCode => 'Invitation Code';

  @override
  String get scanQrCode => 'Scan QR Code';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية (Arabic)';

  @override
  String get turkish => 'Türkçe (Turkish)';

  @override
  String get continueButton => 'Continue';

  @override
  String get chooseRole => 'Choose Your Role';

  @override
  String get chooseRoleSubtitle =>
      'Select how you will participate in the platform';

  @override
  String get playerRole => 'Player';

  @override
  String get playerRoleDesc => 'Train, track progress, and complete exercises';

  @override
  String get coachRole => 'Coach';

  @override
  String get coachRoleDesc => 'Create programs and evaluate player performance';

  @override
  String get scoutRole => 'Scout & Recruiter';

  @override
  String get scoutRoleDesc => 'Discover talented players and review statistics';

  @override
  String get sportsOrgRole => 'Sports Organization';

  @override
  String get sportsOrgRoleDesc => 'Manage teams, staff, and academy operations';

  @override
  String get parentRole => 'Parent';

  @override
  String get parentRoleDesc => 'Monitor progress and support your young player';

  @override
  String get organizationTypeTitle => 'Organization Type';

  @override
  String get organizationTypeSubtitle =>
      'Select your sports organization structure';

  @override
  String get academy => 'Football Academy';

  @override
  String get club => 'Professional Club';

  @override
  String get federation => 'National Federation';

  @override
  String get school => 'School / University';

  @override
  String get coachTypeTitle => 'Coach Specialization';

  @override
  String get coachTypeSubtitle => 'Select your primary coaching role';

  @override
  String get headCoach => 'Head Coach';

  @override
  String get assistantCoach => 'Assistant Coach';

  @override
  String get fitnessCoach => 'Fitness & Performance Coach';

  @override
  String get goalkeeperCoach => 'Goalkeeper Coach';

  @override
  String get personalDetailsTitle => 'Personal Details';

  @override
  String stepIndicator(Object current, Object total) {
    return 'Step $current of $total';
  }

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'e.g. Alex Morgan';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get dateOfBirthHint => 'YYYY-MM-DD';

  @override
  String get country => 'Country / Region';

  @override
  String get countryHint => 'Select country';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationNumber => 'Must be a valid number';

  @override
  String get footballProfileTitle => 'Football Profile';

  @override
  String get primaryPosition => 'Primary Position';

  @override
  String get secondaryPosition => 'Secondary Position';

  @override
  String get preferredFoot => 'Preferred Foot';

  @override
  String get footRight => 'Right';

  @override
  String get footLeft => 'Left';

  @override
  String get footBoth => 'Both';

  @override
  String get posMidfielder => 'Midfielder';

  @override
  String get posForward => 'Forward';

  @override
  String get posWinger => 'Winger';

  @override
  String get posDefender => 'Defender';

  @override
  String get posGoalkeeper => 'Goalkeeper';

  @override
  String get jerseyNumber => 'Jersey Number';

  @override
  String get physicalAttributesTitle => 'Physical Attributes';

  @override
  String get heightCm => 'Height (cm)';

  @override
  String get weightKg => 'Weight (kg)';

  @override
  String get wingspanCm => 'Wingspan / Reach (cm)';

  @override
  String get teamInvitationTitle => 'Team Invitation';

  @override
  String get inviteSubtitle =>
      'Enter invitation code provided by your coach or academy';

  @override
  String get codeLabel => '6-Digit Code';

  @override
  String get codeHint => 'e.g. 784-912';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get privacyDataTitle => 'Privacy & Data';

  @override
  String get shareVideoAnalytics => 'Share Video Analytics with Coaches';

  @override
  String get shareVideoDesc =>
      'Allows assigned coaches to review your exercise performance';

  @override
  String get publicLeaderboard => 'Show on Public Leaderboard';

  @override
  String get publicLeaderboardDesc =>
      'Display your rank and XP score to scouts and players';

  @override
  String get completeOnboarding => 'Complete Onboarding';

  @override
  String get welcomeBack => 'Welcome back,';

  @override
  String get level => 'Level';

  @override
  String get xpPoints => 'XP';

  @override
  String get todaysGoal => 'Today\'s Goal';

  @override
  String get todaysGoalDone => '3 OF 4 COMPLETED';

  @override
  String get exercisesCompleted => 'Exercises Completed';

  @override
  String get streakDays => 'DAILY STREAK';

  @override
  String get fourteenDays => '14 Days';

  @override
  String get todaysExercisesTitle => 'Today\'s Exercises';

  @override
  String get viewAll => 'View All';

  @override
  String get filterAll => 'All';

  @override
  String get filterDribbling => 'Dribbling';

  @override
  String get filterPassing => 'Passing';

  @override
  String get filterShooting => 'Shooting';

  @override
  String get filterFitness => 'Fitness';

  @override
  String get startExercise => 'Start Exercise';

  @override
  String get completed => 'Completed';

  @override
  String get exerciseDetailsTitle => 'Exercise Details';

  @override
  String get duration => 'Duration';

  @override
  String get difficulty => 'Difficulty';

  @override
  String get category => 'Category';

  @override
  String get instructions => 'Instructions';

  @override
  String get keyFocusAreas => 'Key Focus Areas';

  @override
  String get beginTraining => 'Begin Training';

  @override
  String get exerciseNotFound => 'Exercise not found';

  @override
  String trainingStarted(Object title) {
    return 'Training started for $title!';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navExercises => 'Exercises';

  @override
  String get navAiAssistant => 'AI Assistant';

  @override
  String get navProgress => 'Progress';

  @override
  String get navProfile => 'Profile';
}
