import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pou_student/controllers/achievement_controller.dart';
import 'package:pou_student/models/achievement/achievement.dart';
import 'package:pou_student/models/achievement/achievement_definitions.dart';
import 'package:pou_student/models/achievement/achievement_statistics.dart';
import 'package:pou_student/models/item/consumable/zabka_box.dart';

import 'helpers/test_helpers.dart';
import 'mocks/achievement_repository_mock.dart';

void main() {
  late MockAchievementRepository repo;
  late AchievementController achievements;

  setUpAll(registerTestFallbacks);
  setUp(() {
    repo = MockAchievementRepository();
    when(() => repo.saveStatistics(any())).thenAnswer((_) async {});
    when(() => repo.saveProgress(any())).thenAnswer((_) async {});
    achievements = AchievementController(repository: repo);
  });

  test('there are 10 achievements with increasing milestones', () {
    expect(achievementDefinitions, hasLength(10));
    expect(achievementDefinitions.map((a) => a.id).toSet(), hasLength(10));
    for (final a in achievementDefinitions) {
      final sorted = [...a.milestones]..sort();
      expect(a.milestones, sorted, reason: a.id);
    }
  });

  test('milestones are counted as the statistic grows', () async {
    await achievements.updateStatistics(foodEatenIncrement: 4);
    expect(achievements.progressFor('food_eaten')!.completedMilestones, 0);

    await achievements.updateStatistics(foodEatenIncrement: 1);
    final p = achievements.progressFor('food_eaten')!;
    expect(p.value, 5);
    expect(p.completedMilestones, 1);
    expect(p.completedAt, isNull);
  });

  test('completing the last milestone stamps completedAt once', () async {
    await achievements.updateStatistics(showersTakenIncrement: 1);
    final first = achievements.progressFor('first_shower')!;
    expect(first.completedMilestones, 1);
    expect(first.completedAt, isNotNull);

    await achievements.updateStatistics(showersTakenIncrement: 1);
    expect(
      achievements.progressFor('first_shower')!.completedAt,
      first.completedAt,
    );
    expect(achievements.progressFor('showers_taken')!.completedAt, isNull);
  });

  test('statistics are persisted on every update', () async {
    await achievements.updateStatistics(itemsBoughtIncrement: 2);

    final saved =
        verify(() => repo.saveStatistics(captureAny())).captured.single
            as AchievementStatistics;
    expect(saved.itemsBought, 2);
  });

  test('syncLevel stores a new level and ignores the same one', () async {
    await achievements.syncLevel(5);
    expect(achievements.statistics.level, 5);
    expect(achievements.progressFor('level_reached')!.completedMilestones, 2);

    clearInteractions(repo);
    await achievements.syncLevel(5);
    verifyNever(() => repo.saveStatistics(any()));
  });

  test('load restores statistics and progress from the repository', () async {
    when(
      () => repo.loadStatistics(),
    ).thenAnswer((_) async => const AchievementStatistics(tapGamesWon: 12));
    when(() => repo.loadProgress()).thenAnswer(
      (_) async => [
        const AchievementProgress(
          achievementId: 'tap_games_won',
          value: 12,
          completedMilestones: 2,
        ),
      ],
    );

    await achievements.load();

    expect(achievements.statistics.tapGamesWon, 12);
    expect(achievements.progressFor('tap_games_won')!.completedMilestones, 2);
  });

  group('driven by the game', () {
    late ControllerHarness h;

    setUp(() {
      setUpFakeNotifications();
      h = ControllerHarness();
    });
    tearDown(() {
      h.controller.dispose();
      tearDownFakeNotifications();
    });

    test('a level-up is synced to the level achievement', () async {
      await h.seed(makePou(experience: 40));
      await h.controller.consumeItem(const ZabkaBox());

      expect(h.pou.level, 2);
      expect(h.achievements.statistics.level, 2);
      expect(
        h.achievements.progressFor('level_reached')!.completedMilestones,
        1,
      );
    });

    test(
      'money from minigames counts as money earned, spending does not',
      () async {
        await h.seed(makePou(money: 100));
        await h.controller.receiveGameRewards(120, 0);
        await h.controller.savePou(h.pou.copyWith(money: 50));

        expect(h.achievements.statistics.moneyEarned, 120);
        expect(
          h.achievements.progressFor('money_earned')!.completedMilestones,
          1,
        );
      },
    );

    test('starting a shower counts once, staying in it does not', () async {
      await h.seed(makePou());
      await h.controller.switchShowerState(true);
      await h.controller.switchShowerState(true);

      expect(h.achievements.statistics.showersTaken, 1);
    });
  });

  group('BUG: unchanged achievement progress is written again', () {
    // AchievementProgress has no ==, so `newProgress != previousProgress` in
    // _persistStatistics is always true.
    test(
      'an update that changes nothing should not rewrite progress',
      () async {
        await achievements.updateStatistics();
        clearInteractions(repo);

        await achievements.updateStatistics();

        verifyNever(() => repo.saveProgress(any()));
      },
      skip: 'BUG: all 10 progress rows are rewritten on every update',
    );
  });
}
