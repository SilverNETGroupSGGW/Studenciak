import 'package:flutter/material.dart';
import 'package:pou_student/widgets/room/upper_bar.dart';

import '../models/enums/room_type.dart';

import '../screens/kitchen_screen.dart';
import '../screens/bedroom_screen.dart';
import '../screens/bathroom_screen.dart';
import '../screens/uni_screen.dart';
import '../screens/game_screen.dart';

import '../controllers/inventory_controller.dart';
import '../controllers/shop_controller.dart';
import '../controllers/room_controller.dart';
import '../controllers/pou_controller.dart';
import '../controllers/achievement_controller.dart';
import '../controllers/sound_controller.dart';

import '../widgets/room/room_switcher.dart';
import '../controllers/game_actions.dart';

class AppShell extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;
  final RoomController roomController;
  final AchievementController achievementController;
  final SoundController soundController;
  final GameActions gameActions;

  const AppShell({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.shopController,
    required this.roomController,
    required this.achievementController,
    required this.soundController,
    required this.gameActions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 98, 38),
      body: SafeArea(
        child: Column(
          children: [
            UpperBar(pouController: pouController),

            RoomSwitcher(roomController: roomController),

            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onHorizontalDragEnd: (details) async {
                  final velocity = details.primaryVelocity ?? 0;
                  if (velocity == 0) return;

                  await pouController.switchSleepState(false);

                  if (velocity > 0) {
                    roomController.previous(pouController);
                  } else {
                    roomController.next(pouController);
                  }
                },
                child: ListenableBuilder(
                  listenable: roomController,
                  builder: (context, _) {
                    return _buildRoom();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoom() {
    switch (roomController.currentRoom) {
      case RoomType.kuchnia:
        return KitchenScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          shopController: shopController,
          soundController: soundController,
          gameActions: gameActions,
        );

      case RoomType.sypialnia:
        return BedroomScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          soundController: soundController,
          shopController: shopController,
        );

      case RoomType.toaleta:
        return BathroomScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          soundController: soundController,
        );

      case RoomType.gierki:
        return GameScreen(
          pouController: pouController,
          achievementController: achievementController,
        );

      case RoomType.uczelnia:
        return UniScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          soundController: soundController,
        );
    }
  }
}
