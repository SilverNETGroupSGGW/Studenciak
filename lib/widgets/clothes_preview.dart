import 'package:flutter/material.dart';

import '../models/clothes_item.dart';

/// Shows only the part of a full-body clothes layer that contains the garment.
class ClothesPreview extends StatelessWidget {
  final ClothesItem item;

  const ClothesPreview({super.key, required this.item});

  // Proportions of the 1312x3160 student layers.
  static const double _layerWidth = 131.2;
  static const double _layerHeight = 316;

  /// Region of the layer occupied by the category, as fractions of its size.
  Rect get _region {
    switch (item.category) {
      case ClothesCategory.hats:
        return const Rect.fromLTRB(0, 0, 1, 0.36);
      case ClothesCategory.tShirts:
        return const Rect.fromLTRB(0.15, 0.35, 0.85, 0.67);
      case ClothesCategory.hoodies:
      case ClothesCategory.jackets:
        return const Rect.fromLTRB(0.05, 0.33, 0.95, 0.72);
      case ClothesCategory.pants:
        return const Rect.fromLTRB(0.15, 0.63, 0.85, 1);
      case ClothesCategory.shoes:
        return const Rect.fromLTRB(0.2, 0.93, 0.7, 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final region = _region;

    return FittedBox(
      child: SizedBox(
        width: region.width * _layerWidth,
        height: region.height * _layerHeight,
        child: Stack(
          children: [
            Positioned(
              left: -region.left * _layerWidth,
              top: -region.top * _layerHeight,
              width: _layerWidth,
              height: _layerHeight,
              child: Image.asset(item.assetPath, fit: BoxFit.contain),
            ),
          ],
        ),
      ),
    );
  }
}
