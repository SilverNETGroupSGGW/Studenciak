import 'package:flutter/material.dart';
import '../../controllers/pou_controller.dart';
import '../status/status_window.dart';
import '../game_info/money_widget.dart';
import '../status/status_bar.dart';
import '../game_info/level_widget.dart';

class UpperBar extends StatelessWidget {
  final PouController pouController;
  //final GameTimeController gametimeController;

  const UpperBar({
    super.key,
    required this.pouController,
    //  required this.gametimeController,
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
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => StatusScreen(pou: pou),
              );
            },
            child: SizedBox(
              height: 60,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Money - maksymalnie z lewej
                  Align(
                    alignment: Alignment.centerLeft,
                    child: MoneyWidget(money: pou.money),
                  ),

                  // Staty
                  Align(
                    alignment: Alignment.center,
                    child: FeatureBar(pouController: pouController),
                  ),

                  // Level - maksymalnie z prawej
                  Align(
                    alignment: Alignment.centerRight,
                    child: LevelWidget(pouController: pouController),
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
