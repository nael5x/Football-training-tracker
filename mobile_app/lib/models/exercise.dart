class Exercise {
  final String id;
  final String title;
  final String? titleAr;
  final String? titleTr;
  final String category;
  final String? categoryAr;
  final String? categoryTr;
  final String duration;
  final String? durationAr;
  final String? durationTr;
  final String difficulty;
  final String? difficultyAr;
  final String? difficultyTr;
  final int xpReward;
  final bool isCompleted;
  final List<String> instructions;
  final List<String>? instructionsAr;
  final List<String>? instructionsTr;
  final List<String> focusAreas;
  final List<String>? focusAreasAr;
  final List<String>? focusAreasTr;

  const Exercise({
    required this.id,
    required this.title,
    this.titleAr,
    this.titleTr,
    required this.category,
    this.categoryAr,
    this.categoryTr,
    required this.duration,
    this.durationAr,
    this.durationTr,
    required this.difficulty,
    this.difficultyAr,
    this.difficultyTr,
    required this.xpReward,
    this.isCompleted = false,
    this.instructions = const [],
    this.instructionsAr,
    this.instructionsTr,
    this.focusAreas = const [],
    this.focusAreasAr,
    this.focusAreasTr,
  });

  String getTitle(String langCode) {
    if (langCode == 'ar' && titleAr != null) return titleAr!;
    if (langCode == 'tr' && titleTr != null) return titleTr!;
    return title;
  }

  String getCategory(String langCode) {
    if (langCode == 'ar' && categoryAr != null) return categoryAr!;
    if (langCode == 'tr' && categoryTr != null) return categoryTr!;
    return category;
  }

  String getDuration(String langCode) {
    if (langCode == 'ar' && durationAr != null) return durationAr!;
    if (langCode == 'tr' && durationTr != null) return durationTr!;
    return duration;
  }

  String getDifficulty(String langCode) {
    if (langCode == 'ar' && difficultyAr != null) return difficultyAr!;
    if (langCode == 'tr' && difficultyTr != null) return difficultyTr!;
    return difficulty;
  }

  List<String> getInstructions(String langCode) {
    if (langCode == 'ar' && instructionsAr != null) return instructionsAr!;
    if (langCode == 'tr' && instructionsTr != null) return instructionsTr!;
    return instructions;
  }

  List<String> getFocusAreas(String langCode) {
    if (langCode == 'ar' && focusAreasAr != null) return focusAreasAr!;
    if (langCode == 'tr' && focusAreasTr != null) return focusAreasTr!;
    return focusAreas;
  }

  Exercise copyWith({
    String? id,
    String? title,
    String? titleAr,
    String? titleTr,
    String? category,
    String? categoryAr,
    String? categoryTr,
    String? duration,
    String? durationAr,
    String? durationTr,
    String? difficulty,
    String? difficultyAr,
    String? difficultyTr,
    int? xpReward,
    bool? isCompleted,
    List<String>? instructions,
    List<String>? instructionsAr,
    List<String>? instructionsTr,
    List<String>? focusAreas,
    List<String>? focusAreasAr,
    List<String>? focusAreasTr,
  }) {
    return Exercise(
      id: id ?? this.id,
      title: title ?? this.title,
      titleAr: titleAr ?? this.titleAr,
      titleTr: titleTr ?? this.titleTr,
      category: category ?? this.category,
      categoryAr: categoryAr ?? this.categoryAr,
      categoryTr: categoryTr ?? this.categoryTr,
      duration: duration ?? this.duration,
      durationAr: durationAr ?? this.durationAr,
      durationTr: durationTr ?? this.durationTr,
      difficulty: difficulty ?? this.difficulty,
      difficultyAr: difficultyAr ?? this.difficultyAr,
      difficultyTr: difficultyTr ?? this.difficultyTr,
      xpReward: xpReward ?? this.xpReward,
      isCompleted: isCompleted ?? this.isCompleted,
      instructions: instructions ?? this.instructions,
      instructionsAr: instructionsAr ?? this.instructionsAr,
      instructionsTr: instructionsTr ?? this.instructionsTr,
      focusAreas: focusAreas ?? this.focusAreas,
      focusAreasAr: focusAreasAr ?? this.focusAreasAr,
      focusAreasTr: focusAreasTr ?? this.focusAreasTr,
    );
  }
}
