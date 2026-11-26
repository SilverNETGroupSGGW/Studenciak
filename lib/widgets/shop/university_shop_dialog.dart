import 'package:flutter/material.dart';
import '../../constants/app_dimensions.dart';
import '../../controllers/pou_controller.dart';
import '../../config/model_config.dart';
import '../../controllers/minigames/pool_minigame.dart';

class UniversityShopDialog extends StatelessWidget {
  final PouController pouController;

  const UniversityShopDialog({super.key, required this.pouController});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final pou = pouController.pou;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Container(
        width: AppDimensions.dialogWidth,
        height: screenHeight * AppDimensions.dialogHeightFactor,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "Kampusowe dobra",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: ListView(
                children: [
                  Card(
                    elevation: 2,
                    child: ListTile(
                      leading: const Icon(
                        Icons.calculate,
                        size: 40,
                        color: Colors.blueAccent,
                      ),
                      title: const Text('Korki z analizy'),
                      subtitle: const Text('Zeruje stres i uczy\n\$50'),
                      isThreeLine: true,
                      onTap: () async {
                        if (pou != null && pou.money >= 50) {
                          final updatedPou = pou.copyWith(
                            money: pou.money - 50,
                            stress: 0,
                            education: (pou.education + 30).clamp(
                              0,
                              ModelConfig.maxEducation,
                            ),
                          );
                          await pouController.savePou(updatedPou);
                          if (context.mounted) {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Stres: 0, Edukacja +30'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Brak środków'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: AppDimensions.iconsPadding),

                  Card(
                    elevation: 2,
                    child: ListTile(
                      leading: const Icon(
                        Icons.pool,
                        size: 40,
                        color: Colors.lightBlue,
                      ),
                      title: const Text('PozaWFowy basen'),
                      subtitle: const Text('Popływaj i spal trochę kcal\n\$8'),
                      isThreeLine: true,
                      onTap: () async {
                        if (pou == null) return;

                        if (pou.beer > 60) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Jesteś pijany, nie pływaj w takim stanie',
                              ),
                              backgroundColor: Colors.orange,
                            ),
                          );
                          return;
                        }

                        if (pou.money >= 8) {
                          final updatedPou = pou.copyWith(money: pou.money - 8);
                          await pouController.savePou(updatedPou);
                          if (context.mounted) {
                            Navigator.pop(context);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    PoolMinigame(pouController: pouController),
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Brak środków'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Zamknij'),
            ),
          ],
        ),
      ),
    );
  }
}
