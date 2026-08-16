import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../controllers/pou_controller.dart';
import 'stat_box.dart';
import 'stats_window.dart';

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

        return Container(
          color: Colors.white.withValues(alpha: 0.4),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector( 
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => StatScreen(pou: pou),
                );
              },
              child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                StatBox(
                  value: pou.hp / 100,
                  icon: SvgPicture.asset(
                    'lib/assets/icons/heart.svg',
                    width: 32,
                    height: 32,
                  ),
                ),
                StatBox(
                  value: pou.energy / 100,
                  icon: SvgPicture.asset(
                    'lib/assets/icons/bolt.svg',
                    width: 32,
                    height: 32,
                  ),
                ),
                StatBox(
                  value: pou.hunger / 100,
                  icon: SvgPicture.asset(
                    'lib/assets/icons/plate.svg',
                    width: 32,
                    height: 32,
                  ),
                ),
                StatBox(
                  value: pou.happiness / 100,
                  icon: SvgPicture.asset(
                    'lib/assets/icons/happiness.svg',
                    width: 32,
                    height: 32,
                  ),
                ),
              ],
            ),
          ),
        ),
        );
      },
    );
  }
}