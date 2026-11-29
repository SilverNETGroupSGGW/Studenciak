import 'package:flutter/material.dart';

import '../../controllers/shop_controller.dart';
import '../../controllers/sound_controller.dart';
import '../../models/item/game_item.dart';

import '../game_info/money_widget.dart';
import 'shop_item_tile.dart';

class ShopWidget extends StatelessWidget {
  final String title;
  final List<GameItem> items;
  final ShopController shopController;
  final SoundController soundController;

  const ShopWidget({
    super.key,
    required this.title,
    required this.items,
    required this.shopController,
    required this.soundController,
  });

  Future<void> _buy(GameItem item) async {
    final success = await shopController.buyItem(item);

    soundController.playEffect(
      success ? 'purchase_success.mp3' : 'purchase_failure.mp3',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 350,
        height: 500,
        child: ListenableBuilder(
          listenable: shopController.pouController,
          builder: (context, _) {
            final pou = shopController.pouController.pou;
            final money = pou?.money ?? 0;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      MoneyWidget(money: money),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];

                      return ShopItemTile(
                        item: item,
                        onBuy: () => _buy(item),
                        playerLevel: pou?.level ?? 1,
                        canAfford: money >= item.price,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                FilledButton.tonal(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Zamknij'),
                ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
      ),
    );
  }
}
