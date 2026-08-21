import 'package:flutter/material.dart';
import 'package:pou_student/controllers/room_controller.dart';

class RoomSwitcher extends StatelessWidget {
  final RoomController roomController;

  const RoomSwitcher({
    super.key,
    required this.roomController,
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
              onPressed: roomController.previous,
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
              onPressed: roomController.next,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        );
      }
    );
  }
}