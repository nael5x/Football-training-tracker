class PlayerProfile {
  final String fullName;
  final String dateOfBirth;
  final String country;
  final String primaryPosition;
  final String secondaryPosition;
  final String preferredFoot;
  final int jerseyNumber;
  final double heightCm;
  final double weightKg;
  final double wingspanCm;
  final String invitationCode;
  final bool shareVideoAnalytics;
  final bool showPublicLeaderboard;

  const PlayerProfile({
    this.fullName = '',
    this.dateOfBirth = '',
    this.country = '',
    this.primaryPosition = 'Midfielder',
    this.secondaryPosition = 'Winger',
    this.preferredFoot = 'Right',
    this.jerseyNumber = 10,
    this.heightCm = 178.0,
    this.weightKg = 72.0,
    this.wingspanCm = 180.0,
    this.invitationCode = '',
    this.shareVideoAnalytics = true,
    this.showPublicLeaderboard = true,
  });

  PlayerProfile copyWith({
    String? fullName,
    String? dateOfBirth,
    String? country,
    String? primaryPosition,
    String? secondaryPosition,
    String? preferredFoot,
    int? jerseyNumber,
    double? heightCm,
    double? weightKg,
    double? wingspanCm,
    String? invitationCode,
    bool? shareVideoAnalytics,
    bool? showPublicLeaderboard,
  }) {
    return PlayerProfile(
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      country: country ?? this.country,
      primaryPosition: primaryPosition ?? this.primaryPosition,
      secondaryPosition: secondaryPosition ?? this.secondaryPosition,
      preferredFoot: preferredFoot ?? this.preferredFoot,
      jerseyNumber: jerseyNumber ?? this.jerseyNumber,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      wingspanCm: wingspanCm ?? this.wingspanCm,
      invitationCode: invitationCode ?? this.invitationCode,
      shareVideoAnalytics: shareVideoAnalytics ?? this.shareVideoAnalytics,
      showPublicLeaderboard:
          showPublicLeaderboard ?? this.showPublicLeaderboard,
    );
  }
}
