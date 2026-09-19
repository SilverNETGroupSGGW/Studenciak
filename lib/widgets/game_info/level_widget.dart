import 'package:flutter/material.dart';
import '../../controllers/pou_controller.dart';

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
                Image.asset(
                  'lib/assets/icons/student.png',
                  fit: BoxFit.contain,
                  width: 50,
                  height: 50,
                ),
                Text(
                  '${pou.level}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            );
      },
    );
  }
}