class GameItem {
  final String id;
  final String name;
  final String imagePath;
  final int price;
  final int levelRequirement;

  const GameItem({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.levelRequirement,
  });
}
