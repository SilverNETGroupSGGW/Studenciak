import 'package:flutter/material.dart';
import '../../controllers/pou_controller.dart';

class LevelBarWidget {
  final PouController pouController;

  LevelBarWidget({required this.pouController});

  Widget build(BuildContext context) {
    final pou = pouController.pou;

    if (pou == null) {
      return const SizedBox.shrink();
    }

    final currentLevelExperience = pou.level == 1
        ? 0.0
        : pouController.experienceForLevel(pou.level - 1);
    final nextLevelExperience = pouController.experienceForLevel(pou.level);
    final levelExperience = nextLevelExperience - currentLevelExperience;
    final progress = levelExperience <= 0
        ? 0.0
        : ((pou.experience - currentLevelExperience) / levelExperience)
              .clamp(0.0, 1.0)
              .toDouble();

    return AlertDialog(
      title: Text('Aktualny poziom: ${pou.level}', textAlign: TextAlign.center),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Następny poziom za: ${(nextLevelExperience - pou.experience).ceil()} XP',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            color: Color.fromARGB(255, 0, 50, 40),
          ),
          const SizedBox(height: 8),
          Text(
            '${pou.experience} / ${nextLevelExperience.ceil()} XP',
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        Center(
          child: TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Zamknij'),
            ),
          ),
        ),
      ],
    );
  }
}
