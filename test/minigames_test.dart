import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pou_student/controllers/minigames/learning_controller.dart';
import 'package:pou_student/controllers/minigames/pool_minigame.dart';
import 'package:pou_student/controllers/minigames/tap_game_controller.dart';
import 'package:pou_student/controllers/minigames/typing_game_controller.dart';
import 'package:pou_student/controllers/sound_controller.dart';
import 'package:pou_student/models/pou.dart';

import 'helpers/test_helpers.dart';

class MockSoundController extends Mock implements SoundController {}

/// Taps every tile that differs from the top-left one; only the last tap
/// completes the grid.
void solveTapGrid(TapGameController game) {
  final first = game.grid[0][0];
  final toFlip = [
    for (var r = 0; r < game.rows; r++)
      for (var c = 0; c < game.columns; c++)
        if (game.grid[r][c] != first) (r, c),
  ];
  for (final (r, c) in toFlip) {
    game.tapTile(r, c);
  }
}

bool isUniform(List<List<TileColor>> grid) =>
    grid.expand((row) => row).every((t) => t == grid[0][0]);

void main() {
  setUpAll(registerTestFallbacks);

  group('tap game', () {
    testWidgets('starts with 30 s and an unsolved 2..5 x 2..5 grid', (
      tester,
    ) async {
      final game = TapGameController();
      for (var i = 0; i < 200; i++) {
        game.startGame();
        expect(game.rows, inInclusiveRange(2, 5));
        expect(game.columns, inInclusiveRange(2, 5));
        expect(game.grid, hasLength(game.rows));
        expect(isUniform(game.grid), isFalse);
      }
      expect(game.timeLeft, 30);
      expect(game.isRunning, isTrue);
      game.dispose();
    });

    testWidgets('solving a grid pays 1..5 coins, 1..5 xp and adds 1..3 s', (
      tester,
    ) async {
      final game = TapGameController();

      for (var round = 1; round <= 20; round++) {
        game.startGame();
        solveTapGrid(game);

        expect(game.successfulRounds, 1);
        expect(game.moneyReward, inInclusiveRange(1, 5));
        expect(game.experienceReward, inInclusiveRange(1, 5));
        expect(game.timeLeft, inInclusiveRange(31, 33));
        expect(isUniform(game.grid), isFalse, reason: 'a new grid is dealt');
      }
      game.dispose();
    });

    testWidgets('rewards add up over rounds and restart resets them', (
      tester,
    ) async {
      final game = TapGameController()..startGame();
      for (var i = 0; i < 5; i++) {
        solveTapGrid(game);
      }
      expect(game.successfulRounds, 5);
      expect(game.moneyReward, inInclusiveRange(5, 25));

      game.startGame();
      expect(game.moneyReward, 0);
      expect(game.successfulRounds, 0);
      game.dispose();
    });

    testWidgets('the clock runs out after 30 s and taps are then ignored', (
      tester,
    ) async {
      final game = TapGameController()..startGame();
      await tester.pump(const Duration(seconds: 29));
      expect(game.timeLeft, 1);
      expect(game.isRunning, isTrue);

      await tester.pump(const Duration(seconds: 1));
      expect(game.timeLeft, 0);
      expect(game.isRunning, isFalse);

      final before = game.grid[0][0];
      game.tapTile(0, 0);
      expect(game.grid[0][0], before);
    });

    testWidgets('stopGame stops the clock', (tester) async {
      final game = TapGameController()..startGame();
      game.stopGame();
      await tester.pump(const Duration(seconds: 5));
      expect(game.timeLeft, 30);
      expect(game.isRunning, isFalse);
    });
  });

  group('typing game', () {
    TypingGameController start(String phrase) {
      final game = TypingGameController()..startGame();
      game.phrase = phrase;
      return game;
    }

    testWidgets('a perfect, instant answer pays 10 coins and 5 xp', (
      tester,
    ) async {
      final game = start('Hello world');
      addTearDown(game.dispose);

      game.updateText('Hello world');

      expect(game.isFinished, isTrue);
      expect(game.success, isTrue);
      expect(game.moneyReward, 10);
      expect(game.experienceReward, 5);
    });

    testWidgets('each typo lowers the reward by 20%', (tester) async {
      final game = start('abcde');
      addTearDown(game.dispose);

      game.updateText('abXde');

      expect(game.errors, 1);
      expect(game.success, isTrue);
      expect(game.moneyReward, 8);
      expect(game.experienceReward, 4);
    });

    testWidgets('time spent lowers the reward', (tester) async {
      final game = start('abcde');
      addTearDown(game.dispose);

      await tester.pump(const Duration(seconds: 5));
      expect(game.timeLeft, 10);
      game.updateText('abcde');

      expect(game.moneyReward, 7);
      expect(game.experienceReward, 3);
    });

    testWidgets('running out of time ends the game with no reward', (
      tester,
    ) async {
      final game = start('abcde');
      addTearDown(game.dispose);

      game.updateText('ab');
      await tester.pump(const Duration(seconds: 15));

      expect(game.isFinished, isTrue);
      expect(game.success, isFalse);
      expect(game.moneyReward, 0);
    });

    testWidgets('5 typos keep the game going until time runs out; it then '
        'counts as a win worth 0 coins', (tester) async {
      final game = start('abcdefgh');
      addTearDown(game.dispose);

      game.updateText('XXXXXfgh');
      expect(game.errors, 5);
      expect(game.isFinished, isFalse);

      await tester.pump(const Duration(seconds: 15));
      expect(game.success, isTrue);
      expect(game.moneyReward, 0);
    });

    testWidgets('typing past the phrase ends the game without success', (
      tester,
    ) async {
      final game = start('abc');
      addTearDown(game.dispose);

      game.updateText('abcd');

      expect(game.isFinished, isTrue);
      expect(game.success, isFalse);
      expect(game.moneyReward, 0);
    });

    testWidgets('input is ignored once the game is stopped', (tester) async {
      final game = start('abc');
      addTearDown(game.dispose);

      game.stopGame();
      game.updateText('abc');

      expect(game.typedText, '');
      expect(game.isFinished, isFalse);
    });

    testWidgets('"play again" keeps the earlier rewards (paid on close)', (
      tester,
    ) async {
      final game = start('abc');
      addTearDown(game.dispose);
      game.updateText('abc');

      game.startGame();
      game.phrase = 'abc';
      game.updateText('abc');

      expect(game.moneyReward, 20);
      expect(game.experienceReward, 10);
    });
  });

  group('pool and learning minigames (widgets)', () {
    late ControllerHarness h;
    late MockSoundController sounds;

    setUp(() {
      setUpFakeNotifications();
      h = ControllerHarness();
      sounds = MockSoundController();
      when(() => sounds.playEffect(any())).thenAnswer((_) async {});
    });
    tearDown(() {
      h.controller.dispose();
      tearDownFakeNotifications();
    });

    Future<void> pumpUntilFound(WidgetTester tester, Finder finder) async {
      for (var i = 0; i < 3000 && finder.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(finder, findsOneWidget);
    }

    Widget poolApp() => MaterialApp(
      home: PoolMinigame(pouController: h.controller, soundController: sounds),
    );

    Future<Pou> lastSaved() async =>
        verify(() => h.pouRepository.savePou(captureAny())).captured.last
            as Pou;

    testWidgets('pool: an exhausted student cannot swim', (tester) async {
      await h.seed(makePou(energy: 0));
      await tester.pumpWidget(poolApp());

      expect(
        find.text('Student nie ma siły pływać. Musi odpocząć'),
        findsOneWidget,
      );
      expect(find.text('Start'), findsNothing);
    });

    testWidgets('pool: without taps the student drowns and the result is '
        'saved', (tester) async {
      await h.seed(makePou(energy: 50, weight: 80, happiness: 50));
      await tester.pumpWidget(poolApp());

      await tester.tap(find.text('Start'));
      await pumpUntilFound(tester, find.text('Utonąłeś'));

      final saved = await lastSaved();
      // Under 15 s survived: no weight lost, no energy spent.
      expect(saved.weight, 80);
      expect(saved.energy, 50);
      expect(find.text('Zagraj ponownie'), findsOneWidget);
    });

    testWidgets('pool: every tap during the game plays the swim sound', (
      tester,
    ) async {
      await h.seed(makePou(energy: 50));
      await tester.pumpWidget(poolApp());

      await tester.tapAt(const Offset(400, 550));
      await tester.tap(find.text('Start'));
      await tester.pump();
      verifyNever(() => sounds.playEffect(any()));

      // Next to the student, then below them.
      await tester.tapAt(const Offset(100, 500));
      await tester.tapAt(const Offset(400, 500));
      verify(() => sounds.playEffect('swim.mp3')).called(2);

      await pumpUntilFound(tester, find.text('Utonąłeś'));
      await tester.tapAt(const Offset(100, 550));
      verifyNever(() => sounds.playEffect(any()));
    });

    testWidgets('learning: an exhausted student cannot study', (tester) async {
      await h.seed(makePou(energy: 0));
      await tester.pumpWidget(
        MaterialApp(home: Learning(pouController: h.controller)),
      );

      expect(
        find.text(
          'Nie samą nauką człowiek żyje, student nie ma siły grać dalej',
        ),
        findsOneWidget,
      );
    });

    testWidgets('learning: the boulder falls, the game ends and education '
        'is rewarded through receiveGameRewards', (tester) async {
      await h.seed(makePou(education: 30));
      await tester.pumpWidget(
        MaterialApp(home: Learning(pouController: h.controller)),
      );

      await tester.tap(find.text('Start'));
      await pumpUntilFound(tester, find.textContaining('Koniec'));

      verify(() => h.pouRepository.savePou(any())).called(greaterThan(0));
      expect(h.pou.education, greaterThanOrEqualTo(30));
      expect(find.text('Zacznij od nowa'), findsOneWidget);
    });
  });
}
