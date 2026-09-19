import 'shop.dart';
import '../item/consumable/burger.dart';
import '../item/consumable/monster_zielony.dart';
import '../item/consumable/zwykly_energol.dart';
import '../item/consumable/zabka_box.dart';
import '../item/consumable/beer.dart';

final Shop zabkaShop = Shop(
  id: 'zabka',
  name: 'Zabka',
  items: [
    Burger(),
    MonsterZielony(),
    ZwyklyEnergol(),
    ZabkaBox(),
    Beer(),
  ],
  iconPath: 'lib/assets/icons/placeholder.png',
);