import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'PROJECT NAME'**
  String get appName;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Elevate Your Game'**
  String get welcomeHeadline;

  /// No description provided for @welcomeHeadlineHighlight.
  ///
  /// In en, this message translates to:
  /// **'with AI Coaching'**
  String get welcomeHeadlineHighlight;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Precision analytics and elite development plans tailored to your performance.'**
  String get welcomeDescription;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @orConnectVia.
  ///
  /// In en, this message translates to:
  /// **'Or connect via'**
  String get orConnectVia;

  /// No description provided for @invitationCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation Code'**
  String get invitationCode;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCode;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'ط§ظ„ط¹ط±ط¨ظٹط© (Arabic)'**
  String get arabic;

  /// No description provided for @turkish.
  ///
  /// In en, this message translates to:
  /// **'Tأ¼rkأ§e (Turkish)'**
  String get turkish;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @chooseRole.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Role'**
  String get chooseRole;

  /// No description provided for @chooseRoleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select how you will participate in the platform'**
  String get chooseRoleSubtitle;

  /// No description provided for @playerRole.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get playerRole;

  /// No description provided for @playerRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'Train, track progress, and complete exercises'**
  String get playerRoleDesc;

  /// No description provided for @coachRole.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get coachRole;

  /// No description provided for @coachRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'Create programs and evaluate player performance'**
  String get coachRoleDesc;

  /// No description provided for @scoutRole.
  ///
  /// In en, this message translates to:
  /// **'Scout & Recruiter'**
  String get scoutRole;

  /// No description provided for @scoutRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover talented players and review statistics'**
  String get scoutRoleDesc;

  /// No description provided for @sportsOrgRole.
  ///
  /// In en, this message translates to:
  /// **'Sports Organization'**
  String get sportsOrgRole;

  /// No description provided for @sportsOrgRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage teams, staff, and academy operations'**
  String get sportsOrgRoleDesc;

  /// No description provided for @parentRole.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get parentRole;

  /// No description provided for @parentRoleDesc.
  ///
  /// In en, this message translates to:
  /// **'Monitor progress and support your young player'**
  String get parentRoleDesc;

  /// No description provided for @organizationTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Organization Type'**
  String get organizationTypeTitle;

  /// No description provided for @organizationTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your sports organization structure'**
  String get organizationTypeSubtitle;

  /// No description provided for @academy.
  ///
  /// In en, this message translates to:
  /// **'Football Academy'**
  String get academy;

  /// No description provided for @club.
  ///
  /// In en, this message translates to:
  /// **'Professional Club'**
  String get club;

  /// No description provided for @federation.
  ///
  /// In en, this message translates to:
  /// **'National Federation'**
  String get federation;

  /// No description provided for @school.
  ///
  /// In en, this message translates to:
  /// **'School / University'**
  String get school;

  /// No description provided for @coachTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach Specialization'**
  String get coachTypeTitle;

  /// No description provided for @coachTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your primary coaching role'**
  String get coachTypeSubtitle;

  /// No description provided for @headCoach.
  ///
  /// In en, this message translates to:
  /// **'Head Coach'**
  String get headCoach;

  /// No description provided for @assistantCoach.
  ///
  /// In en, this message translates to:
  /// **'Assistant Coach'**
  String get assistantCoach;

  /// No description provided for @fitnessCoach.
  ///
  /// In en, this message translates to:
  /// **'Fitness & Performance Coach'**
  String get fitnessCoach;

  /// No description provided for @goalkeeperCoach.
  ///
  /// In en, this message translates to:
  /// **'Goalkeeper Coach'**
  String get goalkeeperCoach;

  /// No description provided for @personalDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get personalDetailsTitle;

  /// No description provided for @stepIndicator.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepIndicator(Object current, Object total);

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Alex Morgan'**
  String get fullNameHint;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @dateOfBirthHint.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get dateOfBirthHint;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country / Region'**
  String get country;

  /// No description provided for @countryHint.
  ///
  /// In en, this message translates to:
  /// **'Select country'**
  String get countryHint;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationNumber.
  ///
  /// In en, this message translates to:
  /// **'Must be a valid number'**
  String get validationNumber;

  /// No description provided for @footballProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Football Profile'**
  String get footballProfileTitle;

  /// No description provided for @primaryPosition.
  ///
  /// In en, this message translates to:
  /// **'Primary Position'**
  String get primaryPosition;

  /// No description provided for @secondaryPosition.
  ///
  /// In en, this message translates to:
  /// **'Secondary Position'**
  String get secondaryPosition;

  /// No description provided for @preferredFoot.
  ///
  /// In en, this message translates to:
  /// **'Preferred Foot'**
  String get preferredFoot;

  /// No description provided for @footRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get footRight;

  /// No description provided for @footLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get footLeft;

  /// No description provided for @footBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get footBoth;

  /// No description provided for @posMidfielder.
  ///
  /// In en, this message translates to:
  /// **'Midfielder'**
  String get posMidfielder;

  /// No description provided for @posForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get posForward;

  /// No description provided for @posWinger.
  ///
  /// In en, this message translates to:
  /// **'Winger'**
  String get posWinger;

  /// No description provided for @posDefender.
  ///
  /// In en, this message translates to:
  /// **'Defender'**
  String get posDefender;

  /// No description provided for @posGoalkeeper.
  ///
  /// In en, this message translates to:
  /// **'Goalkeeper'**
  String get posGoalkeeper;

  /// No description provided for @jerseyNumber.
  ///
  /// In en, this message translates to:
  /// **'Jersey Number'**
  String get jerseyNumber;

  /// No description provided for @physicalAttributesTitle.
  ///
  /// In en, this message translates to:
  /// **'Physical Attributes'**
  String get physicalAttributesTitle;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @wingspanCm.
  ///
  /// In en, this message translates to:
  /// **'Wingspan / Reach (cm)'**
  String get wingspanCm;

  /// No description provided for @teamInvitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Team Invitation'**
  String get teamInvitationTitle;

  /// No description provided for @inviteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter invitation code provided by your coach or academy'**
  String get inviteSubtitle;

  /// No description provided for @codeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-Digit Code'**
  String get codeLabel;

  /// No description provided for @codeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 784-912'**
  String get codeHint;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @privacyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Data'**
  String get privacyDataTitle;

  /// No description provided for @shareVideoAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Share Video Analytics with Coaches'**
  String get shareVideoAnalytics;

  /// No description provided for @shareVideoDesc.
  ///
  /// In en, this message translates to:
  /// **'Allows assigned coaches to review your exercise performance'**
  String get shareVideoDesc;

  /// No description provided for @publicLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'Show on Public Leaderboard'**
  String get publicLeaderboard;

  /// No description provided for @publicLeaderboardDesc.
  ///
  /// In en, this message translates to:
  /// **'Display your rank and XP score to scouts and players'**
  String get publicLeaderboardDesc;

  /// No description provided for @completeOnboarding.
  ///
  /// In en, this message translates to:
  /// **'COMPLETE ONBOARDING'**
  String get completeOnboarding;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back,'**
  String get welcomeBack;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @xpPoints.
  ///
  /// In en, this message translates to:
  /// **'XP'**
  String get xpPoints;

  /// No description provided for @todaysGoal.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Goal'**
  String get todaysGoal;

  /// No description provided for @todaysGoalDone.
  ///
  /// In en, this message translates to:
  /// **'3 OF 4 COMPLETED'**
  String get todaysGoalDone;

  /// No description provided for @exercisesCompleted.
  ///
  /// In en, this message translates to:
  /// **'Exercises Completed'**
  String get exercisesCompleted;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'DAILY STREAK'**
  String get streakDays;

  /// No description provided for @fourteenDays.
  ///
  /// In en, this message translates to:
  /// **'14 Days'**
  String get fourteenDays;

  /// No description provided for @todaysExercisesTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Exercises'**
  String get todaysExercisesTitle;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterDribbling.
  ///
  /// In en, this message translates to:
  /// **'Dribbling'**
  String get filterDribbling;

  /// No description provided for @filterPassing.
  ///
  /// In en, this message translates to:
  /// **'Passing'**
  String get filterPassing;

  /// No description provided for @filterShooting.
  ///
  /// In en, this message translates to:
  /// **'Shooting'**
  String get filterShooting;

  /// No description provided for @filterFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get filterFitness;

  /// No description provided for @startExercise.
  ///
  /// In en, this message translates to:
  /// **'Start Exercise'**
  String get startExercise;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @exerciseDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise Details'**
  String get exerciseDetailsTitle;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @keyFocusAreas.
  ///
  /// In en, this message translates to:
  /// **'Key Focus Areas'**
  String get keyFocusAreas;

  /// No description provided for @beginTraining.
  ///
  /// In en, this message translates to:
  /// **'Begin Training'**
  String get beginTraining;

  /// No description provided for @exerciseNotFound.
  ///
  /// In en, this message translates to:
  /// **'Exercise not found'**
  String get exerciseNotFound;

  /// No description provided for @trainingStarted.
  ///
  /// In en, this message translates to:
  /// **'Training started for {title}!'**
  String trainingStarted(Object title);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get navExercises;

  /// No description provided for @navAiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get navAiAssistant;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @coachAffiliationSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Coaching Affiliation Setup'**
  String get coachAffiliationSetupTitle;

  /// No description provided for @coachAffiliationSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your operational model and organization connection'**
  String get coachAffiliationSetupSubtitle;

  /// No description provided for @organizationCoach.
  ///
  /// In en, this message translates to:
  /// **'Organization Coach'**
  String get organizationCoach;

  /// No description provided for @organizationCoachDesc.
  ///
  /// In en, this message translates to:
  /// **'Coaching within a club, academy, federation, or school'**
  String get organizationCoachDesc;

  /// No description provided for @independentCoach.
  ///
  /// In en, this message translates to:
  /// **'Independent Coach'**
  String get independentCoach;

  /// No description provided for @independentCoachDesc.
  ///
  /// In en, this message translates to:
  /// **'Private training, freelancer, or personal clinic'**
  String get independentCoachDesc;

  /// No description provided for @invitationCodeOrg.
  ///
  /// In en, this message translates to:
  /// **'Organization Invitation Code'**
  String get invitationCodeOrg;

  /// No description provided for @invitationCodeOrgHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. METRO-2026'**
  String get invitationCodeOrgHint;

  /// No description provided for @qrPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Scan Organization QR Code'**
  String get qrPlaceholder;

  /// No description provided for @organizationPreview.
  ///
  /// In en, this message translates to:
  /// **'Organization Preview'**
  String get organizationPreview;

  /// No description provided for @roleConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Role Title Confirmation'**
  String get roleConfirmation;

  /// No description provided for @roleConfirmationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Head Youth Coach'**
  String get roleConfirmationHint;

  /// No description provided for @coachingProfileName.
  ///
  /// In en, this message translates to:
  /// **'Coaching Profile / Brand Name'**
  String get coachingProfileName;

  /// No description provided for @coachingProfileNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. NextGen Elite Training'**
  String get coachingProfileNameHint;

  /// No description provided for @trainingLocation.
  ///
  /// In en, this message translates to:
  /// **'Primary Training Location'**
  String get trainingLocation;

  /// No description provided for @trainingLocationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. St. George Park Field 3'**
  String get trainingLocationHint;

  /// No description provided for @targetAgeGroups.
  ///
  /// In en, this message translates to:
  /// **'Target Age Groups'**
  String get targetAgeGroups;

  /// No description provided for @targetAgeGroupsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. U15, U17, U19'**
  String get targetAgeGroupsHint;

  /// No description provided for @playerCapacity.
  ///
  /// In en, this message translates to:
  /// **'Player Capacity Limit'**
  String get playerCapacity;

  /// No description provided for @playerCapacityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 25'**
  String get playerCapacityHint;

  /// No description provided for @firstGroupInfo.
  ///
  /// In en, this message translates to:
  /// **'First Training Group Information'**
  String get firstGroupInfo;

  /// No description provided for @firstGroupInfoHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. U17 Elite Passing Squad'**
  String get firstGroupInfoHint;

  /// No description provided for @coachTeamSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Initial Team Setup'**
  String get coachTeamSetupTitle;

  /// No description provided for @coachTeamSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your first team or training group'**
  String get coachTeamSetupSubtitle;

  /// No description provided for @teamNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Team or Group Name'**
  String get teamNameLabel;

  /// No description provided for @teamNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Metropolitan U17 Academy'**
  String get teamNameHint;

  /// No description provided for @ageGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Age Group'**
  String get ageGroupLabel;

  /// No description provided for @ageGroupHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. U17'**
  String get ageGroupHint;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @categoryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Academy Youth'**
  String get categoryHint;

  /// No description provided for @trainingLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Training Level'**
  String get trainingLevelLabel;

  /// No description provided for @trainingLevelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Elite / Advanced'**
  String get trainingLevelHint;

  /// No description provided for @mainObjectiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Main Tactical Objective'**
  String get mainObjectiveLabel;

  /// No description provided for @mainObjectiveHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. High Pressing & Ball Circulation'**
  String get mainObjectiveHint;

  /// No description provided for @seasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get seasonLabel;

  /// No description provided for @seasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2025/2026'**
  String get seasonHint;

  /// No description provided for @coachNavDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get coachNavDashboard;

  /// No description provided for @coachNavTeams.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get coachNavTeams;

  /// No description provided for @coachNavPrograms.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get coachNavPrograms;

  /// No description provided for @coachNavReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get coachNavReviews;

  /// No description provided for @coachNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get coachNavProfile;

  /// No description provided for @comingPhase2BTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming in Phase 2B'**
  String get comingPhase2BTitle;

  /// No description provided for @comingPhase2BDesc.
  ///
  /// In en, this message translates to:
  /// **'The {feature} feature will be available in Phase 2B.'**
  String comingPhase2BDesc(Object feature);

  /// No description provided for @comingLaterPhaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming in a Later Phase'**
  String get comingLaterPhaseTitle;

  /// No description provided for @comingLaterPhaseDesc.
  ///
  /// In en, this message translates to:
  /// **'The {feature} feature will be available in a later phase.'**
  String comingLaterPhaseDesc(Object feature);

  /// No description provided for @profileUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile Settings Unavailable'**
  String get profileUnavailableTitle;

  /// No description provided for @profileUnavailableDesc.
  ///
  /// In en, this message translates to:
  /// **'Coach profile management is scheduled for the upcoming release.'**
  String get profileUnavailableDesc;

  /// No description provided for @closeButton.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButton;

  /// No description provided for @coachGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome Coach, {name}'**
  String coachGreeting(Object name);

  /// No description provided for @orgLabel.
  ///
  /// In en, this message translates to:
  /// **'Organization:'**
  String get orgLabel;

  /// No description provided for @independentLabel.
  ///
  /// In en, this message translates to:
  /// **'Independent:'**
  String get independentLabel;

  /// No description provided for @assignedTeams.
  ///
  /// In en, this message translates to:
  /// **'Assigned Teams'**
  String get assignedTeams;

  /// No description provided for @activePlayers.
  ///
  /// In en, this message translates to:
  /// **'Active Players'**
  String get activePlayers;

  /// No description provided for @todaysTasks.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Tasks'**
  String get todaysTasks;

  /// No description provided for @pendingExercises.
  ///
  /// In en, this message translates to:
  /// **'Pending Exercises'**
  String get pendingExercises;

  /// No description provided for @overduePlayers.
  ///
  /// In en, this message translates to:
  /// **'Overdue Players'**
  String get overduePlayers;

  /// No description provided for @aiReviewsPending.
  ///
  /// In en, this message translates to:
  /// **'AI Reviews Pending'**
  String get aiReviewsPending;

  /// No description provided for @badgePending.
  ///
  /// In en, this message translates to:
  /// **'{count} Pending'**
  String badgePending(Object count);

  /// No description provided for @healthAlerts.
  ///
  /// In en, this message translates to:
  /// **'Health Alerts'**
  String get healthAlerts;

  /// No description provided for @upcomingFieldTraining.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Field Training'**
  String get upcomingFieldTraining;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @qaAssignExercise.
  ///
  /// In en, this message translates to:
  /// **'Assign Exercise'**
  String get qaAssignExercise;

  /// No description provided for @qaCreateProgram.
  ///
  /// In en, this message translates to:
  /// **'Create Program'**
  String get qaCreateProgram;

  /// No description provided for @qaReviewAi.
  ///
  /// In en, this message translates to:
  /// **'Review AI Video'**
  String get qaReviewAi;

  /// No description provided for @qaInvitePlayer.
  ///
  /// In en, this message translates to:
  /// **'Invite Player'**
  String get qaInvitePlayer;

  /// No description provided for @qaNewAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'New Announcement'**
  String get qaNewAnnouncement;

  /// No description provided for @qaTeamRoster.
  ///
  /// In en, this message translates to:
  /// **'Team Roster'**
  String get qaTeamRoster;

  /// No description provided for @featurePlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Feature Placeholder'**
  String get featurePlaceholderTitle;

  /// No description provided for @featurePlaceholderDesc.
  ///
  /// In en, this message translates to:
  /// **'The action \'{action}\' is coming in Phase 2B.'**
  String featurePlaceholderDesc(Object action);

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark All Read'**
  String get markAllRead;

  /// No description provided for @filterAllNotifs.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllNotifs;

  /// No description provided for @filterUnreadNotifs.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get filterUnreadNotifs;

  /// No description provided for @filterUrgentNotifs.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get filterUrgentNotifs;

  /// No description provided for @filterSubmissionsNotifs.
  ///
  /// In en, this message translates to:
  /// **'Submissions'**
  String get filterSubmissionsNotifs;

  /// No description provided for @filterAiReviewsNotifs.
  ///
  /// In en, this message translates to:
  /// **'AI Reviews'**
  String get filterAiReviewsNotifs;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications found'**
  String get noNotifications;

  /// No description provided for @dashboardMockHealthMsg.
  ///
  /// In en, this message translates to:
  /// **'Marcus Rash reported hamstring tightness post-sprint.'**
  String get dashboardMockHealthMsg;

  /// No description provided for @dashboardMockAiReviewsMsg.
  ///
  /// In en, this message translates to:
  /// **'1 video submission awaiting coach feedback'**
  String get dashboardMockAiReviewsMsg;

  /// No description provided for @dashboardMockTask1Title.
  ///
  /// In en, this message translates to:
  /// **'Field Pitch B: High Pressing Session'**
  String get dashboardMockTask1Title;

  /// No description provided for @dashboardMockTask1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Metropolitan U17 Academy'**
  String get dashboardMockTask1Subtitle;

  /// No description provided for @dashboardMockTask2Title.
  ///
  /// In en, this message translates to:
  /// **'Review AI Movement Analyses'**
  String get dashboardMockTask2Title;

  /// No description provided for @dashboardMockTask2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'1 Pending Video Attempt'**
  String get dashboardMockTask2Subtitle;

  /// No description provided for @dashboardMockTask3Title.
  ///
  /// In en, this message translates to:
  /// **'Tactical Video Briefing'**
  String get dashboardMockTask3Title;

  /// No description provided for @dashboardMockTask3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'All Staff & Group Leaders'**
  String get dashboardMockTask3Subtitle;

  /// No description provided for @dashboardMockUpcomingTime.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow 09:00 AM • Pitch B'**
  String get dashboardMockUpcomingTime;

  /// No description provided for @dashboardMockUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ball Circulation & Defensive Transitions'**
  String get dashboardMockUpcomingTitle;

  /// No description provided for @validationPositiveNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a number greater than 0'**
  String get validationPositiveNumber;

  /// No description provided for @saveAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Save & Continue'**
  String get saveAndContinue;

  /// No description provided for @coachProfileSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach Profile Setup'**
  String get coachProfileSetupTitle;

  /// No description provided for @profilePhotoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Upload Profile Photo'**
  String get profilePhotoPlaceholder;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. +1 555-0192'**
  String get phoneNumberHint;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. +1 555-0192'**
  String get phoneHint;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. coach@example.com'**
  String get emailHint;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @cityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. London'**
  String get cityHint;

  /// No description provided for @preferredLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Preferred Language'**
  String get preferredLanguageLabel;

  /// No description provided for @experienceYearsLabel.
  ///
  /// In en, this message translates to:
  /// **'Years of Experience'**
  String get experienceYearsLabel;

  /// No description provided for @experienceYearsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 5'**
  String get experienceYearsHint;

  /// No description provided for @licensesLabel.
  ///
  /// In en, this message translates to:
  /// **'Coaching Licenses'**
  String get licensesLabel;

  /// No description provided for @licensesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. UEFA A, USSF B'**
  String get licensesHint;

  /// No description provided for @specializationLabel.
  ///
  /// In en, this message translates to:
  /// **'Specialization'**
  String get specializationLabel;

  /// No description provided for @specializationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Tactical Development'**
  String get specializationHint;

  /// No description provided for @bioLabel.
  ///
  /// In en, this message translates to:
  /// **'Professional Bio'**
  String get bioLabel;

  /// No description provided for @bioHint.
  ///
  /// In en, this message translates to:
  /// **'Brief description of your coaching philosophy'**
  String get bioHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
