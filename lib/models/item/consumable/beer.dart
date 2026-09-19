import '../item_effect.dart';
import '../consumable_item.dart';

class Beer extends ConsumableItem {
  const Beer()
      : super(
          id: 'beer',
          name: 'PIWO',
          imagePath: 'lib/assets/icons/beer_img_placeholder.png',
          price: 10,
          effect: const ItemEffect(
            beer: 30,
            happiness: 15,
            stress: -20,
            energy: -5,
            weight: 3,
            experience: 5,
          ),
          levelRequirement: 1,
        );
}
