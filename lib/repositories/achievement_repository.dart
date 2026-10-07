import 'package:sqflite/sqflite.dart';

import '../database/database.dart';

import '../models/achievement/achievement_statistics.dart';
import '../models/achievement/achievement.dart';

class AchievementRepository {
  final AppDatabase database;

  AchievementRepository(this.database);

  Future<AchievementStatistics> loadStatistics() async {
    final result = await database.db.query(
      'achievement_statistics',
      where: 'id = ?',
      whereArgs: [1],
      limit: 1,
    );

    if (result.isEmpty) {
      return const AchievementStatistics();
    }

    final data = result.first;
    return AchievementStatistics(
      consumedPIWO: data['consumedPIWO'] as int? ?? 0,
      showersTaken: data['showersTaken'] as int? ?? 0,
      foodEaten: data['foodEaten'] as int? ?? 0,
      moneyEarned: data['moneyEarned'] as int? ?? 0,
      itemsBought: data['itemsBought'] as int? ?? 0,
      level: data['level'] as int? ?? 1,
      tapGamesWon: data['tapGamesWon'] as int? ?? 0,
      typingGamesWon: data['typingGamesWon'] as int? ?? 0,
      completedTasks: data['completedTasks'] as int? ?? 0,
    );
  }

  Future<void> saveStatistics(AchievementStatistics statistics) async {
    await database.db.insert('achievement_statistics', {
      'id': 1,
      'consumedPIWO': statistics.consumedPIWO,
      'showersTaken': statistics.showersTaken,
      'foodEaten': statistics.foodEaten,
      'moneyEarned': statistics.moneyEarned,
      'itemsBought': statistics.itemsBought,
      'level': statistics.level,
      'tapGamesWon': statistics.tapGamesWon,
      'typingGamesWon': statistics.typingGamesWon,
      'completedTasks': statistics.completedTasks,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<AchievementProgress>> loadProgress() async {
    final result = await database.db.query(
      'achievement_progress',
      orderBy: 'achievementId ASC',
    );

    return result.map((data) {
      final completedAt = data['completedAt'] as int?;

      return AchievementProgress(
        achievementId: data['achievementId'] as String,
        value: data['value'] as int? ?? 0,
        completedMilestones: data['completedMilestones'] as int? ?? 0,
        completedAt: completedAt == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(completedAt),
      );
    }).toList();
  }

  Future<void> saveProgress(AchievementProgress progress) async {
    await database.db.insert('achievement_progress', {
      'achievementId': progress.achievementId,
      'value': progress.value,
      'completedMilestones': progress.completedMilestones,
      'completedAt': progress.completedAt?.millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
