import 'item/game_item.dart';
import 'item_groups.dart';


final List<GameItem> allItems = [
  ...foodItems,
  // can add more categories
];

final Map<String, GameItem> itemCatalog = {
    for (final item in allItems)
      item.id: item,
  };