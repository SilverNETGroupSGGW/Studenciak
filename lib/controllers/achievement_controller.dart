import 'package:flutter/foundation.dart';

import '../models/achievement/achievement.dart';
import '../models/achievement/achievement_statistics.dart';
import '../models/achievement/achievement_definitions.dart';

import '../repositories/achievement_repository.dart';

class AchievementController extends ChangeNotifier {
  final AchievementRepository repository;

  AchievementStatistics _statistics = const AchievementStatistics();
  final Map<String, AchievementProgress> _progress = {};

  AchievementStatistics get statistics => _statistics;
  List<Achievement> get achievements => achievementDefinitions;

  AchievementController({required this.repository});

  AchievementProgress? progressFor(String achievementId) {
    return _progress[achievementId];
  }

  Future<void> load() async {
    _statistics = await repository.loadStatistics();

    final savedProgress = await repository.loadProgress();
    _progress
      ..clear()
      ..addEntries(
        savedProgress.map((item) => MapEntry(item.achievementId, item)),
      );

    notifyListeners();
  }

  Future<void> updateStatistics({
    int? showersTakenIncrement,
    int? consumedPIWOIncrement,
    int? foodEatenIncrement,
    int? itemsBoughtIncrement,
    int? completedTasksIncrement,
    int? tapGamesWonIncrement,
    int? typingGamesWonIncrement,
    int? moneyEarnedIncrement,
    int? levelIncrement,
  }) async {
    _statistics = _statistics.copyWith(
      showersTaken: _statistics.showersTaken + (showersTakenIncrement ?? 0),
      consumedPIWO:
          _statistics.consumedPIWO + (consumedPIWOIncrement ?? 0),
      foodEaten: _statistics.foodEaten + (foodEatenIncrement ?? 0),
      itemsBought: _statistics.itemsBought + (itemsBoughtIncrement ?? 0),
      completedTasks:
          _statistics.completedTasks + (completedTasksIncrement ?? 0),
      tapGamesWon: _statistics.tapGamesWon + (tapGamesWonIncrement ?? 0),
      typingGamesWon:
          _statistics.typingGamesWon + (typingGamesWonIncrement ?? 0),
      moneyEarned: _statistics.moneyEarned + (moneyEarnedIncrement ?? 0),
      level: _statistics.level + (levelIncrement ?? 0),
    );

    await _persistStatistics();
  }

  Future<void> syncLevel(int level) async {
    if (_statistics.level == level) return;

    _statistics = _statistics.copyWith(level: level);
    await _persistStatistics();
  }

  Future<void> _persistStatistics() async {
    await repository.saveStatistics(_statistics);

    for (final achievement in achievementDefinitions) {
      final value = _valueFor(achievement);
      final previousProgress = _progress[achievement.id];
      final newProgress = _evaluate(achievement, value, previousProgress);

      if (newProgress != previousProgress) {
        _progress[achievement.id] = newProgress;
        await repository.saveProgress(newProgress);
      }
    }

    notifyListeners();
  }

  int _valueFor(Achievement achievement) {
    switch (achievement.id) {
      case 'first_shower':
      case 'showers_taken':
        return _statistics.showersTaken;
      case 'consumed_piwo':
        return _statistics.consumedPIWO;
      case 'food_eaten':
        return _statistics.foodEaten;
      case 'items_bought':
        return _statistics.itemsBought;
      case 'completed_tasks':
        return _statistics.completedTasks;
      case 'tap_games_won':
        return _statistics.tapGamesWon;
      case 'typing_games_won':
        return _statistics.typingGamesWon;
      case 'money_earned':
        return _statistics.moneyEarned;
      case 'level_reached':
        return _statistics.level;
      default:
        return 0;
    }
  }

  AchievementProgress _evaluate(
    Achievement achievement,
    int value,
    AchievementProgress? previous,
  ) {
    final completedMilestones = achievement.milestones
        .where((milestone) => value >= milestone)
        .length;

    return AchievementProgress(
      achievementId: achievement.id,
      value: value,
      completedMilestones: completedMilestones,
      completedAt: completedMilestones == achievement.milestones.length
          ? previous?.completedAt ?? DateTime.now()
          : null,
    );
  }
}
