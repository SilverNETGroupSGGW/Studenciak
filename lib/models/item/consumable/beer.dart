import '../item_effect.dart';
import '../consumable_item.dart';
import '../../enums/food_category.dart';

class Beer extends ConsumableItem {
  const Beer()
    : super(
        id: 'beer',
        name: 'Piwo w kuflu 0.5L',
        imagePath: 'assets/icons/food/beer.png',
        category: FoodCategory.drinks,
        price: 10,
        effect: const ItemEffect(
          beer: 30,
          happiness: 15,
          stress: -20,
          energy: -5,
          weight: 3,
          experience: 5,
        ),
        levelRequirement: 1,
      );
}
