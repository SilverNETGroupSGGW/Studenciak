import 'package:flutter/material.dart';

import '../../models/clothes_item.dart';
import '../../constants/app_dimensions.dart';
import '../clothes_slot.dart';

class ShopCategoryDialog extends StatelessWidget {
  final ClothesCategory category;
  final String label;
  final int playerLevel;

  const ShopCategoryDialog({
    super.key,
    required this.category,
    required this.label,
    required this.playerLevel,
  });

  //Items------------
  static const List<ClothesItem> shopItems = [
    ClothesItem(
      category: ClothesCategory.hats,
      label: 'Studenckie nakrycie głowy',
      assetPath: 'assets/images/clothes/clown_hat.png',
      price: 50,
      requiredLevel: 5,
    ),
    /*ClothesItem(
      category: ClothesCategory.tShirts,
      label: 'jakaś tam koszulka',
      assetPath: 'assets/clothes/...',
      price: 75,
      requiredLevel: 2,
    ),*/
  ];
  //-----------------

  List<ClothesItem> get categoryItems =>
      shopItems.where((item) => item.category == category).toList();

  void showPurchaseConfirmation(
      BuildContext context,
      ClothesItem item,
      ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Czy chcesz kupić ${item.label}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Nie'),
          ),
          FilledButton(
            onPressed: item.requiredLevel > playerLevel
                ? null
                : () {
              // Logika zakupu
              Navigator.of(dialogContext).pop();
            },
            child: const Text('Tak'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Container(
        width: AppDimensions.dialogWidth,
        height:
            MediaQuery.sizeOf(context).height *
            AppDimensions.dialogHeightFactor,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                itemCount: categoryItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: AppDimensions.nColumns,
                  crossAxisSpacing: AppDimensions.columnsSpacing,
                  mainAxisSpacing: AppDimensions.lineSpacing,
                  childAspectRatio: AppDimensions.shape,
                ),
                itemBuilder: (context, index) {
                  final item = categoryItems[index];
                  final isLevelLocked = item.requiredLevel > playerLevel;

                  return ClothesSlot(
                    item: item,
                    onTap: () {
                      showPurchaseConfirmation(context, item);
                    },
                    isLocked: isLevelLocked,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Zamknij'),
            ),
          ],
        ),
      ),
    );
  }
}
