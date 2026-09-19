import 'package:pou_student/models/enums/room_type.dart';

import '../item/consumable/burger.dart';
import '../item/consumable/apple.dart';
import 'inventory_item.dart';
import 'inventory.dart';

const Inventory initialInventory = Inventory(
  items: {
    RoomType.kitchen: [
      InventoryItem(
        item: Burger(),
        quantity: 3,
      ),
      InventoryItem(
        item: Apple(),
        quantity: 3,
      ),
    ],
  },
);