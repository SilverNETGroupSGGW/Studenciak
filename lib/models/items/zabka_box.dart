import '../item_effect.dart';
import '../consumable_item.dart';

class ZabkaBox extends ConsumableItem  {
  const ZabkaBox()
      : super(
          id: 'zabka_box',
          name: 'Zabka Box',
          imagePath: 'lib/assets/icons/food/zabka_box.png',
          price: 50,
          effect: const ItemEffect(
            hunger: 30,
            energy: 20,
            happiness: 20,
            weight: 25,
            experience: 15,
          ),
          levelRequirement: 2,
        );
}