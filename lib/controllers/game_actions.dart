import 'inventory_controller.dart';
import 'pou_controller.dart';

import '../models/all_items.dart';
import '../models/item/consumable_item.dart';

class GameActions {
  final PouController pouController;
  final InventoryController inventoryController;

  bool _isConsuming = false;

  GameActions({
    required this.pouController,
    required this.inventoryController,
  });

  Future<bool> consumeItem(String itemId) async {
    if (_isConsuming) return false;

    _isConsuming = true;

    try {
      if (pouController.pou == null) return false;

      final item = itemCatalog[itemId];
      if (item is! ConsumableItem) return false;

      final inventory = inventoryController.inventory;
      if (inventory == null) return false;

      final hasItem = inventory.items.any(
            (entry) => entry.item.id == itemId && entry.quantity > 0,
      );

      if (!hasItem) return false;

      await pouController.consumeItem(item);
      await inventoryController.removeItem(item);

      return true;
    } finally {
      _isConsuming = false;
    }
  }
}