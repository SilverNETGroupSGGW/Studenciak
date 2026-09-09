import '../item_effect.dart';
import '../game_item.dart';

class MonsterZielony extends GameItem {
  const MonsterZielony()
      : super(
          id: 'monter_zielony',
          name: 'Monster Zielony',
          imagePath: 'lib/assets/icons/food/monster_zielony.png',
          price: 30,
          effect: const ItemEffect(
            hunger: 5,
            energy: 30,
            happiness: 5,
            weight: 10,
            experience: 10,
          ),
          levelRequirement: 2,
        );
}