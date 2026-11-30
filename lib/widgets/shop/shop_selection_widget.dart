import 'package:flutter/material.dart';

import '../../controllers/shop_controller.dart';
import '../../controllers/sound_controller.dart';
import '../../models/enums/food_category.dart';
import '../../models/item_groups.dart';
import 'shop_widget.dart';

class ShopSelectionWidget extends StatelessWidget {
  final ShopController shopController;
  final SoundController soundController;

  const ShopSelectionWidget({
    super.key,
    required this.shopController,
    required this.soundController,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 350,
        height: 500,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Text(
                'Sklep',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: FoodCategory.values.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 110,
                  mainAxisExtent: 100,
                ),
                itemBuilder: (context, index) {
                  final category = FoodCategory.values[index];

                  return InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => ShopWidget(
                          title: category.label,
                          items: foodItemsIn(category),
                          shopController: shopController,
                          soundController: soundController,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Image.asset(
                            category.iconPath,
                            width: 48,
                            height: 48,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          category.label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Zamknij'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
