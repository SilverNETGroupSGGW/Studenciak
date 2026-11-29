import 'package:flutter/material.dart';

import '../../controllers/inventory_controller.dart';
import '../../controllers/shop_controller.dart';
import '../../models/all_items.dart';
import '../../models/clothes_item.dart';
import '../../constants/app_dimensions.dart';
import '../clothes_slot.dart';

class ShopCategoryDialog extends StatelessWidget {
  final ClothesCategory category;
  final String label;
  final int playerLevel;
  final ShopController shopController;
  final InventoryController inventoryController;

  const ShopCategoryDialog({
    super.key,
    required this.category,
    required this.label,
    required this.playerLevel,
    required this.shopController,
    required this.inventoryController,
  });

  //Clothes--------------------------------------

  bool _isOwned(String itemId) {
    final inv = inventoryController.inventory;
    if (inv == null) return false;

    return inv.items.any(
      (invItem) => invItem.item.id == itemId && invItem.quantity > 0,
    );
  }

  List<ClothesItem> get availableCategoryItems => clothesItems
      .where((item) => item.category == category && !_isOwned(item.id))
      .toList();

  bool get _categoryHasItems =>
      clothesItems.any((item) => item.category == category);

  //--------------------------------------------

  void showPurchaseConfirmation(BuildContext context, ClothesItem item) {
    final currentMoney = shopController.pouController.pou?.money ?? 0;
    final String? blockedReason;
    if (item.requiredLevel > playerLevel) {
      blockedReason = 'Wymagany poziom: ${item.requiredLevel}';
    } else if (currentMoney < item.price) {
      blockedReason = 'Brak środków';
    } else {
      blockedReason = null;
    }

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          'Czy chcesz kupić ${item.label} za ${item.price} monet?',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        content: blockedReason == null
            ? null
            : Text(
                blockedReason,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Nie'),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: blockedReason != null
                ? null
                : () async {
                    final success = await shopController.buyItem(item);
                    if (!dialogContext.mounted) return;
                    Navigator.of(dialogContext).pop();

                    if (!success && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          hitTestBehavior: HitTestBehavior.deferToChild,
                          content: Text('Nie udało się kupić przedmiotu.'),
                        ),
                      );
                    }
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
        child: ListenableBuilder(
          listenable: Listenable.merge([
            inventoryController,
            shopController.pouController,
          ]),
          builder: (context, _) {
            final items = availableCategoryItems;

            return Column(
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
                  child: items.isEmpty
                      ? Center(
                          child: Text(
                            _categoryHasItems
                                ? 'Wszystko z tej kategorii zostało kupione!'
                                : 'Brak ubrań w tej kategorii.',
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
                                  showShopInfo: true,
                                ),
                              ),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final isLevelLocked =
                                item.requiredLevel > playerLevel;

                            return ClothesSlot(
                              item: item,
                              onTap: () =>
                                  showPurchaseConfirmation(context, item),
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
            );
          },
        ),
      ),
    );
  }
}
