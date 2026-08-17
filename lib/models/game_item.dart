import 'item_effect.dart';

abstract class GameItem {
  final String id;
  final String name;
  final String imagePath;
  final ItemEffect effect;

  const GameItem({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.effect,
  });
}