import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';
import '../models/game_item.dart';
import '../models/item_list.dart';

class HomeBottomBar extends StatelessWidget {
  final PouController pouController;

  const HomeBottomBar({
    super.key,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white.withValues(alpha: 0.4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () {
              // TODO: sth
            },
            icon: const Icon(Icons.cleaning_services),
          ),

          ...item_list.map(
            (item) => Draggable<GameItem>(
              data: item,

              feedback: Image.asset(
                item.imagePath,
                width: 50,
                height: 50,
              ),

              childWhenDragging: Opacity(
                opacity: 0.3,
                child: Image.asset(
                  item.imagePath,
                  width: 50,
                  height: 50,
                ),
              ),

              child: Image.asset(
                item.imagePath,
                width: 50,
                height: 50,
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              // TODO: sth
            },
            icon: const Icon(Icons.sports_esports),
          ),
        ],
      ),
    );
  }
}