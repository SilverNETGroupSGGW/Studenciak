import 'package:pou_student/models/item/game_item.dart';
import '../enums/food_category.dart';
import 'item_effect.dart';

class ConsumableItem extends GameItem {
  final ItemEffect effect;
  final FoodCategory category;

  const ConsumableItem({
    required super.id,
    required super.name,
    required super.imagePath,
    required super.price,
    required this.effect,
    required super.levelRequirement,
    required this.category,
  });
}
