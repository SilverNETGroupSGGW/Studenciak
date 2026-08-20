import 'package:flutter/material.dart';
import 'package:pou_student/models/game_item.dart';

class ShopItemTile extends StatelessWidget {
  final GameItem item;
  final VoidCallback onBuy;

  const ShopItemTile({
    super.key,
    required this.item,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.asset(
              item.imagePath,
              width: 60,
              height: 60,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Column(
              children: [
                Text(
                  '${item.price}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton(
                  onPressed: onBuy,
                  child: const Text('BUY'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}