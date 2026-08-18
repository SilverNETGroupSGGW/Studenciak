import '../items/burger.dart';
import '../items/apple.dart';
import '../inventory_item.dart';
import '../room_type.dart';
import '../inventory.dart';

const Inventory testInventory = Inventory(
  items: {
    RoomType.kitchen: [
      InventoryItem(
        item: Burger(),
        quantity: 3,
      ),
      InventoryItem(
        item: Apple(),
        quantity: 5,
      ),
    ],
  },
);