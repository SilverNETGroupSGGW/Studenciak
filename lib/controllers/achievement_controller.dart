import '../models/achievement/achievement.dart';
import '../models/achievement/achievement_statistics.dart';
import '../repositories/achievement_repository.dart';
import 'package:flutter/foundation.dart';
import '../models/achievement/achievement_definitions.dart';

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

  Future<void> recordBeerConsumed() async {
    await _updateStatistics(
      _statistics.copyWith(consumedPIWO: _statistics.consumedPIWO + 1),
    );
  }

  Future<void> recordShowerTaken() async {
    await _updateStatistics(
      _statistics.copyWith(showersTaken: _statistics.showersTaken + 1),
    );
  }

  Future<void> recordFoodEaten() async {
    await _updateStatistics(
      _statistics.copyWith(foodEaten: _statistics.foodEaten + 1),
    );
  }

  Future<void> recordMoneyEarned(int amount) async {
    if (amount <= 0) {
      throw ArgumentError.value(amount, 'amount', 'Must be greater than zero.');
    }

    await _updateStatistics(
      _statistics.copyWith(moneyEarned: _statistics.moneyEarned + amount),
    );
  }

  Future<void> recordItemBought() async {
    await _updateStatistics(
      _statistics.copyWith(itemsBought: _statistics.itemsBought + 1),
    );
  }

  Future<void> recordTapGamePlayed() async {
    await _updateStatistics(
      _statistics.copyWith(tapGamesWon: _statistics.tapGamesWon + 1),
    );
  }

  Future<void> recordTypingGamePlayed() async {
    await _updateStatistics(
      _statistics.copyWith(typingGamesWon: _statistics.typingGamesWon + 1),
    );
  }

  Future<void> recordTaskCompleted() async {
    await _updateStatistics(
      _statistics.copyWith(completedTasks: _statistics.completedTasks + 1),
    );
  }

  Future<void> updateLevel(int level) async {
    if (level < 1) {
      throw ArgumentError.value(level, 'level', 'Must be at least one.');
    }
    if (level <= _statistics.level) {
      return;
    }

    await _updateStatistics(_statistics.copyWith(level: level));
  }

  Future<void> _updateStatistics(AchievementStatistics statistics) async {
    _statistics = statistics;
    await repository.saveStatistics(_statistics);

    for (final achievement in achievements) {
      final value = _valueFor(achievement);
      final previous = _progress[achievement.id];
      final progress = _evaluate(achievement, value, previous);

      if (previous == null ||
          previous.value != progress.value ||
          previous.completedMilestones != progress.completedMilestones ||
          previous.completedAt != progress.completedAt) {
        _progress[achievement.id] = progress;
        await repository.saveProgress(progress);
      }
    }

    notifyListeners();
  }

  int _valueFor(Achievement achievement) {
    switch (achievement.id) {
      case 'first_shower':
      case 'showers_taken':
        return _statistics.showersTaken;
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
