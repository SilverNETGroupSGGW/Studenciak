import 'package:flutter/material.dart';
import '../models/clothes_item.dart';

class ClothesCategoryDialog extends StatelessWidget {
  const ClothesCategoryDialog({
    super.key,
    required this.category,
  });

  final ClothesCategory category;

  String get title {
    switch (category) {
      case ClothesCategory.hats:
        return 'Hats';
      case ClothesCategory.tShirts:
        return 'T-shirts';
      case ClothesCategory.hoodies:
        return 'Hoodies';
      case ClothesCategory.jackets:
        return 'Jackets';
      case ClothesCategory.pants:
        return 'Pants';
      case ClothesCategory.shoes:
        return 'Shoes';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        child: SizedBox(
            width: 360,
            height: MediaQuery.sizeOf(context).height * 0.8,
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

                  /*const Expanded(
                    child: Center(),
                  ),*/

                  FilledButton.tonal(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
        ),
    );
  }
}