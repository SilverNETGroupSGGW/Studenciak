import 'package:flutter/material.dart';
import '../models/enums/room_type.dart';
import '../models/game_item.dart';
import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';

class ShopController extends ChangeNotifier {
  final PouController pouController;
  final InventoryController inventoryController;

  ShopController({
    required this.pouController,
    required this.inventoryController,
  });

  Future<bool> buyItem(GameItem item, RoomType roomType) async {
    final pou = pouController.pou;

    if (pou == null) return false;

    if (pou.money < item.price) {
      return false;
    }

    if (pou.level < item.levelRequirement) {
      return false;
    }

    final updatedPou = pou.copyWith(
      money: pou.money - item.price,
    );

    await pouController.savePou(updatedPou);

    await inventoryController.addItem(
      roomType,
      item,
    );

    return true;
  }
}