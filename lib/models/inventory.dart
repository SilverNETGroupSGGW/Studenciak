
import 'package:pou_student/models/room_type.dart';
import 'package:pou_student/models/inventory_item.dart';

class Inventory {

  final Map<RoomType,List<InventoryItem>> items;

  const Inventory({
    this.items = const {},
  });

}