import 'package:flutter/foundation.dart';

import '../database/database.dart';

import '../models/inventory/inventory.dart';
import '../models/inventory/inventory_item.dart';
import '../models/all_items.dart';

class ItemRepository {
  final AppDatabase database;

  ItemRepository(this.database);

  Future<Inventory> getInventory() async {
    final rows = await database.db.query('inventory');

    final List<InventoryItem> items = [];

    for (final row in rows) {
      final id = row['item_id'] as String;
      final item = itemCatalog[id];

      if (item == null) {
        debugPrint('Skipping unknown inventory item: $id');
        continue;
      }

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
      // Only known items, so rows skipped by getInventory are not lost.
      for (final id in itemCatalog.keys) {
        await txn.delete('inventory', where: 'item_id = ?', whereArgs: [id]);
      }

      for (final inventoryItem in inventory.items) {
        await txn.insert('inventory', {
          'item_id': inventoryItem.item.id,
          'quantity': inventoryItem.quantity,
        });
      }
    });
  }
}
