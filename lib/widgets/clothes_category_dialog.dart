import 'package:flutter/material.dart';

import '../models/clothes_item.dart';
import '../widgets/clothes_slot.dart';
import '../constants/app_dimensions.dart';

class ClothesCategoryDialog extends StatelessWidget {
  const ClothesCategoryDialog({
    super.key,
    required this.category,
    required this.items,
  });

  final ClothesCategory category;
  final List<ClothesItem> items;

  String get title {
    switch (category) {
      case ClothesCategory.hats:
        return 'Czapki';
      case ClothesCategory.tShirts:
        return 'Koszulki';
      case ClothesCategory.hoodies:
        return 'Bluzy';
      case ClothesCategory.jackets:
        return 'Kurtki';
      case ClothesCategory.pants:
        return 'Spodnie';
      case ClothesCategory.shoes:
        return 'Buty';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: SizedBox(
        width: AppDimensions.dialogWidth,
        height:
            MediaQuery.sizeOf(context).height *
            AppDimensions.dialogHeightFactor,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              Expanded(
                child: GridView.builder(
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: AppDimensions.nColumns,
                    crossAxisSpacing: AppDimensions.columnsSpacing,
                    mainAxisSpacing: AppDimensions.lineSpacing,
                    childAspectRatio: AppDimensions.shape,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return ClothesSlot(
                      item: item,
                      onTap: () {
                        // OBSŁUGA KLIKNIĘCIA, WRÓCIĆ TUTAJ
                      },
                      isLocked: false,
                    );
                  },
                ),
              ),

              FilledButton.tonal(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Zamknij'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
