import 'package:flutter/material.dart';
import '../models/clothes_item.dart';
import 'clothes_preview.dart';

class ClothesSlot extends StatelessWidget {
  final ClothesItem item;
  final VoidCallback onTap;
  final bool isLocked;
  final bool showShopInfo;

  const ClothesSlot({
    super.key,
    required this.item,
    required this.onTap,
    this.isLocked = false,
    this.showShopInfo = true,
  });

  /// Tile height that keeps the preview visible at any system text size.
  static double heightFor(BuildContext context, {required bool showShopInfo}) {
    final lineHeight = MediaQuery.textScalerOf(context).scale(14) * 1.5;
    return 100 + lineHeight * (showShopInfo ? 5 : 2);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.brown),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox.expand(child: ClothesPreview(item: item)),
            ),
            Text(
              item.label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            if (showShopInfo) ...[
              _buildInfo('Cena: ${item.price}'),
              _buildInfo('Poziom: ${item.requiredLevel}'),
            ],
            if (isLocked) _buildInfo('Zablokowane', color: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(String text, {Color? color}) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, style: TextStyle(color: color)),
    );
  }
}
