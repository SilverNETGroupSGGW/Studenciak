import 'package:flutter/material.dart';
import '../../models/clothes_item.dart';
import '../../constants/app_dimensions.dart';
import '../clothes_slot.dart';

class ShopCategoryDialog extends StatelessWidget {
  final ClothesCategory category;
  final String label;

  const ShopCategoryDialog({
    super.key,
    required this.category,
    required this.label,
  });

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
            Text(
              label,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                itemCount: 8, // Example: 8 empty slots
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: AppDimensions.nColumns,
                  crossAxisSpacing: AppDimensions.columnsSpacing,
                  mainAxisSpacing: AppDimensions.lineSpacing,
                  childAspectRatio: AppDimensions.shape,
                ),
                itemBuilder: (context, index) {
                  return ClothesSlot(
                    onTap: () {
                      // Future logic for buying an item
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
