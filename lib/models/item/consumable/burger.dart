import '../../enums/food_category.dart';
import '../item_effect.dart';
import '../consumable_item.dart';

class Burger extends ConsumableItem {
  const Burger()
    : super(
        id: 'burger',
        name: 'Burger',
        imagePath: 'assets/icons/food/burger.png',
        category: FoodCategory.fastFood,
        price: 20,
        levelRequirement: 1,
        effect: const ItemEffect(
          hunger: 30,
          energy: 10,
          happiness: 5,
          weight: 5,
          experience: 7,
        ),
      );
}
