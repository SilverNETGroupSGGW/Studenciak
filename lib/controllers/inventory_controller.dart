import 'package:flutter/foundation.dart';

import '../models/inventory.dart';
import '../models/game_item.dart';
import '../models/room_type.dart';

class InventoryController extends ChangeNotifier {
  Inventory _inventory;

  Inventory get inventory => _inventory; // later we can load inventory from repository

  InventoryController(this._inventory);

  void removeItem(RoomType room, GameItem item) {
    _inventory = _inventory.removeItem(
      room,
      item.id,
    );

    notifyListeners();
  }
}