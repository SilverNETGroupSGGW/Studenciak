import 'package:flutter/material.dart';
import '../../controllers/shop_controller.dart';
import 'shop_item_tile.dart';
import '../../models/game_item.dart';
import '../../models/enums/room_type.dart';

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
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];

            return ShopItemTile(
              item: item,
              onBuy: () async {
                final success = await shopController.buyItem(item, roomType);

                if (!context.mounted) return;

                if (!success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Not enough coins to buy this item!'),
                    ),
                  );
                } else {
                  Navigator.of(context).pop();
                }
              },
            );
          },
        ),
      ),
    );
  }
}