class AchievementStatistics {

  // lifestyle
  final int consumedPIWO;
  final int showersTaken;
  final int foodEaten;

  // economy
  final int moneyEarned;
  final int itemsBought;

  // progression
  final int level;

  // minigames
  final int tapGamesPlayed;
  final int typingGamesPlayed;

  // university
  final int completedTasks;

  const AchievementStatistics({
    this.consumedPIWO = 0,
    this.showersTaken = 0,
    this.foodEaten = 0,
    this.moneyEarned = 0,
    this.itemsBought = 0,
    this.level = 1,
    this.tapGamesPlayed = 0,
    this.typingGamesPlayed = 0,
    this.completedTasks = 0,
  });

  AchievementStatistics copyWith({
    int? consumedPIWO,
    int? showersTaken,
    int? foodEaten,
    int? moneyEarned,
    int? itemsBought,
    int? level,
    int? tapGamesPlayed,
    int? typingGamesPlayed,
    int? completedTasks,
  }) {
    return AchievementStatistics(
      consumedPIWO: consumedPIWO ?? this.consumedPIWO,
      showersTaken: showersTaken ?? this.showersTaken,
      foodEaten: foodEaten ?? this.foodEaten,
      moneyEarned: moneyEarned ?? this.moneyEarned,
      itemsBought: itemsBought ?? this.itemsBought,
      level: level ?? this.level,
      tapGamesPlayed: tapGamesPlayed ?? this.tapGamesPlayed,
      typingGamesPlayed: typingGamesPlayed ?? this.typingGamesPlayed,
      completedTasks: completedTasks ?? this.completedTasks,
    );
  }
}