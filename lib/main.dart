import 'package:flutter/material.dart';
import 'package:pou_student/models/test_const/test_inventory.dart';
import 'app.dart';
import 'repositories/pou_repository.dart';
import 'database/database.dart';
import 'controllers/pou_controller.dart';
import 'controllers/inventory_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  await database.init();

  final pouRepository = PouRepository(database);

  final pouController = PouController(pouRepository);

  final inventoryController = InventoryController(testInventory); // Create an instance of InventoryController

  await pouController.loadTestPou();

  runApp(
    PouApp(
      pouController: pouController,
      inventoryController: inventoryController, // Pass the inventoryController to PouApp
    ),
  );
}