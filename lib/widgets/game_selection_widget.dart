import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';
import '../controllers/achievement_controller.dart';

import '../screens/minigame/tap_game_screen.dart';
import '../screens/minigame/typing_game_screen.dart';

class GameSelectionWidget extends StatelessWidget {
  final PouController pouController;
  final AchievementController achievementController;

  const GameSelectionWidget({
    super.key, 
    required this.pouController, 
    required this.achievementController}
  );

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 350,
        height: 400,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'MINIGAMES',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: const ImageIcon(
                      AssetImage('lib/assets/icons/minigames/tap_game.png'),
                      size: 40,
                    ),
                    title: const Text('Tap Game'),
                    onTap: () {
                      Navigator.pop(context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              TapGameScreen(
                                pouController: pouController, 
                                achievementController: achievementController),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    leading: const ImageIcon(
                      AssetImage('lib/assets/icons/minigames/typing_game.png'),
                      size: 40,
                    ),
                    title: const Text('Typing Game'),
                    onTap: () {
                      Navigator.pop(context);
                      // później:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TypingGameScreen(
                            pouController: pouController,
                            achievementController: achievementController,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
