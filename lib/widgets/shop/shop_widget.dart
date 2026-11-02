import 'package:flutter/material.dart';

import '../../controllers/shop_controller.dart';
import '../../controllers/sound_controller.dart';
import '../../models/item/game_item.dart';

import 'shop_item_tile.dart';

class ShopWidget extends StatelessWidget {
  final List<GameItem> items;
  final ShopController shopController;
  final SoundController soundController;

  const ShopWidget({
    super.key,
    required this.items,
    required this.shopController,
    required this.soundController,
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
                final success = await shopController.buyItem(item);

                if (success) {
                  soundController.playEffect('purchase_success.mp3');
                } else {
                  soundController.playEffect('purchase_failure.mp3');
                }

                if (!context.mounted) return;

              },
              playerLevel: shopController.pouController.pou?.level ?? 1,
            );
          },
        ),
      ),
    );
  }
}
