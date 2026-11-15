import 'clothes_item.dart';
import 'item/game_item.dart';
import 'item_groups.dart';

const List<ClothesItem> clothesItems = [
  ClothesItem(
    id: 'clown_hat',
    category: ClothesCategory.hats,
    label: 'Studenckie nakrycie głowy',
    assetPath: 'assets/images/clothes/clown_hat.png',
    price: 50,
    requiredLevel: 5,
  ),
];

final List<GameItem> allItems = [
  ...foodItems,
  ...clothesItems,
];

final Map<String, GameItem> itemCatalog = {
  for (final item in allItems) item.id: item,
};