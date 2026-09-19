import '../item_effect.dart';
import '../consumable_item.dart';

class Burger extends ConsumableItem {
  const Burger()
      : super(
          id: 'burger',
          name: 'Burger',
          imagePath: 'lib/assets/icons/food/burger.png',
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