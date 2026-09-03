import '../shop.dart';
import '../items/burger.dart';
import '../items/monster_zielony.dart';
import '../items/zwykly_energol.dart';
import '../items/zabka_box.dart';

final Shop zabkaShop = Shop(
  id: 'zabka',
  name: 'Zabka',
  items: [
    Burger(),
    MonsterZielony(),
    ZwyklyEnergol(),
    ZabkaBox(),
  ],
  iconPath: 'lib/assets/icons/placeholder.png',
);