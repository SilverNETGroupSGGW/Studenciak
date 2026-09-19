import 'package:flutter/material.dart';
import '../../models/clothes_item.dart';
import '../../models/category_tile.dart';
import '../../constants/app_dimensions.dart';
import 'shop_category_dialog.dart';

class ShopWindowDialog extends StatefulWidget {
  const ShopWindowDialog({super.key});

  @override
  State<ShopWindowDialog> createState() =>
      _ShopWindowDialogState();
}

class _ShopWindowDialogState extends State<ShopWindowDialog> {
  static const List<ClothesItem> categoryItems = [
    ClothesItem(
      category: ClothesCategory.hats,
      label: 'Hats',
      assetPath: 'lib/assets/icons/clothes_icons/hat_icon.png',
    ),
    ClothesItem(
      category: ClothesCategory.tShirts,
      label: 'T-shirts',
      assetPath: 'lib/assets/icons/clothes_icons/tshirt_icon.png',
    ),
    ClothesItem(
      category: ClothesCategory.hoodies,
      label: 'Hoodies',
      assetPath: 'lib/assets/icons/clothes_icons/hoodie_icon.png',
    ),
    ClothesItem(
      category: ClothesCategory.jackets,
      label: 'Jackets',
      assetPath: 'lib/assets/icons/clothes_icons/jacket_icon.png',
    ),
    ClothesItem(
      category: ClothesCategory.pants,
      label: 'Pants',
      assetPath: 'lib/assets/icons/clothes_icons/pants_icon.png',
    ),
    ClothesItem(
      category: ClothesCategory.shoes,
      label: 'Shoes',
      assetPath: 'lib/assets/icons/clothes_icons/shoe_icon.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32),
      ),
      child: Container(
        width: AppDimensions.dialogWidth,
        height: MediaQuery.sizeOf(context).height * AppDimensions.dialogHeightFactor,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "Shop",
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
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}

