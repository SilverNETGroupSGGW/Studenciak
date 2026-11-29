import 'package:flutter/material.dart';

import '../../controllers/pou_controller.dart';
import '../../controllers/achievement_controller.dart';
import '../../controllers/minigames/typing_game_controller.dart';

import '../../widgets/game_info/money_widget.dart';
import '../../widgets/game_info/experience_widget.dart';

class TypingGameScreen extends StatefulWidget {
  final PouController pouController;
  final AchievementController achievementController;

  const TypingGameScreen({
    super.key,
    required this.pouController,
    required this.achievementController,
  });

  @override
  State<TypingGameScreen> createState() => _TypingGameScreenState();
}

class _TypingGameScreenState extends State<TypingGameScreen> {
  late final TypingGameController gameController;
  late final TextEditingController textController;
  final FocusNode textFocusNode = FocusNode();
  bool hasRecordedWin = false;

  @override
  void initState() {
    super.initState();

    gameController = TypingGameController();
    textController = TextEditingController();

    gameController.startGame();
  }

  @override
  void dispose() {
    textController.dispose();
    textFocusNode.dispose();
    gameController.dispose();

    super.dispose();
  }

  Widget _buildPhrase() {
    return Text.rich(
      TextSpan(
        children: List.generate(gameController.phrase.length, (index) {
          final isTyped = index < gameController.typedText.length;
          final isCorrect =
              isTyped &&
              gameController.typedText[index] == gameController.phrase[index];

          return TextSpan(
            text: gameController.phrase[index],
            style: TextStyle(
              color: !isTyped
                  ? Colors.black
                  : (isCorrect ? Colors.green : Colors.red),
              // Makes a mistyped space visible.
              backgroundColor: isTyped && !isCorrect
                  ? Colors.red.withValues(alpha: 0.2)
                  : null,
            ),
          );
        }),
      ),
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: gameController,
      builder: (context, _) {
        if (gameController.isFinished &&
            gameController.success &&
            !hasRecordedWin) {
          widget.achievementController.updateStatistics(
            typingGamesWonIncrement: 1,
          );

          hasRecordedWin = true;
        }

        return Scaffold(
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (gameController.isFinished) ...[
                      Text(
                        gameController.success ? 'Sukces!' : 'Koniec czasu!',
                        style: const TextStyle(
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
                    const SizedBox(height: 16),

                    _buildPhrase(),
                    const SizedBox(height: 16),

                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 300),
                      child: TextField(
                        controller: textController,
                        focusNode: textFocusNode,
                        autofocus: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        onChanged: gameController.updateText,
                        enabled: gameController.isRunning,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Wpisz frazę...',
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            textController.clear();
                            hasRecordedWin = false;
                            gameController.startGame();
                            // The field is disabled until the next frame.
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (mounted) textFocusNode.requestFocus();
                            });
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
        );
      },
    );
  }
}
