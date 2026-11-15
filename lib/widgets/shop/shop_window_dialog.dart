import 'package:flutter/material.dart';

import '../../controllers/inventory_controller.dart';
import '../../controllers/shop_controller.dart';
import '../category_tile.dart';
import '../../constants/app_dimensions.dart';
import 'shop_category_dialog.dart';
import '../../models/clothes_category_item.dart';
import '../../models/clothes_item.dart';

class ShopWindowDialog extends StatefulWidget {
  final int playerLevel;
  final ShopController shopController;
  final InventoryController inventoryController;

  const ShopWindowDialog({
    super.key,
    required this.playerLevel,
    required this.shopController,
    required this.inventoryController,
  });

  @override
  State<ShopWindowDialog> createState() => _ShopWindowDialogState();
}

class _ShopWindowDialogState extends State<ShopWindowDialog> {
  static const List<ClothesCategoryItem> categoryItems = [
    ClothesCategoryItem(
      category: ClothesCategory.hats,
      label: 'Czapki',
      assetPath: 'assets/icons/clothes_icons/hat_icon.png',
    ),
    ClothesCategoryItem(
      category: ClothesCategory.tShirts,
      label: 'Koszulki',
      assetPath: 'assets/icons/clothes_icons/tshirt_icon.png',
    ),
    ClothesCategoryItem(
      category: ClothesCategory.hoodies,
      label: 'Bluzy',
      assetPath: 'assets/icons/clothes_icons/hoodie_icon.png',
    ),
    ClothesCategoryItem(
      category: ClothesCategory.jackets,
      label: 'Kurtki',
      assetPath: 'assets/icons/clothes_icons/jacket_icon.png',
    ),
    ClothesCategoryItem(
      category: ClothesCategory.pants,
      label: 'Spodnie',
      assetPath: 'assets/icons/clothes_icons/pants_icon.png',
    ),
    ClothesCategoryItem(
      category: ClothesCategory.shoes,
      label: 'Buty',
      assetPath: 'assets/icons/clothes_icons/shoe_icon.png',
    ),
  ];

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
            const Text(
              "Sklep",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.black,
              ),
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
                  return CategoryTile(
                    item: item,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => ShopCategoryDialog(
                          category: item.category,
                          label: item.label,
                          playerLevel: widget.playerLevel,
                          shopController: widget.shopController,
                          inventoryController: widget.inventoryController,
                        ),
                      );
                    },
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
