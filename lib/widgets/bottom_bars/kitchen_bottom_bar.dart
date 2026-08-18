import 'package:flutter/material.dart';
import '../../models/test_const/item_list.dart';
import '../item_list_widget.dart';
import '../room_bottom_bar.dart';

class KitchenBottomBar extends StatelessWidget {

  const KitchenBottomBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RoomBottomBar(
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
    );
  }
}