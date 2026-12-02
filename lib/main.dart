import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'screens/startup_error_screen.dart';
import 'database/database.dart';

import 'repositories/pou_repository.dart';
import 'repositories/achievement_repository.dart';
import 'repositories/item_repository.dart';

import 'controllers/pou_controller.dart';
import 'controllers/inventory_controller.dart';
import 'controllers/shop_controller.dart';
import 'controllers/room_controller.dart';
import 'controllers/achievement_controller.dart';
import 'controllers/sound_controller.dart';

import 'helpers/notification_service.dart';
import 'controllers/game_actions.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _start();
}

/// Starts the game, or shows what went wrong so the app never stays on the
/// splash screen. Saved data is never touched here, so retrying is safe.
Future<void> _start() async {
  PouController? pouController;

  try {
    // The artwork and minigames are designed for portrait only.
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // Never throws; without it the game simply has no reminders.
    await NotificationService.init();

    final database = AppDatabase();
    await database.init();

    final pouRepository = PouRepository(database);
    final itemRepository = ItemRepository(database);
    final achievementRepository = AchievementRepository(database);

    final inventoryController = InventoryController(itemRepository);

    final achievementController = AchievementController(
      repository: achievementRepository,
    );

    pouController = PouController(pouRepository, achievementController);

    final roomController = RoomController();

    final shopController = ShopController(
      pouController: pouController,
      inventoryController: inventoryController,
      achievementController: achievementController,
    );

    final soundController = SoundController();

    await pouController.loadPou();
    await inventoryController.loadInventory();
    await achievementController.load();

    final pou = pouController.pou;
    if (pou != null) {
      await achievementController.syncLevel(pou.level);
    }

    final gameActions = GameActions(
      pouController: pouController,
      inventoryController: inventoryController,
    );

    runApp(
      PouApp(
        pouController: pouController,
        inventoryController: inventoryController,
        shopController: shopController,
        roomController: roomController,
        achievementController: achievementController,
        soundController: soundController,
        gameActions: gameActions,
      ),
    );

    // Optional extras: the game must start even when these fail or wait.
    unawaited(soundController.initialize());
    unawaited(NotificationService.requestPermission());
  } catch (error, stackTrace) {
    debugPrint('Startup failed: $error');
    debugPrintStack(stackTrace: stackTrace);

    // Stops the game clock a half-started controller may have begun.
    pouController?.dispose();

    runApp(StartupErrorScreen(error: error, onRetry: _start));
  }
}
