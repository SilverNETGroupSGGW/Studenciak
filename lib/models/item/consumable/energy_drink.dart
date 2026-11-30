import '../item_effect.dart';
import '../consumable_item.dart';
import '../../enums/food_category.dart';

class EnergyDrink extends ConsumableItem {
  const EnergyDrink()
    : super(
        id: 'energy_drink',
        name: 'Energetyk',
        imagePath: 'assets/icons/food/energy_drink.png',
        category: FoodCategory.drinks,
        price: 30,
        effect: const ItemEffect(
          hunger: 5,
          energy: 30,
          happiness: 5,
          weight: 10,
          caffeine: 30,
          experience: 10,
        ),
        levelRequirement: 2,
      );
}
