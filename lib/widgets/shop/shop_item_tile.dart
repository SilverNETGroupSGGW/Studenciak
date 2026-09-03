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
    return SizedBox(
      height: 100,
      child: Card(
        margin: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 4,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Image.asset(
                item.imagePath,
                width: 60,
                height: 60,
                fit: BoxFit.contain,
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row (
                    children: [ Text(
                                '${item.price}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Image.asset(
                                'lib/assets/icons/money.png',
                                width: 20,
                                height: 20,
                              ),]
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
      ),
    );
  }
}