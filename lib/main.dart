import 'package:flutter/material.dart';
import 'app.dart';
import 'repositories/pou_repository.dart';
import 'database/database.dart';
import 'controllers/pou_controller.dart';
import 'controllers/inventory_controller.dart';
import 'repositories/item_repository.dart';
import 'controllers/shop_controller.dart';
import 'controllers/room_controller.dart';
import 'controllers/achievement_controller.dart';
import 'repositories/achievement_repository.dart';
import 'helpers/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();
  //await NotificationService.showTestNotification();

  final database = AppDatabase();
  await database.init();

  final pouRepository = PouRepository(database);
  final itemRepository = ItemRepository(database);
  final achievementRepository = AchievementRepository(database);

  final pouController = PouController(pouRepository);

  final inventoryController = InventoryController(itemRepository);

  final achievementController = AchievementController(repository: achievementRepository);

  final roomController = RoomController();

  final shopController = ShopController(
    pouController: pouController,
    inventoryController: inventoryController,
  );

  await pouController.loadPou();
  await inventoryController.loadInventory();
  await achievementController.load();

  runApp(
    PouApp(
      pouController: pouController,
      inventoryController: inventoryController,
      shopController: shopController,
      roomController: roomController,
      achievementController: achievementController,
    ),
  );
}
