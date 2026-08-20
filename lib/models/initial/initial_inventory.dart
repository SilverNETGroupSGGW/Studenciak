import 'package:pou_student/models/enums/room_type.dart';

import '../items/burger.dart';
import '../items/apple.dart';
import '../inventory_item.dart';
import '../inventory.dart';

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