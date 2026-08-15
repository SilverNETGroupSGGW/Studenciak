import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';

class GameAppBar extends StatelessWidget {
  final PouController pouController;

  const GameAppBar({
    super.key,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    final pou = pouController.pou;

    if (pou == null) {
      return const SizedBox.shrink();
    }

    return ListenableBuilder(
      listenable: pouController,
      builder: (context, child) {
        final pou = pouController.pou!;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Money: ${pou.money}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              Text(
                'Hunger: ${pou.hunger}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              Text(
                'HP: ${pou.happiness}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}