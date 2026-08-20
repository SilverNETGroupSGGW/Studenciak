import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/models/inventory_item.dart';
import 'package:pou_student/widgets/shop/shop_widget.dart';

import '../widgets/item_list_widget.dart';
import '../widgets/room_bottom_bar.dart';
import '../models/enums/room_type.dart';
import '../widgets/food_list_widget.dart';
import '../controllers/shop_controller.dart';
import '../models/item_groups.dart';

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
            'lib/assets/images/kitchen.png',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
        ),
      ),
      child: Column(
        children: [
          // Room name on top
          Text(
            'Kitchen',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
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
                return Image.asset(
                  candidateData.isNotEmpty
                  ? 'lib/assets/images/bite.png'
                  : 'lib/assets/images/student_lump.png',
                  width: 200,
                  height: 300,
                );
              },
            )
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
                  'lib/assets/icons/fridge.png',
                  width: 50,
                  height: 50,
                ),
              ),

              center: ItemListWidget(
                items: inventoryController.inventory?.items[roomType] ?? [],
              ),

              right: IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => ShopWidget(
                      items: foodItems,
                      shopController: shopController,
                      roomType: roomType,
                    ),
                  );
                },
                icon: Image.asset(
                  'lib/assets/icons/shop.png',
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