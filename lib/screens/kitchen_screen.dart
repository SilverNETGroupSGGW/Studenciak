import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/models/inventory_item.dart';

import '../widgets/item_swipe_widget.dart';
import '../widgets/room/room_bottom_bar.dart';
import '../models/enums/room_type.dart';
import '../widgets/food_list_widget.dart';
import '../controllers/shop_controller.dart';
import '../models/shops/shops.dart';

import '../widgets/shop/shop_selection_widget.dart';

class KitchenScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final ShopController shopController;
  final RoomType roomType = RoomType.kitchen;

  const KitchenScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.shopController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'lib/assets/images/screens/kitchen.png',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
        ),
      ),
      child: Column(
        children: [
        
        Expanded(
          child: Center(
            child: DragTarget<InventoryItem>(
              onAcceptWithDetails: (details) {
                final inventoryItem = details.data;

                pouController.useItem(inventoryItem);

                inventoryController.removeItem(
                  roomType,
                  inventoryItem.item,
                );
              },

              builder: (
                context,
                candidateData,
                rejectedData,
              ) {
                if (candidateData.isNotEmpty) {
                  return Center(
                    child: Image.asset(
                      'lib/assets/images/student/bite.png',
                      width: 200,
                      height: 300,
                    ),
                  );
                } else {
                  final layers = pouController.getStudentLayers();
                  return Stack(
                    children: [
                      for (int i = 0; i < layers.length; i++)
                        if (i == 0)
                          Center(
                            child: Image.asset(
                              layers[i],
                              width: 200,
                              height: 300,
                            ),
                          )
                        else
                          Positioned.fill(
                            child: Image.asset(
                              layers[i],
                              fit: BoxFit.cover,
                            ),
                          ),
                    ],
                  );
                }
              }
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
                      foodItems: inventoryController.inventory?.items[roomType] ?? [],
                    ),
                  );
                },
                icon: Image.asset(
                  'lib/assets/icons/room/fridge.png',
                  width: 50,
                  height: 50,
                ),
              ),

              center: ItemSwipeWidget(
                items: inventoryController.inventory?.items[roomType] ?? [],
              ),

              right: IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) =>          
                    ShopSelectionWidget(
                      shops: shops,
                      shopController: shopController,
                      roomType: roomType,
                    ),
                  );
                },
                icon: Image.asset(
                  'lib/assets/icons/room/shop.png',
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