import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';
import '../screens/minigame/tap_game_screen.dart';
import '../screens/minigame/typing_game_screen.dart';

class GameSelectionWidget extends StatelessWidget {

  final PouController pouController;

  const GameSelectionWidget({
    super.key,
    required this.pouController,
  });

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
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: const Icon(Icons.touch_app),
                    title: const Text('Tap Game'),
                    onTap: () {
                      Navigator.pop(context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TapGameScreen(
                            pouController: pouController,
                          ),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    leading: const Icon(Icons.text_fields),
                    title: const Text('Typing Game'),
                    onTap: () {
                      Navigator.pop(context);
                      // później:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TypingGameScreen(
                            pouController: pouController,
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