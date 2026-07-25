import 'package:flutter/material.dart';
import '../models/player_profile.dart';

class MockOnboardingRepository extends ChangeNotifier {
  PlayerProfile _profile = const PlayerProfile();

  PlayerProfile get profile => _profile;

  void updatePersonalDetails({
    required String fullName,
    required String dateOfBirth,
    required String country,
  }) {
    _profile = _profile.copyWith(
      fullName: fullName,
      dateOfBirth: dateOfBirth,
      country: country,
    );
    notifyListeners();
  }

  void updateFootballProfile({
    required String primaryPosition,
    required String secondaryPosition,
    required String preferredFoot,
    required int jerseyNumber,
  }) {
    _profile = _profile.copyWith(
      primaryPosition: primaryPosition,
      secondaryPosition: secondaryPosition,
      preferredFoot: preferredFoot,
      jerseyNumber: jerseyNumber,
    );
    notifyListeners();
  }

  void updatePhysicalAttributes({
    required double heightCm,
    required double weightKg,
    required double wingspanCm,
  }) {
    _profile = _profile.copyWith(
      heightCm: heightCm,
      weightKg: weightKg,
      wingspanCm: wingspanCm,
    );
    notifyListeners();
  }

  void updateInvitationCode(String code) {
    _profile = _profile.copyWith(invitationCode: code);
    notifyListeners();
  }

  void updatePrivacySettings({
    required bool shareVideoAnalytics,
    required bool showPublicLeaderboard,
  }) {
    _profile = _profile.copyWith(
      shareVideoAnalytics: shareVideoAnalytics,
      showPublicLeaderboard: showPublicLeaderboard,
    );
    notifyListeners();
  }
}
