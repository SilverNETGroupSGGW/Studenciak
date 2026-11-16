import 'package:pou_student/models/inventory/inventory_item.dart';
import 'package:pou_student/models/item/consumable_item.dart';
import 'package:pou_student/models/all_items.dart';

class Inventory {

  final List<InventoryItem> items;

  const Inventory({this.items = const []});

  List<InventoryItem> get consumableItems =>
      items.where((invItem) => invItem.item is ConsumableItem).toList();

  Inventory removeItem(String itemId) {
    List<InventoryItem> updatedItems = [];

    for (InventoryItem inventoryItem in items) {
      if (inventoryItem.item.id == itemId) {
        if (inventoryItem.quantity > 1) {
          updatedItems.add(
            InventoryItem(
              item: inventoryItem.item,
              quantity: inventoryItem.quantity - 1,
            ),
          );
        }
      } else {
        updatedItems.add(inventoryItem);
      }
    }
    return Inventory(items: updatedItems);
  }

  Inventory addItem(String itemId) {
    final updatedItems = <InventoryItem>[];

    bool itemFound = false;

    for (final inventoryItem in items) {
      if (inventoryItem.item.id == itemId) {
        updatedItems.add(
          InventoryItem(
            item: inventoryItem.item,
            quantity: inventoryItem.quantity + 1,
          ),
        );
        itemFound = true;
      } else {
        updatedItems.add(inventoryItem);
      }
    }

    if (!itemFound) {
      updatedItems.add(InventoryItem(item: itemCatalog[itemId]!, quantity: 1));
    }

    return Inventory(items: updatedItems);
  }
}
