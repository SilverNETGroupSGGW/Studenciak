import '../item/game_item.dart';

class InventoryItem {
  final GameItem item;
  final int quantity;

  const InventoryItem({
    required this.item,
    required this.quantity,
  });
}