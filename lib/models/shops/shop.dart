import '../item/game_item.dart';

class Shop {
  final String id;
  final String name;
  final String iconPath;
  final List<GameItem> items;

  const Shop({
    required this.id,
    required this.name,
    required this.iconPath,
    required this.items,
  });
}
