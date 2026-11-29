import 'package:flutter/material.dart';

import '../models/clothes_item.dart';
import '../widgets/clothes_slot.dart';
import '../constants/app_dimensions.dart';
import '../controllers/pou_controller.dart';

class ClothesCategoryDialog extends StatelessWidget {
  const ClothesCategoryDialog({
    super.key,
    required this.category,
    required this.items,
    required this.pouController,
  });

  final PouController pouController;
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
      child: Container(
        width: AppDimensions.dialogWidth,
        height:
            MediaQuery.sizeOf(context).height *
            AppDimensions.dialogHeightFactor,
        padding: const EdgeInsets.all(24),
        child: ListenableBuilder(
          listenable: pouController,
          builder: (context, _) {
            return Column(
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
                  child: items.isEmpty
                      ? const Center(
                          child: Text(
                            'Brak ubrań w tej kategorii.',
                            textAlign: TextAlign.center,
                          ),
                        )
                      : GridView.builder(
                          itemCount: items.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: AppDimensions.nColumns,
                                crossAxisSpacing: AppDimensions.columnsSpacing,
                                mainAxisSpacing: AppDimensions.lineSpacing,
                                mainAxisExtent: ClothesSlot.heightFor(
                                  context,
                                  showShopInfo: false,
                                ),
                              ),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final isEquipped = pouController.isItemEquipped(
                              item,
                            );

                            return Stack(
                              fit: StackFit.expand,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: isEquipped
                                        ? Border.all(
                                            color: Colors.green,
                                            width: 3,
                                          )
                                        : null,
                                  ),
                                  child: ClothesSlot(
                                    item: item,
                                    isLocked: false,
                                    showShopInfo: false,
                                    onTap: () async {
                                      await pouController.toggleClothingItem(
                                        item,
                                      );
                                    },
                                  ),
                                ),
                                if (isEquipped)
                                  const Positioned(
                                    top: 6,
                                    right: 6,
                                    child: Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                      size: 24,
                                    ),
                                  ),
                              ],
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
            );
          },
        ),
      ),
    );
  }
}
