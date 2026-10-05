import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/screens/app_shell.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/controllers/shop_controller.dart';
import 'package:pou_student/controllers/room_controller.dart';
import 'package:pou_student/controllers/achievement_controller.dart';

class PouApp extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;
  final RoomController roomController;
  final AchievementController achievementController;

  const PouApp({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.shopController,
    required this.roomController,
    required this.achievementController,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AppShell(
        pouController: pouController,
        inventoryController: inventoryController,
        shopController: shopController,
        roomController: roomController,
        achievementController: achievementController,
      ),
    );
  }
}
