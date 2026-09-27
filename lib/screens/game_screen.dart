import 'package:flutter/material.dart';
import 'package:pou_student/widgets/room/room_bottom_bar.dart';
import '../controllers/pou_controller.dart';
import '../widgets/game_selection_widget.dart';

class GameScreen extends StatelessWidget {
  final PouController pouController;

  const GameScreen({super.key, required this.pouController});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: pouController,
      builder: (context, _) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'lib/assets/images/screens/games.png',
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
                      
                    },
                    icon: Image.asset(
                        'lib/assets/icons/placeholder.png',
                        width: 50,
                        height: 50,
                      ),
                  ),
                  center: IconButton(
                    onPressed: () {

                      if ( pouController.pou?.energy == 0 ) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Brak energii!', textAlign: TextAlign.center),
                            content: const Text('Student nie ma energii, aby zagrać w grę (zdarzenie niemal niemożliwe w prawdziwym życiu).', textAlign: TextAlign.center),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      }
                      else { 
                        showDialog(
                        context: context,
                        builder: (context) =>
                            GameSelectionWidget(pouController: pouController),
                        );
                      }
                    },
                    icon: Image.asset(
                        'lib/assets/icons/room/joystick.png',
                        width: 50,
                        height: 50,
                      ),
                  ),
                  right: IconButton(
                    onPressed: () {
                      // TODO: Implement achievements functionality 
                    },
                    icon: Image.asset(
                        'lib/assets/icons/room/trophy.png',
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
