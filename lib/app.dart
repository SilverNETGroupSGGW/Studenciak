import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/screens/kitchen_screen.dart';
import 'package:pou_student/screens/app_shell.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/controllers/shop_controller.dart';

class PouApp extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;

  const PouApp({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.shopController,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AppShell(
        pouController: pouController,
        child: KitchenScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          shopController: shopController,
        ),
      ),
    );
  }
}