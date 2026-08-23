import 'package:flutter/material.dart';
import 'package:pou_student/controllers/room_controller.dart';
import 'package:pou_student/controllers/pou_controller.dart';

class RoomSwitcher extends StatelessWidget {
  final RoomController roomController;
  final PouController pouController;

  const RoomSwitcher({
    super.key,
    required this.roomController,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: roomController,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () async {
                await pouController.switchSleepState(false);
                roomController.previous();
              },
              icon: const Icon(Icons.chevron_left),
            ),

            Text(
              roomController.currentRoom.name.toUpperCase(),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            IconButton(
              onPressed: () async { 
                await pouController.switchSleepState(false);
                roomController.next();
              },
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        );
      }
    );
  }
}