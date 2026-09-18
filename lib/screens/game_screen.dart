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
              'lib/assets/images/screens/placeholder.png',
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
                      showDialog(
                        context: context,
                        builder: (context) => GameSelectionWidget(
                          pouController: pouController,
                        ),
                      );
                    },
                    icon: const Icon(Icons.games),
                  ),
                  center: TextButton(
                    onPressed: () {
                      // Handle center button action
                    },
                    child: const Text('Center'),
                  ),
                  right : TextButton(
                    onPressed: () {
                      // Handle right button action
                    },
                    child: const Text('Right'),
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