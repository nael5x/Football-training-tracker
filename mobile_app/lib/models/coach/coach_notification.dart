enum CoachNotificationType {
  exerciseCompleted,
  deadlineMissed,
  aiReviewRequired,
  playerPainAlert,
  invitationAccepted,
  teamAnnouncement,
}

class CoachNotification {
  final String id;
  final CoachNotificationType type;
  final String title;
  final String titleAr;
  final String titleTr;
  final String body;
  final String bodyAr;
  final String bodyTr;
  final DateTime timestamp;
  final bool isRead;
  final String? playerName;
  final String? teamName;

  const CoachNotification({
    required this.id,
    required this.type,
    required this.title,
    this.titleAr = '',
    this.titleTr = '',
    required this.body,
    this.bodyAr = '',
    this.bodyTr = '',
    required this.timestamp,
    this.isRead = false,
    this.playerName,
    this.teamName,
  });

  CoachNotification copyWith({
    String? id,
    CoachNotificationType? type,
    String? title,
    String? titleAr,
    String? titleTr,
    String? body,
    String? bodyAr,
    String? bodyTr,
    DateTime? timestamp,
    bool? isRead,
    String? playerName,
    String? teamName,
  }) {
    return CoachNotification(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      titleAr: titleAr ?? this.titleAr,
      titleTr: titleTr ?? this.titleTr,
      body: body ?? this.body,
      bodyAr: bodyAr ?? this.bodyAr,
      bodyTr: bodyTr ?? this.bodyTr,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      playerName: playerName ?? this.playerName,
      teamName: teamName ?? this.teamName,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CoachNotification &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          type == other.type &&
          title == other.title &&
          body == other.body &&
          timestamp == other.timestamp &&
          isRead == other.isRead &&
          playerName == other.playerName &&
          teamName == other.teamName;

  @override
  int get hashCode =>
      id.hashCode ^
      type.hashCode ^
      title.hashCode ^
      titleAr.hashCode ^
      titleTr.hashCode ^
      body.hashCode ^
      bodyAr.hashCode ^
      bodyTr.hashCode ^
      timestamp.hashCode ^
      isRead.hashCode ^
      playerName.hashCode ^
      teamName.hashCode;

  String getTitle(String langCode) {
    if (langCode == 'ar' && titleAr.isNotEmpty) return titleAr;
    if (langCode == 'tr' && titleTr.isNotEmpty) return titleTr;
    return title;
  }

  String getBody(String langCode) {
    if (langCode == 'ar' && bodyAr.isNotEmpty) return bodyAr;
    if (langCode == 'tr' && bodyTr.isNotEmpty) return bodyTr;
    return body;
  }
}
