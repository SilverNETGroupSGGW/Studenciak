import '../models/item/game_item.dart';

enum ClothesCategory { hats, tShirts, hoodies, jackets, pants, shoes }

class ClothesItem extends GameItem {
  final ClothesCategory category;

  const ClothesItem({
    required super.id,
    required this.category,
    required String label,
    required String assetPath,
    required super.price,
    required int requiredLevel,
  }) : super(
         name: label,
         imagePath: assetPath,
         levelRequirement: requiredLevel,
       );

  String get label => name;
  String get assetPath => imagePath;
  int get requiredLevel => levelRequirement;
}
