
import 'package:flutter/material.dart';
import '../models/clothes_item.dart';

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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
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
              child: Image.asset(
                item.assetPath,
                fit: BoxFit.contain,
              ),
            ),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (showShopInfo) ...[
              Text('Cena: ${item.price}'),
              Text('Poziom: ${item.requiredLevel}'),
            ],
            if (isLocked)
              const Text(
                'Zablokowane',
                style: TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
