import '../edible_item.dart';
import '../item_effect.dart';

class Burger extends EdibleItem {
  const Burger()
      : super(
          id: 'burger',
          name: 'Burger',
          imagePath: 'lib/assets/images/burger.png',
          effect: const ItemEffect(
            hunger: 30,
            energy: 10,
            happiness: 5,
          ),
        );
}