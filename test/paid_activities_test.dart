import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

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

  void expectNothingSaved() =>
      verifyNever(() => h.pouRepository.savePou(any()));

  group('tutoring', () {
    test('costs 50, clears stress and teaches 30', () async {
      await h.seed(makePou(money: 50, stress: 70, education: 20));

      expect(await h.controller.buyTutoring(), isTrue);
      expect(h.pou.money, 0);
      expect(h.pou.stress, 0);
      expect(h.pou.education, 50);
    });

    test('education is capped at 100', () async {
      await h.seed(makePou(money: 50, education: 90));

      await h.controller.buyTutoring();
      expect(h.pou.education, 100);
    });

    test('is refused without money', () async {
      await h.seed(makePou(money: 49));

      expect(await h.controller.buyTutoring(), isFalse);
      expectNothingSaved();
    });

    test('a double tap charges once', () async {
      await h.seed(makePou(money: 200));

      final results = await Future.wait([
        h.controller.buyTutoring(),
        h.controller.buyTutoring(),
      ]);

      expect(results, [true, false]);
      expect(h.pou.money, 150);
    });

    test('can be bought again after the first purchase is saved', () async {
      await h.seed(makePou(money: 200));

      expect(await h.controller.buyTutoring(), isTrue);
      expect(await h.controller.buyTutoring(), isTrue);
      expect(h.pou.money, 100);
    });

    test('a failed save does not block later purchases', () async {
      await h.seed(makePou(money: 200));
      when(() => h.pouRepository.savePou(any())).thenThrow(Exception('db'));
      await expectLater(h.controller.buyTutoring(), throwsException);

      when(() => h.pouRepository.savePou(any())).thenAnswer((_) async {});
      expect(await h.controller.buyTutoring(), isTrue);
    });
  });

  group('pills', () {
    test('cost 5 and heal 5, up to 100', () async {
      await h.seed(makePou(money: 10, hp: 97));

      expect(await h.controller.buyPill(), isTrue);
      expect(h.pou.money, 5);
      expect(h.pou.hp, 100);
    });

    test('are refused at full health or without money', () async {
      await h.seed(makePou(money: 10, hp: 100));
      expect(await h.controller.buyPill(), isFalse);
      expectNothingSaved();

      await h.seed(makePou(money: 4, hp: 50));
      expect(await h.controller.buyPill(), isFalse);
      expectNothingSaved();
    });
  });

  group('pool', () {
    test('entry costs 8', () async {
      await h.seed(makePou(money: 8, beer: 60));

      expect(await h.controller.enterPool(), isTrue);
      expect(h.pou.money, 0);
    });

    test('entry is refused when drunk or without money', () async {
      await h.seed(makePou(money: 100, beer: 61));
      expect(await h.controller.enterPool(), isFalse);
      expectNothingSaved();

      await h.seed(makePou(money: 7, beer: 0));
      expect(await h.controller.enterPool(), isFalse);
      expectNothingSaved();
    });

    test('training burns 1 kg and 5 energy per 15 s, +1 happiness '
        'per 10 s', () async {
      await h.seed(makePou(weight: 80, energy: 50, happiness: 50));

      await h.controller.finishPoolTraining(44);
      expect(h.pou.weight, 78);
      expect(h.pou.energy, 40);
      expect(h.pou.happiness, 54);
    });

    test('weight loss stops at 20 kg and results are clamped', () async {
      await h.seed(makePou(weight: 45, energy: 60, happiness: 95));

      expect(h.controller.poolWeightLoss(1000), 20);
      await h.controller.finishPoolTraining(1000);
      expect(h.pou.weight, 30);
      expect(h.pou.energy, 0);
      expect(h.pou.happiness, 100);
    });
  });
}
