import 'package:pou_student/models/enums/room_type.dart';
import 'package:pou_student/models/inventory_item.dart';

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
    if (!items.containsKey(roomType)) {
      return this;
    }

    List<InventoryItem> updatedItems = [];

    bool itemFound = false;

    for (InventoryItem inventoryItem in items[roomType]!) {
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
      // If the item was not found, you might want to handle this case.
      // For now, we will just return the original inventory.
      // basically adding item from allitems
      return this;
    }

    return Inventory(
      items: {
        ...items,
        roomType: updatedItems,
      },
    );
  }

}