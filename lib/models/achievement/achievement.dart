class Achievement {

  final String id;
  final String title;
  final AchievementType type;
  final String description;
  final List<int> milestones;

  const Achievement({
    required this.id,
    required this.title,
    required this.type,
    required this.description,
    required this.milestones,
  });
}

class AchievementProgress {
  
  final String achievementId;
  final int value;
  final int completedMilestones;
  final DateTime? completedAt;

  const AchievementProgress({
    required this.achievementId,
    required this.value,
    required this.completedMilestones,
    this.completedAt,
  });
}

enum AchievementType {
    lifestyle,
    economy,
    progression,
    minigames,
    university,
}
