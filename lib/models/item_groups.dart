import 'enums/food_category.dart';
import 'item/consumable_item.dart';
import 'item/consumable/burger.dart';
import 'item/consumable/apple.dart';
import 'item/consumable/beer.dart';
import 'item/consumable/energy_drink.dart';

final List<ConsumableItem> foodItems = [
  const Burger(),
  const Apple(),
  const Beer(),
  const EnergyDrink(),
];

List<ConsumableItem> foodItemsIn(FoodCategory category) =>
    foodItems.where((item) => item.category == category).toList();
