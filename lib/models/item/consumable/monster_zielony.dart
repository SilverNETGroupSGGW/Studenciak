import '../item_effect.dart';
import '../consumable_item.dart';

class MonsterZielony extends ConsumableItem  {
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
            caffeine: 30,
            experience: 10,
          ),
          levelRequirement: 2,
        );
}