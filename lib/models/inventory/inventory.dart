import 'package:pou_student/models/enums/room_type.dart';
import 'package:pou_student/models/inventory/inventory_item.dart';
import 'package:pou_student/models/all_items.dart';

class Inventory {

  final Map<RoomType,List<InventoryItem>> items;

  const Inventory({
    this.items = const {},
  });

  Inventory removeItem(RoomType roomType, String itemId) {
    
    if (!items.containsKey(roomType)) {
      return this;
    }

    List<InventoryItem> updatedItems = [];

    for (InventoryItem inventoryItem in items[roomType]!) {
      if (inventoryItem.item.id == itemId ) {

        if (inventoryItem.quantity > 1) {
          updatedItems.add(InventoryItem(
            item: inventoryItem.item,
            quantity: inventoryItem.quantity - 1,
          ));
        }
      }
      else{
        updatedItems.add(inventoryItem);
      }
    }
    return Inventory(
      items: {
        ...items,
        roomType: updatedItems,
      },
    );
  }

  Inventory addItem(RoomType roomType, String itemId) {
    final updatedItems = <InventoryItem>[];

    bool itemFound = false;

    for (final inventoryItem in items[roomType] ?? []) {
      if (inventoryItem.item.id == itemId) {
        updatedItems.add(InventoryItem(
          item: inventoryItem.item,
          quantity: inventoryItem.quantity + 1,
        ));
        itemFound = true;
      } else {
        updatedItems.add(inventoryItem);
      }
    }

    if (!itemFound) {
      updatedItems.add(InventoryItem(
        item: itemCatalog[itemId]!,
        quantity: 1,
      ));
    }

    return Inventory(
      items: {
        ...items,
        roomType: updatedItems,
      },
    );
  }

}