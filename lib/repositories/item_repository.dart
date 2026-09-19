import '../database/database.dart';
import '../models/inventory/inventory.dart';
import '../models/inventory/inventory_item.dart';
import '../models/enums/room_type.dart';
import '../models/item/game_item.dart';
import '../models/all_items.dart';

class ItemRepository {
  final AppDatabase database;

  ItemRepository(this.database);

  Future<Inventory> getInventory() async {
    final rows = await database.db.query('inventory');

    final Map<RoomType, List<InventoryItem>> items = {};

    for (final row in rows) {
      final room = RoomType.values.firstWhere(
        (room) => room.name == row['room'],
      );

      final item = getItemById(row['item_id'] as String);

      final inventoryItem = InventoryItem(
        item: item,
        quantity: row['quantity'] as int,
      );

      items.putIfAbsent(room, () => []);
      items[room]!.add(inventoryItem);
    }

    return Inventory(items: items);
  }

  Future<void> saveInventory(Inventory inventory) async {
    await database.db.transaction((txn) async {
      await txn.delete('inventory');

      for (final entry in inventory.items.entries) {
        final room = entry.key;

        for (final inventoryItem in entry.value) {
          await txn.insert(
            'inventory',
            {
              'room': room.name,
              'item_id': inventoryItem.item.id,
              'quantity': inventoryItem.quantity,
            },
          );
        }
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