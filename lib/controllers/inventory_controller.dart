import 'package:flutter/foundation.dart';

import '../models/inventory/inventory.dart';
import '../models/item/game_item.dart';
import '../models/enums/room_type.dart';
import '../repositories/item_repository.dart';
import '../models/inventory/initial_inventory.dart';

class InventoryController extends ChangeNotifier {
  final ItemRepository repository;

  Inventory? _inventory;

  Inventory? get inventory => _inventory;

  InventoryController(this.repository);

  Future<void> loadInventory() async {
    _inventory = await repository.getInventory();

    // should be initalized only once when the app is first launched
    // but for now it will reinitalize inventory every time when its empty (on app start)

    if (_inventory!.items.isEmpty) {
      _inventory = createInitialInventory(); 
      await repository.saveInventory(_inventory!);
    }

    notifyListeners();
  }

  Future<void> saveInventory(Inventory inventory) async {
    _inventory = inventory;
    await repository.saveInventory(inventory);
    notifyListeners();
  }

  Future<void> removeItem(
    RoomType room,
    GameItem item,
  ) async {
    if (_inventory == null) return;

    final newInventory = _inventory!.removeItem(
      room,
      item.id,
    );

    await saveInventory(newInventory);
  }

  Future<void> addItem(
    RoomType room,
    GameItem item,
  ) async {
    if (_inventory == null) return;

    final newInventory = _inventory!.addItem(
      room,
      item.id,
    );

    await saveInventory(newInventory);
  }

  Inventory createInitialInventory() {
    return initialInventory;
  }
}