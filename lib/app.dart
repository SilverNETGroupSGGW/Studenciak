import 'package:flutter/material.dart';

import '../screens/app_shell.dart';

import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/shop_controller.dart';
import '../controllers/room_controller.dart';
import '../controllers/achievement_controller.dart';
import '../controllers/sound_controller.dart';
import '../controllers/game_actions.dart';

class PouApp extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;
  final RoomController roomController;
  final AchievementController achievementController;
  final SoundController soundController;
  final GameActions gameActions;

  const PouApp({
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
    return MaterialApp(
      title: 'Pou Student',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        dialogTheme: const DialogThemeData(
          insetPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        ),
        // Keep snackbars above the room's bottom bar so it stays usable.
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          insetPadding: EdgeInsets.fromLTRB(16, 0, 16, 80),
        ),
      ),
      home: AppShell(
        pouController: pouController,
        inventoryController: inventoryController,
        shopController: shopController,
        roomController: roomController,
        achievementController: achievementController,
        soundController: soundController,
        gameActions: gameActions,
      ),
    );
  }
}
