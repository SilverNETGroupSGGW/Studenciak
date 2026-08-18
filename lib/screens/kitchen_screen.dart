import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/inventory_item.dart';

import '../widgets/item_list_widget.dart';
import '../widgets/room_bottom_bar.dart';
import '../models/test_const/test_inventory.dart';
import '../models/room_type.dart';

class KitchenScreen extends StatelessWidget {
  final PouController pouController;
  final RoomType roomType = RoomType.kitchen;

  const KitchenScreen({
    super.key,
    required this.pouController,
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
                pouController.useItem(details.data, roomType);
              },

              builder: (
                context,
                candidateData,
                rejectedData,
              ) {
                return Image.asset(
                  'lib/assets/images/stickman.png',
                  width: 200,
                  height: 200,
                );
              },
            )
          ),
        ),

        RoomBottomBar(
          left: IconButton(
                onPressed: () {
                  // TODO: sth
                },
                icon: const Icon(Icons.cleaning_services),
              ),

          center: ItemListWidget(
                  items: testInventory.items[roomType] ?? [] , // replace [] in the future
                ),

          right: IconButton(
                onPressed: () {
                  // TODO: sth
                },
                icon: const Icon(Icons.sports_esports),
              ),
        ),
      ],
    );
  }
}