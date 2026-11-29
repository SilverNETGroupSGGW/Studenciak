import 'package:flutter/material.dart';

import '../../controllers/pou_controller.dart';
import 'level_bar_widget.dart';

class LevelWidget extends StatelessWidget {
  final PouController pouController;

  const LevelWidget({super.key, required this.pouController});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: pouController,
      builder: (context, child) {
        final pou = pouController.pou;

        if (pou == null) {
          return const SizedBox.shrink();
        }

        return Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => LevelBarWidget(
                    pouController: pouController,
                  ).build(context),
                );
              },
              icon: Image.asset(
                'assets/icons/student.png',
                width: 50,
                height: 50,
              ),
            ),
            IgnorePointer(
              child: Text(
                '${pou.level}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
