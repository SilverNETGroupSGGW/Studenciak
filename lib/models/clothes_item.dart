enum ClothesCategory{
  hats,
  tShirts,
  hoodies,
  jackets,
  pants,
  shoes,
}

class ClothesItem {
  const ClothesItem({
    required this.category,
    required this.label,
    required this.assetPath,
  });

  final ClothesCategory category;
  final String label;
  final String assetPath;
}