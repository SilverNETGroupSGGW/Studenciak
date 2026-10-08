import 'package:flutter/foundation.dart';

import '../models/inventory/inventory.dart';
import '../models/item/game_item.dart';
import '../models/enums/room_type.dart';

import '../repositories/item_repository.dart';

class InventoryController extends ChangeNotifier {
  final ItemRepository repository;

  Inventory? _inventory;

  Inventory? get inventory => _inventory;

  InventoryController(this.repository);

  Future<void> loadInventory() async {
    _inventory = await repository.getInventory();

    notifyListeners();
  }

  Future<void> saveInventory(Inventory inventory) async {
    _inventory = inventory;
    await repository.saveInventory(inventory);
    notifyListeners();
  }

  Future<void> removeItem(RoomType room, GameItem item) async {
    if (_inventory == null) return;

    final newInventory = _inventory!.removeItem(room, item.id);

    await saveInventory(newInventory);
  }

  Future<void> addItem(RoomType room, GameItem item) async {
    if (_inventory == null) return;

    final newInventory = _inventory!.addItem(room, item.id);

    await saveInventory(newInventory);
  }
}
