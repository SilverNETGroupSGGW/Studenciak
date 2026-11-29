import 'package:flutter/material.dart';
import '../../controllers/room_controller.dart';

class RoomSwitcher extends StatelessWidget {
  final RoomController roomController;

  const RoomSwitcher({super.key, required this.roomController});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: roomController,
      builder: (context, _) {
        return Text(
          roomController.currentRoom.name.toUpperCase(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        );
      },
    );
  }
}
