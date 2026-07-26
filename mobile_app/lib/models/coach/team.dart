class Team {
  final String id;
  final String name;
  final String ageGroup;
  final String category;
  final String trainingLevel;
  final String mainObjective;
  final int capacity;
  final int activePlayerCount;
  final String season;
  final String primaryColorHex;

  const Team({
    required this.id,
    required this.name,
    required this.ageGroup,
    required this.category,
    required this.trainingLevel,
    required this.mainObjective,
    required this.capacity,
    this.activePlayerCount = 0,
    required this.season,
    this.primaryColorHex = '#C3F400',
  });

  Team copyWith({
    String? id,
    String? name,
    String? ageGroup,
    String? category,
    String? trainingLevel,
    String? mainObjective,
    int? capacity,
    int? activePlayerCount,
    String? season,
    String? primaryColorHex,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      ageGroup: ageGroup ?? this.ageGroup,
      category: category ?? this.category,
      trainingLevel: trainingLevel ?? this.trainingLevel,
      mainObjective: mainObjective ?? this.mainObjective,
      capacity: capacity ?? this.capacity,
      activePlayerCount: activePlayerCount ?? this.activePlayerCount,
      season: season ?? this.season,
      primaryColorHex: primaryColorHex ?? this.primaryColorHex,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Team &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          ageGroup == other.ageGroup &&
          category == other.category &&
          trainingLevel == other.trainingLevel &&
          mainObjective == other.mainObjective &&
          capacity == other.capacity &&
          activePlayerCount == other.activePlayerCount &&
          season == other.season &&
          primaryColorHex == other.primaryColorHex;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      ageGroup.hashCode ^
      category.hashCode ^
      trainingLevel.hashCode ^
      mainObjective.hashCode ^
      capacity.hashCode ^
      activePlayerCount.hashCode ^
      season.hashCode ^
      primaryColorHex.hashCode;
}
