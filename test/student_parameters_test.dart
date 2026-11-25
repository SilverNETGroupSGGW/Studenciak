import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pou_student/config/model_config.dart';
import 'package:pou_student/helpers/daily_task_generator.dart';
import 'package:pou_student/models/item/consumable/apple.dart';
import 'package:pou_student/models/item/consumable/beer.dart';
import 'package:pou_student/models/item/consumable/burger.dart';
import 'package:pou_student/models/item/consumable/monster_zielony.dart';

import 'helpers/test_helpers.dart';

void main() {
  late ControllerHarness h;

  setUpAll(registerTestFallbacks);
  setUp(() {
    setUpFakeNotifications();
    h = ControllerHarness();
  });
  tearDown(() {
    h.controller.dispose();
    tearDownFakeNotifications();
  });

  group('time decay (awake)', () {
    test('60 minutes lower hunger, happiness, energy, cleanliness and '
        'education by 10 each and raise stress', () async {
      await h.seed(makePou(lastUpdated: minutesAgo(60)));
      await h.controller.applyTimeDecay();

      final p = h.pou;
      expect(p.hunger, 40);
      expect(p.happiness, 40);
      expect(p.energy, 40);
      expect(p.cleanliness, 40);
      expect(p.education, 40);
      expect(p.stress, 55);
      expect(p.caffeine, 0);
      expect(p.beer, 0);
      expect(p.hp, 80);
      expect(p.weight, 80);
      expect(DateTime.now().difference(p.lastUpdated).inSeconds, lessThan(5));
      verify(() => h.pouRepository.savePou(any())).called(1);
    });

    test('less than a minute elapsed changes nothing', () async {
      await h.seed(makePou());
      await h.controller.applyTimeDecay();

      expect(h.pou.hunger, 50);
      verifyNever(() => h.pouRepository.savePou(any()));
    });

    test('caffeine drops 1 per minute and beer 2 per 3 minutes', () async {
      await h.seed(
        makePou(caffeine: 50, beer: 50, lastUpdated: minutesAgo(30)),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.caffeine, 20);
      expect(h.pou.beer, 30);
    });

    test('values never drop below 0', () async {
      await h.seed(
        makePou(
          hunger: 3,
          happiness: 3,
          energy: 3,
          cleanliness: 3,
          education: 3,
          lastUpdated: minutesAgo(600),
        ),
      );
      await h.controller.applyTimeDecay();

      final p = h.pou;
      expect(p.hunger, 0);
      expect(p.happiness, 0);
      expect(p.energy, 0);
      expect(p.cleanliness, 0);
      expect(p.education, 0);
    });
  });

  group('stress', () {
    test(
      'high caffeine (>70) and low beer (<20) make stress grow 4x faster',
      () async {
        await h.seed(
          makePou(
            caffeine: 80,
            beer: 10,
            stress: 40,
            lastUpdated: minutesAgo(20),
          ),
        );
        await h.controller.applyTimeDecay();

        expect(h.pou.stress, 40 + (20 * 4) ~/ 4);
      },
    );

    test('happiness above 60 makes stress fall', () async {
      await h.seed(
        makePou(happiness: 70, stress: 40, lastUpdated: minutesAgo(20)),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.stress, 35);
    });

    test('stress is capped at 100', () async {
      await h.seed(
        makePou(
          caffeine: 100,
          beer: 0,
          stress: 90,
          lastUpdated: minutesAgo(120),
        ),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.stress, ModelConfig.maxStress);
    });
  });

  group('starvation and weight', () {
    test('hunger below 30 makes the student lose weight', () async {
      await h.seed(makePou(hunger: 25, lastUpdated: minutesAgo(60)));
      await h.controller.applyTimeDecay();

      expect(h.pou.hunger, 15);
      // severity (30-15)/30 = 0.5 -> ceil(60 * 0.5 / 20) = 2
      expect(h.pou.weight, 78);
      expect(h.pou.hp, 80);
    });

    test('hunger at 0 also costs health and happiness', () async {
      await h.seed(makePou(hunger: 5, lastUpdated: minutesAgo(120)));
      await h.controller.applyTimeDecay();

      expect(h.pou.hunger, 0);
      expect(h.pou.weight, 74);
      expect(h.pou.hp, 74);
      expect(h.pou.happiness, 50 - 20 - 12);
    });

    test('weight never drops below 30 and health never below 0', () async {
      await h.seed(
        makePou(hunger: 0, weight: 32, lastUpdated: minutesAgo(600)),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.weight, 30);
      expect(h.pou.hp, 0);
    });

    for (final weight in [50, 120]) {
      test(
        'weight $weight (outside 55..110) costs 1 hp per 10 minutes',
        () async {
          await h.seed(makePou(weight: weight, lastUpdated: minutesAgo(60)));
          await h.controller.applyTimeDecay();

          expect(h.pou.hp, 74);
        },
      );
    }
  });

  group('sleeping', () {
    test('energy regenerates 5 per minute and stress falls', () async {
      await h.seed(
        makePou(isSleeping: true, energy: 50, lastUpdated: minutesAgo(6)),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.energy, 80);
      expect(h.pou.stress, 39);
      expect(h.pou.hunger, 49);
      expect(h.pou.isSleeping, isTrue);
    });

    test('energy is capped at 100; the student wakes on the next update '
        'after reaching it', () async {
      await h.seed(
        makePou(isSleeping: true, energy: 90, lastUpdated: minutesAgo(60)),
      );
      await h.controller.applyTimeDecay();
      expect(h.pou.energy, 100);
      expect(h.pou.isSleeping, isTrue);

      await h.seed(h.pou.copyWith(lastUpdated: minutesAgo(1)));
      await h.controller.applyTimeDecay();
      expect(h.pou.isSleeping, isFalse);
    });

    test('switchSleepState sets and toggles the sleep flag', () async {
      await h.seed(makePou());

      await h.controller.switchSleepState(true);
      expect(h.pou.isSleeping, isTrue);

      await h.controller.switchSleepState(null);
      expect(h.pou.isSleeping, isFalse);
    });
  });

  group('washing', () {
    test('showering raises cleanliness 1 per minute', () async {
      await h.seed(makePou(isTakingShower: true, lastUpdated: minutesAgo(10)));
      await h.controller.applyTimeDecay();

      expect(h.pou.cleanliness, 60);
    });

    test('soap bubbles make the shower 5x faster, capped at 100', () async {
      await h.seed(makePou(isTakingShower: true, lastUpdated: minutesAgo(8)));
      h.controller.setBubblesState(true);
      await h.controller.applyTimeDecay();

      expect(h.pou.cleanliness, 90);

      await h.seed(h.pou.copyWith(lastUpdated: minutesAgo(8)));
      await h.controller.applyTimeDecay();
      expect(h.pou.cleanliness, ModelConfig.maxCleanliness);
    });

    test('turning the shower off clears the bubbles', () async {
      await h.seed(makePou());

      await h.controller.switchShowerState(true);
      h.controller.setBubblesState(true);
      expect(h.pou.isTakingShower, isTrue);

      await h.controller.switchShowerState(false);
      expect(h.pou.isTakingShower, isFalse);
      expect(h.controller.hasBubbles, isFalse);
    });
  });

  group('eating', () {
    test('a burger applies its effect', () async {
      await h.seed(makePou());
      await h.controller.consumeItem(const Burger());

      final p = h.pou;
      expect(p.hunger, 80);
      expect(p.energy, 60);
      expect(p.happiness, 55);
      expect(p.weight, 85);
      expect(p.experience, 7);
    });

    test('a beer raises beer level and lowers stress and energy', () async {
      await h.seed(makePou());
      await h.controller.consumeItem(const Beer());

      final p = h.pou;
      expect(p.beer, 60);
      expect(p.stress, 20);
      expect(p.energy, 45);
      expect(p.happiness, 65);
    });

    test('an energy drink adds caffeine', () async {
      await h.seed(makePou(caffeine: 0));
      await h.controller.consumeItem(const MonsterZielony());

      expect(h.pou.caffeine, 30);
      expect(h.pou.energy, 80);
    });

    test('effects are clamped to 0..max', () async {
      await h.seed(makePou(hunger: 95, energy: 3, stress: 10, beer: 90));
      await h.controller.consumeItem(const Burger());
      expect(h.pou.hunger, ModelConfig.maxHunger);

      await h.controller.consumeItem(const Beer());
      expect(h.pou.energy, 8);
      expect(h.pou.stress, 0);
      expect(h.pou.beer, ModelConfig.maxBeer);
    });
  });

  group('studying and minigame rewards', () {
    test('rewards add money, experience and education', () async {
      await h.seed(makePou(money: 100, education: 40));
      await h.controller.receiveGameRewards(15, 10, educationGain: 20);

      expect(h.pou.money, 115);
      expect(h.pou.experience, 10);
      expect(h.pou.education, 60);
      expect(h.pou.energy, 50);
    });

    test('education above 100 is paid for with energy', () async {
      await h.seed(makePou(education: 90, energy: 50));
      await h.controller.receiveGameRewards(0, 0, educationGain: 25);

      expect(h.pou.education, 100);
      expect(h.pou.energy, 35);
    });
  });

  group('experience and levels', () {
    test('level n needs 50 * n^1.7 total experience', () {
      expect(h.controller.experienceForLevel(1), 50);
      expect(h.controller.experienceForLevel(2), closeTo(162.45, 0.01));
      expect(h.controller.experienceForLevel(3), closeTo(323.65, 0.01));
    });

    test('crossing the threshold levels up, staying below does not', () async {
      await h.seed(makePou(experience: 45));
      expect(h.controller.handleExperienceGain(4), (49, 1));
      expect(h.controller.handleExperienceGain(5), (50, 2));
    });

    test('a big gain can skip several levels', () async {
      await h.seed(makePou());
      expect(h.controller.handleExperienceGain(400), (400, 4));
    });

    test('eating can level the student up', () async {
      await h.seed(makePou(experience: 48));
      await h.controller.consumeItem(const Apple());

      expect(h.pou.level, 2);
      expect(h.pou.experience, 53);
    });
  });

  group('daily task', () {
    DateTime yesterday() => DateTime.now().subtract(const Duration(days: 1));

    test(
      'a passed task gives 80 xp, clears stress and resets the task',
      () async {
        await h.seed(
          makePou(
            taskDate: yesterday(),
            taskType: 3,
            lastUpdated: minutesAgo(1),
          ),
        );
        await h.controller.applyTimeDecay();

        final p = h.pou;
        expect(p.experience, 80);
        expect(p.level, 2);
        expect(p.stress, 0);
        expect(p.taskType, -1);
        expect(p.taskDate, isNull);
        expect(h.achievements.statistics.completedTasks, 1);
      },
    );

    test('a failed task adds 40 stress', () async {
      await h.seed(
        makePou(
          taskDate: yesterday(),
          taskType: 1,
          taskTarget1: 100,
          taskProgress: 30,
          lastUpdated: minutesAgo(1),
        ),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.stress, 80);
      expect(h.pou.experience, 0);
      expect(h.achievements.statistics.completedTasks, 0);
    });

    test('the money task counts money earned in minigames', () async {
      await h.seed(
        makePou(taskDate: DateTime.now(), taskType: 1, taskTarget1: 50),
      );
      await h.controller.receiveGameRewards(20, 0);
      await h.controller.receiveGameRewards(35, 0);

      expect(h.pou.taskProgress, 55);
    });

    test('the exam task fails once education drops below the target', () async {
      await h.seed(
        makePou(
          taskDate: DateTime.now(),
          taskType: 0,
          taskTarget1: 45,
          taskThresholdReached: true,
          education: 50,
          lastUpdated: minutesAgo(60),
        ),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.education, 40);
      expect(h.pou.taskFailed, isTrue);
    });

    test(
      'the exam task fails after drinking more beers than allowed',
      () async {
        await h.seed(
          makePou(
            taskDate: DateTime.now(),
            taskType: 0,
            taskTarget1: 50,
            taskTarget2: 1,
          ),
        );
        await h.controller.consumeItem(const Beer());
        expect(h.pou.taskFailed, isFalse);

        await h.controller.consumeItem(const Beer());
        expect(h.pou.taskProgress, 2);
        expect(h.pou.taskFailed, isTrue);
      },
    );

    test('the hygiene task records reaching the cleanliness target', () async {
      await h.seed(
        makePou(
          taskDate: DateTime.now(),
          taskType: 2,
          taskTarget1: 55,
          cleanliness: 50,
          isTakingShower: true,
          lastUpdated: minutesAgo(10),
        ),
      );
      await h.controller.applyTimeDecay();

      expect(h.pou.cleanliness, 60);
      expect(h.pou.taskThresholdReached, isTrue);
    });

    // assignNewDailyTask reads the wall clock directly, so only the branch for
    // the current hour can run.
    test('assigning a task depends on the hour (before/after 16:00)', () async {
      await h.seed(makePou());
      await h.controller.assignNewDailyTask();

      final p = h.pou;
      expect(p.taskDate, isNotNull);
      if (DateTime.now().hour >= 16) {
        expect(p.taskType, -1);
        expect(p.taskFailed, isTrue);
        expect(p.taskDescription, contains('16:00'));
      } else {
        expect(p.taskType, inInclusiveRange(0, 3));
        expect(p.taskFailed, isFalse);
      }
    });

    test('a second task on the same day is refused', () async {
      final today = DateTime.now();
      await h.seed(makePou(taskDate: today, taskType: 2, taskTarget1: 33));
      await h.controller.assignNewDailyTask();

      expect(h.pou.taskType, 2);
      expect(h.pou.taskTarget1, 33);
    });

    test('generated tasks stay within their documented ranges', () {
      final seen = <int>{};
      for (var i = 0; i < 500; i++) {
        final t = DailyTaskGenerator.generateTask();
        seen.add(t.type);
        switch (t.type) {
          case 0:
            expect(t.target1, inInclusiveRange(50, 80));
            expect(t.target2, inInclusiveRange(0, 2));
          case 1:
            expect(t.target1, inInclusiveRange(50, 200));
            expect(t.target1 % 10, 0);
          case 2:
            expect(t.target1, inInclusiveRange(20, 50));
          default:
            expect(t.type, 3);
        }
      }
      expect(seen, {0, 1, 2, 3});
    });
  });

  group('BUG: decay is computed per update in whole minutes and the '
      'remainder is thrown away', () {
    // While the app is open, the 30 s timer runs applyTimeDecay with
    // minutesElapsed == 1 (pou_controller.dart: Timer.periodic + inMinutes),
    // so `1 ~/ 6 == 0` and hunger/energy/happiness/cleanliness/education
    // never decay in the foreground.
    Future<void> tickOneMinute(int times) async {
      for (var i = 0; i < times; i++) {
        await h.seed(h.pou.copyWith(lastUpdated: minutesAgo(1)));
        await h.controller.applyTimeDecay();
      }
    }

    test('60 one-minute updates should lower hunger as much as one '
        '60-minute gap', () async {
      await h.seed(makePou(hunger: 50));
      await tickOneMinute(60);

      expect(h.pou.hunger, 40);
    }, skip: 'BUG: hunger stays at 50 after an hour of 1-minute ticks');

    test('20 one-minute updates of starvation should cost as much weight as '
        'one 20-minute gap', () async {
      await h.seed(makePou(hunger: 0, weight: 80));
      await tickOneMinute(20);

      expect(h.pou.weight, 79);
    }, skip: 'BUG: ceil() per tick removes 1 kg every minute, 20 kg in total');
  });
}
