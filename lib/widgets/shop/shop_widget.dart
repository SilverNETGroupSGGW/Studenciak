import 'package:flutter/material.dart';

import '../../controllers/shop_controller.dart';
import '../../models/item/game_item.dart';
import '../../models/enums/room_type.dart';

import 'shop_item_tile.dart';

class ShopWidget extends StatelessWidget {
  final List<GameItem> items;
  final ShopController shopController;
  final RoomType roomType;

  const ShopWidget({
    super.key,
    required this.items,
    required this.shopController,
    required this.roomType,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 350,
        height: 500,
        child: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: items.length,
          itemExtent: 100,
          itemBuilder: (context, index) {
            final item = items[index];

            return ShopItemTile(
              item: item,
              onBuy: () async {
                final success = await shopController.buyItem(item, roomType);

                if (!context.mounted) return;

                if (!success) {
                  // handle failure
                }
              },
              playerLevel: shopController.pouController.pou?.level ?? 1,
            );
          },
        ),
      ),
    );
  }
}
