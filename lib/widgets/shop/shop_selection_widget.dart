import 'package:flutter/material.dart';

import '../../controllers/shop_controller.dart';
import '../../controllers/sound_controller.dart';
import '../../models/shops/shop.dart';
import 'shop_widget.dart';

class ShopSelectionWidget extends StatelessWidget {
  final List<Shop> shops;
  final ShopController shopController;
  final SoundController soundController;

  const ShopSelectionWidget({
    super.key,
    required this.shops,
    required this.shopController,
    required this.soundController,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 350,
        height: 500,
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: shops.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) {
            final shop = shops[index];

            return InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => ShopWidget(
                    items: shop.items,
                    shopController: shopController,
                    soundController: soundController,
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(shop.iconPath, width: 80, height: 80),
                  const SizedBox(height: 8),
                  Text(shop.name),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
