import 'package:flutter/material.dart';
import 'dart:math';

import '../../controllers/pou_controller.dart';
import '../../controllers/minigames/tap_game_controller.dart';
import '../../controllers/achievement_controller.dart';

import '../../widgets/game_info/money_widget.dart';
import '../../widgets/game_info/experience_widget.dart';

class TapGameScreen extends StatefulWidget {
  final PouController pouController;
  final AchievementController achievementController;

  const TapGameScreen({
    super.key,
    required this.pouController,
    required this.achievementController,
  });

  @override
  State<TapGameScreen> createState() => _TapGameScreenState();
}

class _TapGameScreenState extends State<TapGameScreen> {
  late final TapGameController gameController;
  final random = Random();
  late Color firstColor = randomColor();
  late Color secondColor = randomColor(excludeColor: firstColor);
  var lastSuccessfulRound = 0;

  @override
  void initState() {
    super.initState();

    gameController = TapGameController();
    gameController.startGame();
    _randomizeColors();
  }

  @override
  void dispose() {
    gameController.dispose();
    super.dispose();
  }

  Color randomColor({Color? excludeColor}) {
    Color newColor;
    do {
      newColor = Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    } while (excludeColor != null && !_areDistinct(newColor, excludeColor));
    return newColor;
  }

  /// Random colors can look alike; a brightness gap keeps tiles readable.
  bool _areDistinct(Color first, Color second) {
    return (first.computeLuminance() - second.computeLuminance()).abs() >= 0.25;
  }

  void _randomizeColors() {
    firstColor = randomColor();
    secondColor = randomColor(excludeColor: firstColor);
  }

  Widget _buildGrid(Color firstColor, Color secondColor) {
    const maxRows = 5;
    const maxColumns = 5;
    const tileSize = 50.0;

    return SizedBox(
      width: maxColumns * tileSize,
      height: maxRows * tileSize,
      child: Center(
        child: SizedBox(
          width: gameController.columns * tileSize,
          height: gameController.rows * tileSize,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gameController.columns,
              mainAxisExtent: tileSize,
            ),
            itemCount: gameController.rows * gameController.columns,
            itemBuilder: (context, index) {
              final row = index ~/ gameController.columns;
              final column = index % gameController.columns;

              final tile = gameController.grid[row][column];

              return GestureDetector(
                onTap: () {
                  gameController.tapTile(row, column);
                },
                child: Container(
                  margin: const EdgeInsets.all(2),
                  color: tile == TileColor.first ? firstColor : secondColor,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameController,
      builder: (context, _) {
        if (gameController.successfulRounds != lastSuccessfulRound) {
          final newlyWonRounds =
              gameController.successfulRounds - lastSuccessfulRound;
          lastSuccessfulRound = gameController.successfulRounds;
          _randomizeColors();

          if (newlyWonRounds > 0) {
            widget.achievementController.updateStatistics(
              tapGamesWonIncrement: newlyWonRounds,
            );
          }
        }

        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (!gameController.isRunning) ...[
                          const Text(
                            'Koniec czasu!',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MoneyWidget(money: gameController.moneyReward),
                            const SizedBox(width: 16),
                            ExperienceWidget(
                              experience: gameController.experienceReward,
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        Text(
                          '${gameController.timeLeft}s',
                          style: const TextStyle(fontSize: 30),
                        ),

                        const SizedBox(height: 32),
                        _buildGrid(firstColor, secondColor),
                        const SizedBox(height: 32),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                gameController.startGame();
                              },
                              child: const Text('Restart'),
                            ),
                            const SizedBox(width: 16),
                            ElevatedButton(
                              onPressed: () {
                                gameController.stopGame();
                                widget.pouController.receiveGameRewards(
                                  gameController.moneyReward,
                                  gameController.experienceReward,
                                );
                                Navigator.pop(context);
                              },
                              child: const Text('Zamknij'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
