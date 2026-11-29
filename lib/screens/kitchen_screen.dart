import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/shop_controller.dart';
import '../controllers/sound_controller.dart';

import '../models/item/consumable_item.dart';
import '../models/shops/shops.dart';

import '../widgets/food_list_widget.dart';
import '../widgets/item_swipe_widget.dart';
import '../widgets/room/room_bottom_bar.dart';
import '../widgets/shop/shop_selection_widget.dart';
import '../controllers/game_actions.dart';

class KitchenScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;
  final SoundController soundController;
  final GameActions gameActions;

  const KitchenScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.shopController,
    required this.soundController,
    required this.gameActions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/screens/kitchen.png'),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: DragTarget<ConsumableItem>(
                onAcceptWithDetails: (details) async {
                  final consumableItem = details.data;

                  try {
                    await gameActions.consumeItem(consumableItem.id);
                    soundController.playEffect('eating.mp3');
                  } catch (error, stackTrace) {
                    debugPrint('Błąd użycia przedmiotu: $error');
                    debugPrintStack(stackTrace: stackTrace);

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        hitTestBehavior: HitTestBehavior.deferToChild,
                        content: Text('Nie udało się użyć przedmiotu.'),
                      ),
                    );
                  }
                },

                builder: (context, candidateData, rejectedData) {
                  final isBiting = candidateData.isNotEmpty;
                  final student = SizedBox(
                    width: 200,
                    height: 300,
                    child: ListenableBuilder(
                      listenable: pouController,
                      builder: (context, _) => Stack(
                        alignment: Alignment.center,
                        fit: StackFit.expand,
                        children: pouController.getStudentLayers(
                          isBiting: isBiting,
                        ),
                      ),
                    ),
                  );
                  return isBiting ? Center(child: student) : student;
                },
              ),
            ),
          ),

          ListenableBuilder(
            listenable: inventoryController,
            builder: (context, child) {
              return RoomBottomBar(
                left: IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => FoodListWidget(
                        foodItems:
                            inventoryController.inventory?.consumableItems ??
                            [],
                      ),
                    );
                  },
                  icon: Image.asset(
                    'assets/icons/room/fridge.png',
                    width: 50,
                    height: 50,
                  ),
                ),

                center: ItemSwipeWidget(
                  items: inventoryController.inventory?.consumableItems ?? [],
                ),

                right: IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => ShopSelectionWidget(
                        shops: shops,
                        shopController: shopController,
                        soundController: soundController,
                      ),
                    );
                  },
                  icon: Image.asset(
                    'assets/icons/room/shop.png',
                    width: 50,
                    height: 50,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
