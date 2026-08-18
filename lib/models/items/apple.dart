import '../edible_item.dart';
import '../item_effect.dart';

class Apple extends EdibleItem {
  const Apple()
      : super(
          id: 'burger',
          name: 'Burger',
          imagePath: 'lib/assets/images/apple.png',
          effect: const ItemEffect(
            hunger: 20,
            energy: 10,
            happiness: 5,
          ),
        );
}