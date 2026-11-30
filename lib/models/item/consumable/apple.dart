import '../../enums/food_category.dart';
import '../item_effect.dart';
import '../consumable_item.dart';

class Apple extends ConsumableItem {
  const Apple()
    : super(
        id: 'apple',
        name: 'Jabłko',
        imagePath: 'assets/icons/food/apple.png',
        category: FoodCategory.fruits,
        price: 5,
        effect: const ItemEffect(
          hunger: 20,
          energy: 10,
          happiness: 5,
          weight: 1,
          experience: 5,
        ),
        levelRequirement: 1,
      );
}
