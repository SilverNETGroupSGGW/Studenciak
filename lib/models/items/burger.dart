import '../item_effect.dart';
import '../game_item.dart';

class Burger extends GameItem {
  const Burger()
      : super(
          id: 'burger',
          name: 'Burger',
          imagePath: 'lib/assets/icons/food/burger.png',
          price: 20,
          effect: const ItemEffect(
            hunger: 30,
            energy: 10,
            happiness: 5,
            weight: 5,
            experience: 7,
          ),
          levelRequirement: 1,
        );
}