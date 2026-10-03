import 'package:flutter/material.dart';
import 'app.dart';
import 'repositories/pou_repository.dart';
import 'database/database.dart';
import 'controllers/pou_controller.dart';
import 'controllers/inventory_controller.dart';
import 'repositories/item_repository.dart';
import 'controllers/shop_controller.dart';
import 'controllers/room_controller.dart';
import 'helpers/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();
  //await NotificationService.showTestNotification();

  final database = AppDatabase();
  await database.init();

  final pouRepository = PouRepository(database);
  final pouController = PouController(pouRepository);

  final itemRepository = ItemRepository(database);
  final inventoryController = InventoryController(itemRepository);

  final roomController = RoomController();

  final shopController = ShopController(
    pouController: pouController,
    inventoryController: inventoryController,
  );

  await pouController.loadPou();
  await inventoryController.loadInventory();

  runApp(
    PouApp(
      pouController: pouController,
      inventoryController: inventoryController,
      shopController: shopController,
      roomController: roomController,
    ),
  );
}
