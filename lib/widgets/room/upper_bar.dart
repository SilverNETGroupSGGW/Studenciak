import 'package:flutter/material.dart';
import '../../controllers/pou_controller.dart';

import '../status/status_window.dart';
import '../status/feature_bar.dart';

import '../game_info/money_widget.dart';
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: SizedBox(
            height: 60,
            child: Row(
              spacing: 8,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 90),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: MoneyWidget(money: pou.money),
                  ),
                ),

                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: GestureDetector(
                      // Also react to taps in the gaps between the boxes.
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => ListenableBuilder(
                            listenable: pouController,
                            builder: (context, _) =>
                                StatusScreen(pou: pouController.pou!),
                          ),
                        );
                      },
                      child: FeatureBar(pouController: pouController),
                    ),
                  ),
                ),

                LevelWidget(pouController: pouController),
              ],
            ),
          ),
        );
      },
    );
  }
}
