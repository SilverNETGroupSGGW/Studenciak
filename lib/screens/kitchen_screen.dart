import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/models/inventory_item.dart';

import '../widgets/item_list_widget.dart';
import '../widgets/room_bottom_bar.dart';
import '../models/room_type.dart';
import '../widgets/food_list_widget.dart';

class KitchenScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final RoomType roomType = RoomType.kitchen;

  const KitchenScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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

                pouController.useItem(inventoryItem, roomType);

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
                  'lib/assets/images/student_lump.png',
                  width: 200,
                  height: 200,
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
                onPressed: () {},
                icon: const Icon(Icons.sports_esports),
              ),
            );
          },
        )
      ],
    );
  }
}