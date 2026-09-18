import 'package:flutter/material.dart';
import 'package:pou_student/widgets/room/upper_bar.dart';

import '../controllers/pou_controller.dart';
import '../models/enums/room_type.dart';
import '../screens/kitchen_screen.dart';
import '../screens/bedroom_screen.dart';
import '../screens/bathroom_screen.dart';
import '../screens/uni_screen.dart';
import '../screens/game_screen.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/shop_controller.dart';
import '../controllers/room_controller.dart';
import '../widgets/room/room_switcher.dart';

class AppShell extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;
  final RoomController roomController;

  const AppShell({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.shopController,
    required this.roomController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 193, 174, 160),
      body: SafeArea(
        child: Column(
          children: [
            UpperBar(
              pouController: pouController,
            ),
            
            RoomSwitcher(
              roomController: roomController,
              pouController: pouController,
            ),
            
            Expanded(
              child: ListenableBuilder(
                listenable: roomController,
                builder: (context, _) {
                  return _buildRoom();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoom() {
    switch (roomController.currentRoom) {
      case RoomType.kitchen:
        return KitchenScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          shopController: shopController,
        );

      case RoomType.bedroom:
        return BedroomScreen(
          pouController: pouController,
          inventoryController: inventoryController,
        );

      case RoomType.bathroom:
        return BathroomScreen(
          pouController: pouController,
          inventoryController: inventoryController,
        );

      case RoomType.laboratory:
        return const SizedBox.shrink();
      case RoomType.games:
        return GameScreen(
          pouController: pouController,
        );

      case RoomType.university:
        return UniScreen(
          pouController: pouController,
          inventoryController: inventoryController,
        );
    }
  }
}