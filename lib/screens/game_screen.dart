import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';
import '../controllers/achievement_controller.dart';

import '../widgets/game_selection_widget.dart';
import '../widgets/game_info/achievements_widget.dart';
import '../widgets/room/room_bottom_bar.dart';

class GameScreen extends StatelessWidget {
  final PouController pouController;
  final AchievementController achievementController;

  const GameScreen({
    super.key,
    required this.pouController,
    required this.achievementController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: pouController,
      builder: (context, _) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/screens/games.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              filterQuality: FilterQuality.high,
            ),

            Column(
              children: [
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: 200,
                      height: 300,
                      child: Stack(
                        alignment: Alignment.center,
                        fit: StackFit.expand,
                        children: pouController.getStudentLayers(),
                      ),
                    ),
                  ),
                ),

                RoomBottomBar(
                  left: IconButton(
                    onPressed: () {
                      if (pouController.pou?.energy == 0) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text(
                              'Brak energii!',
                              textAlign: TextAlign.center,
                            ),
                            content: const Text(
                              'Student nie ma energii, aby zagrać w grę (zdarzenie niemal niemożliwe w prawdziwym życiu).',
                              textAlign: TextAlign.center,
                            ),
                            actions: [
                              Center(
                                child: ElevatedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: const Text('OK'),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) => GameSelectionWidget(
                            pouController: pouController,
                            achievementController: achievementController,
                          ),
                        );
                      }
                    },
                    icon: Image.asset(
                      'assets/icons/room/joystick.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: SizedBox(),
                  right: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          child: SizedBox(
                            width: 400,
                            height: 600,
                            child: AchievementsWidget(
                              achievementController: achievementController,
                            ),
                          ),
                        ),
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/trophy.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
