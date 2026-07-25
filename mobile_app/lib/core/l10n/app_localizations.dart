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
  /// **'العربية (Arabic)'**
  String get arabic;

  /// No description provided for @turkish.
  ///
  /// In en, this message translates to:
  /// **'Türkçe (Turkish)'**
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
  /// **'Complete Onboarding'**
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
