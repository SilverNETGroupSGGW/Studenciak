import 'package:flutter/material.dart';
import '../../models/item/game_item.dart';

class ShopItemTile extends StatelessWidget {
  final GameItem item;
  final VoidCallback onBuy;
  final int playerLevel;
  final bool canAfford;

  const ShopItemTile({
    super.key,
    required this.item,
    required this.onBuy,
    required this.playerLevel,
    required this.canAfford,
  });

  @override
  Widget build(BuildContext context) {
    final unlocked = playerLevel >= item.levelRequirement;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Image.asset(
              item.imagePath,
              width: 48,
              height: 60,
              fit: BoxFit.contain,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 8),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      '${item.price}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: canAfford ? null : Colors.red,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Image.asset(
                      'assets/icons/money.png',
                      width: 20,
                      height: 20,
                    ),
                  ],
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  onPressed: unlocked ? onBuy : null,
                  child: Text(
                    unlocked ? 'Kup' : 'LVL ${item.levelRequirement}',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
