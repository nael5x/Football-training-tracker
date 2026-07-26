enum CoachAffiliationType { organization, independent }

class CoachAffiliation {
  final CoachAffiliationType type;

  // Organization Coach fields
  final String? invitationCode;
  final String? organizationName;
  final String? roleTitle;
  final String? logoUrl;

  // Independent Coach fields
  final String? profileName;
  final String? trainingLocation;
  final List<String> targetAgeGroups;
  final int playerCapacity;
  final String? firstGroupInfo;

  const CoachAffiliation({
    required this.type,
    this.invitationCode,
    this.organizationName,
    this.roleTitle,
    this.logoUrl,
    this.profileName,
    this.trainingLocation,
    this.targetAgeGroups = const [],
    this.playerCapacity = 0,
    this.firstGroupInfo,
  });

  CoachAffiliation copyWith({
    CoachAffiliationType? type,
    String? invitationCode,
    String? organizationName,
    String? roleTitle,
    String? logoUrl,
    String? profileName,
    String? trainingLocation,
    List<String>? targetAgeGroups,
    int? playerCapacity,
    String? firstGroupInfo,
  }) {
    return CoachAffiliation(
      type: type ?? this.type,
      invitationCode: invitationCode ?? this.invitationCode,
      organizationName: organizationName ?? this.organizationName,
      roleTitle: roleTitle ?? this.roleTitle,
      logoUrl: logoUrl ?? this.logoUrl,
      profileName: profileName ?? this.profileName,
      trainingLocation: trainingLocation ?? this.trainingLocation,
      targetAgeGroups: targetAgeGroups ?? this.targetAgeGroups,
      playerCapacity: playerCapacity ?? this.playerCapacity,
      firstGroupInfo: firstGroupInfo ?? this.firstGroupInfo,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CoachAffiliation &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          invitationCode == other.invitationCode &&
          organizationName == other.organizationName &&
          roleTitle == other.roleTitle &&
          logoUrl == other.logoUrl &&
          profileName == other.profileName &&
          trainingLocation == other.trainingLocation &&
          playerCapacity == other.playerCapacity &&
          firstGroupInfo == other.firstGroupInfo;

  @override
  int get hashCode =>
      type.hashCode ^
      invitationCode.hashCode ^
      organizationName.hashCode ^
      roleTitle.hashCode ^
      logoUrl.hashCode ^
      profileName.hashCode ^
      trainingLocation.hashCode ^
      playerCapacity.hashCode ^
      firstGroupInfo.hashCode;
}
