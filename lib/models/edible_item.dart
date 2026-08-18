import 'game_item.dart';
import 'item_effect.dart';

class EdibleItem extends GameItem {

  final ItemEffect effect;

  const EdibleItem({
    required super.id,
    required super.name,
    required super.imagePath,
    required this.effect,
  });



}