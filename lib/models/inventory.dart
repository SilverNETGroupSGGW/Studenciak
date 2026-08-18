
import 'package:pou_student/models/room_type.dart';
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

    var updatedItems = List<InventoryItem>.from(items[roomType]!);

    for (InventoryItem inventoryItem in items[roomType]!) {
      if (inventoryItem.item.id == itemId ) {

        if (inventoryItem.quantity > 1) {
          updatedItems.remove(inventoryItem);
          updatedItems.add(InventoryItem(item: inventoryItem.item, quantity: inventoryItem.quantity - 1));
        } else {
          updatedItems.remove(inventoryItem);
        }
        
        return Inventory(
          items: {
            ...items,
            roomType: updatedItems,
          },
        );
      }
    }

    return this;

  }

}