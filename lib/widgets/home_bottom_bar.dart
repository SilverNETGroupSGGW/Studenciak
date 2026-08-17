import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';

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
              // TODO: sth1
            },
            icon: const Icon(Icons.cleaning_services),
          ),

          Draggable<String>(
            data: 'food',
            feedback: const Icon(
              Icons.restaurant,
              size: 50,
            ),
            child: const Icon(
              Icons.restaurant,
              size: 50,
            ),
          ),

          IconButton(
            onPressed: () {
              // TODO: sth3
            },
            icon: const Icon(Icons.sports_esports),
          ),
        ],
      ),
    );
  }
}