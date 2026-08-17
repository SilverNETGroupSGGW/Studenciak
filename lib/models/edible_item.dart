import 'game_item.dart';

abstract class EdibleItem extends GameItem {

  const EdibleItem({
    required super.id,
    required super.name,
    required super.imagePath,
    required super.effect,
  });
}