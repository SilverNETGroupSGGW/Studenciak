import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/edible_item.dart';

import '../widgets/item_list_widget.dart';
import '../widgets/room_bottom_bar.dart';
import '../models/test_const/item_list.dart';

class KitchenScreen extends StatelessWidget {
  final PouController pouController;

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
            child: DragTarget<EdibleItem>(
              onAcceptWithDetails: (details) {
                pouController.eatItem(details.data);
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
                  items: itemList,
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