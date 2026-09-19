import '../item_effect.dart';
import '../consumable_item.dart';

class ZwyklyEnergol extends ConsumableItem  {
  const ZwyklyEnergol()
      : super(
          id: 'zwykly_energol',
          name: 'Zwykły Energol',
          imagePath: 'lib/assets/icons/food/zwykly_energol.png',
          price: 20,
          effect: const ItemEffect(
            hunger: 5,
            energy: 20,
            happiness: 5,
            weight: 10,
            caffeine: 20,
            experience: 7,
          ),
          levelRequirement: 2,
        );
}