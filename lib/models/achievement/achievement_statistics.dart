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
  final int tapGamesWon;
  final int typingGamesWon;

  // university
  final int completedTasks;

  const AchievementStatistics({
    this.consumedPIWO = 0,
    this.showersTaken = 0,
    this.foodEaten = 0,
    this.moneyEarned = 0,
    this.itemsBought = 0,
    this.level = 1,
    this.tapGamesWon = 0,
    this.typingGamesWon = 0,
    this.completedTasks = 0,
  });

  AchievementStatistics copyWith({
    int? consumedPIWO,
    int? showersTaken,
    int? foodEaten,
    int? moneyEarned,
    int? itemsBought,
    int? level,
    int? tapGamesWon,
    int? typingGamesWon,
    int? completedTasks,
  }) {
    return AchievementStatistics(
      consumedPIWO: consumedPIWO ?? this.consumedPIWO,
      showersTaken: showersTaken ?? this.showersTaken,
      foodEaten: foodEaten ?? this.foodEaten,
      moneyEarned: moneyEarned ?? this.moneyEarned,
      itemsBought: itemsBought ?? this.itemsBought,
      level: level ?? this.level,
      tapGamesWon: tapGamesWon ?? this.tapGamesWon,
      typingGamesWon: typingGamesWon ?? this.typingGamesWon,
      completedTasks: completedTasks ?? this.completedTasks,
    );
  }
}