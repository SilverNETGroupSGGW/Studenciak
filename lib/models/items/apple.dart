import '../game_item.dart';
import '../item_effect.dart';

class Apple extends GameItem {
  const Apple()
      : super(
          id: 'burger',
          name: 'Burger',
          imagePath: 'lib/assets/images/burger.png',
          effect: const ItemEffect(
            hunger: 20,
            energy: 10,
            happiness: 5,
          ),
        );
}