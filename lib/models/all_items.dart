import 'clothes_item.dart';
import 'item/game_item.dart';
import 'item_groups.dart';

const List<ClothesItem> clothesItems = [
  ClothesItem(
    id: 'clown_hat',
    category: ClothesCategory.hats,
    label: 'Studencka czapa',
    assetPath: 'assets/images/clothes/clown_hat.png',
    price: 70,
    requiredLevel: 5,
  ),
  ClothesItem(
    id: 'plain_tshirt',
    category: ClothesCategory.tShirts,
    label: 'Zwykła koszulka',
    assetPath: 'assets/images/clothes/plain_tshirt.png',
    price: 30,
    requiredLevel: 2,
  ),
  ClothesItem(
    id: 'clown_pants',
    category: ClothesCategory.pants,
    label: 'Spodnie w kropki',
    assetPath: 'assets/images/clothes/clown_pants.png',
    price: 80,
    requiredLevel: 8,
  ),
  ClothesItem(
    id: 'clown_shoes',
    category: ClothesCategory.shoes,
    label: 'Buty studenta',
    assetPath: 'assets/images/clothes/clown_shoes.png',
    price: 45,
    requiredLevel: 4,
  ),
];

final List<GameItem> allItems = [
  ...foodItems,
  ...clothesItems,
];

final Map<String, GameItem> itemCatalog = {
  for (final item in allItems) item.id: item,
};