import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pou_student/controllers/game_actions.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/controllers/shop_controller.dart';
import 'package:pou_student/models/all_items.dart';
import 'package:pou_student/models/clothes_item.dart';
import 'package:pou_student/models/enums/food_category.dart';
import 'package:pou_student/models/inventory/inventory.dart';
import 'package:pou_student/models/inventory/inventory_item.dart';
import 'package:pou_student/models/item_groups.dart';

import 'helpers/test_helpers.dart';
import 'mocks/item_repository_mock.dart';

Map<String, int> quantities(Inventory? inventory) => {
  for (final i in inventory!.items) i.item.id: i.quantity,
};

Inventory inventoryOf(Map<String, int> items) => Inventory(
  items: [
    for (final e in items.entries)
      InventoryItem(item: itemCatalog[e.key]!, quantity: e.value),
  ],
);

void main() {
  late ControllerHarness h;
  late MockItemRepository itemRepository;
  late InventoryController inventory;
  late ShopController shop;
  late GameActions actions;

  setUpAll(() {
    registerTestFallbacks();
    registerFallbackValue(const Inventory());
  });

  setUp(() async {
    setUpFakeNotifications();
    h = ControllerHarness();
    itemRepository = MockItemRepository();
    when(() => itemRepository.saveInventory(any())).thenAnswer((_) async {});
    when(
      () => itemRepository.getInventory(),
    ).thenAnswer((_) async => inventoryOf({'burger': 2, 'apple': 1}));
    inventory = InventoryController(itemRepository);
    await inventory.loadInventory();
    shop = ShopController(
      pouController: h.controller,
      inventoryController: inventory,
      achievementController: h.achievements,
    );
    actions = GameActions(
      pouController: h.controller,
      inventoryController: inventory,
    );
  });

  tearDown(() {
    h.controller.dispose();
    tearDownFakeNotifications();
  });

  group('inventory model', () {
    test('adding a new item creates a stack of 1, adding again stacks', () {
      final a = const Inventory().addItem('beer');
      expect(quantities(a), {'beer': 1});
      expect(quantities(a.addItem('beer')), {'beer': 2});
    });

    test('removing decrements and drops the stack at zero', () {
      final inv = inventoryOf({'burger': 2, 'apple': 1});
      expect(quantities(inv.removeItem('burger')), {'burger': 1, 'apple': 1});
      expect(quantities(inv.removeItem('apple')), {'burger': 2});
      expect(quantities(inv.removeItem('beer')), {'burger': 2, 'apple': 1});
    });

    test('consumableItems leaves out clothes', () {
      final inv = inventoryOf({'burger': 1, 'plain_tshirt': 1});
      expect(inv.consumableItems.map((e) => e.item.id), ['burger']);
    });
  });

  group('shop', () {
    test(
      'buying deducts the price, adds the item and counts the purchase',
      () async {
        await h.seed(makePou(money: 100));
        final burger = itemCatalog['burger']!;

        expect(await shop.buyItem(burger), isTrue);

        expect(h.pou.money, 80);
        expect(quantities(inventory.inventory)['burger'], 3);
        expect(h.achievements.statistics.itemsBought, 1);
        expect(h.achievements.statistics.moneyEarned, 0);
        verify(() => itemRepository.saveInventory(any())).called(1);
      },
    );

    test('exactly enough money is enough', () async {
      await h.seed(makePou(money: 20));
      expect(await shop.buyItem(itemCatalog['burger']!), isTrue);
      expect(h.pou.money, 0);
    });

    test('not enough money: nothing changes', () async {
      await h.seed(makePou(money: 19));

      expect(await shop.buyItem(itemCatalog['burger']!), isFalse);
      expect(h.pou.money, 19);
      expect(quantities(inventory.inventory)['burger'], 2);
      expect(h.achievements.statistics.itemsBought, 0);
    });

    test('items above the student level are refused', () async {
      await h.seed(makePou(money: 1000, level: 1));
      final energyDrink = itemCatalog['energy_drink']!;
      expect(energyDrink.levelRequirement, 2);

      expect(await shop.buyItem(energyDrink), isFalse);
      expect(h.pou.money, 1000);

      await h.seed(makePou(money: 1000, level: 2));
      expect(await shop.buyItem(energyDrink), isTrue);
    });

    test('clothes can be bought and land in the inventory', () async {
      await h.seed(makePou(money: 100, level: 2));

      expect(await shop.buyItem(itemCatalog['plain_tshirt']!), isTrue);
      expect(h.pou.money, 70);
      expect(quantities(inventory.inventory)['plain_tshirt'], 1);
    });

    test('every shop item is in the catalog and costs money', () {
      for (final category in FoodCategory.values) {
        for (final item in foodItemsIn(category)) {
          expect(itemCatalog[item.id], isNotNull, reason: item.id);
          expect(item.price, greaterThan(0));
        }
      }
      expect(itemCatalog.length, allItems.length, reason: 'duplicate ids');
    });

    test('food is sold in its category only', () {
      List<String> idsIn(FoodCategory category) =>
          foodItemsIn(category).map((item) => item.id).toList();

      expect(idsIn(FoodCategory.fruits), ['apple']);
      expect(idsIn(FoodCategory.fastFood), ['burger']);
      expect(idsIn(FoodCategory.drinks), ['beer', 'energy_drink']);
    });
  });

  group('eating from the inventory (GameActions)', () {
    test('consumes one item and applies its effect', () async {
      await h.seed(makePou(hunger: 50));

      expect(await actions.consumeItem('burger'), isTrue);

      expect(h.pou.hunger, 80);
      expect(quantities(inventory.inventory)['burger'], 1);
      expect(h.achievements.statistics.foodEaten, 1);
    });

    test('an item not in the inventory is refused', () async {
      await h.seed(makePou(hunger: 50));

      expect(await actions.consumeItem('beer'), isFalse);
      expect(h.pou.hunger, 50);
    });

    test('clothes and unknown ids cannot be eaten', () async {
      await h.seed(makePou());
      await inventory.addItem(itemCatalog['plain_tshirt']!);

      expect(await actions.consumeItem('plain_tshirt'), isFalse);
      expect(await actions.consumeItem('nope'), isFalse);
    });

    test('a second tap while the first is still eating is ignored', () async {
      await h.seed(makePou(hunger: 0));

      final results = await Future.wait([
        actions.consumeItem('burger'),
        actions.consumeItem('burger'),
      ]);

      expect(results, [true, false]);
      expect(quantities(inventory.inventory)['burger'], 1);
    });

    test('nothing happens before the student is loaded', () async {
      expect(await actions.consumeItem('burger'), isFalse);
    });

    test('drinking a beer counts towards the beer achievement', () async {
      await h.seed(makePou());
      await inventory.addItem(itemCatalog['beer']!);

      await actions.consumeItem('beer');

      expect(h.achievements.statistics.consumedPIWO, 1);
      expect(h.achievements.statistics.foodEaten, 1);
    });
  });

  group('clothes', () {
    final hat = itemCatalog['clown_hat']! as ClothesItem;
    final shoes = itemCatalog['clown_shoes']! as ClothesItem;

    test('toggling equips and unequips per category', () async {
      await h.seed(makePou());

      await h.controller.toggleClothingItem(hat);
      await h.controller.toggleClothingItem(shoes);
      expect(h.pou.equippedHatId, 'clown_hat');
      expect(h.pou.equippedShoesId, 'clown_shoes');
      expect(h.controller.isItemEquipped(hat), isTrue);

      await h.controller.toggleClothingItem(hat);
      expect(h.pou.equippedHatId, isNull);
      expect(h.pou.equippedShoesId, 'clown_shoes');
      expect(h.controller.isItemEquipped(hat), isFalse);
    });
  });
}
