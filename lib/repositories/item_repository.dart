import '../database/database.dart';

import '../models/inventory/inventory.dart';
import '../models/inventory/inventory_item.dart';
import '../models/item/game_item.dart';
import '../models/all_items.dart';

class ItemRepository {
  final AppDatabase database;

  ItemRepository(this.database);

  Future<Inventory> getInventory() async {
    final rows = await database.db.query('inventory');

    final List<InventoryItem> items = [];

    for (final row in rows) {
      final item = getItemById(row['item_id'] as String);

      final inventoryItem = InventoryItem(
        item: item,
        quantity: row['quantity'] as int,
      );

      items.add(inventoryItem);
    }

    return Inventory(items: items);
  }

  Future<void> saveInventory(Inventory inventory) async {
    await database.db.transaction((txn) async {
      await txn.delete('inventory');

      for (final inventoryItem in inventory.items) {
        await txn.insert('inventory', {
          'item_id': inventoryItem.item.id,
          'quantity': inventoryItem.quantity,
        });
      }
    });
  }

  GameItem getItemById(String id) {
    final item = itemCatalog[id];

    if (item == null) {
      throw Exception('Unknown item id: $id');
    }

    return item;
  }
}
