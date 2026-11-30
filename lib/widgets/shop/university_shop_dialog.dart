import 'package:flutter/material.dart';
import '../../constants/app_dimensions.dart';
import '../../controllers/pou_controller.dart';
import '../../controllers/sound_controller.dart';
import '../../config/model_config.dart';
import '../../controllers/minigames/pool_minigame.dart';

class UniversityShopDialog extends StatelessWidget {
  final PouController pouController;
  final SoundController soundController;

  const UniversityShopDialog({
    super.key,
    required this.pouController,
    required this.soundController,
  });

  Future<void> _buyTutoring(BuildContext context) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final success = await pouController.buyTutoring();
    if (!success || !context.mounted) return;

    navigator.pop();
    messenger.showSnackBar(
      const SnackBar(
        hitTestBehavior: HitTestBehavior.deferToChild,
        content: Text(
          'Stres: 0, Edukacja +${ActivityConfig.tutoringEducationGain}',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _enterPool(BuildContext context) async {
    final navigator = Navigator.of(context);

    final success = await pouController.enterPool();
    if (!success || !context.mounted) return;

    navigator.pop();
    navigator.push(
      MaterialPageRoute(
        builder: (context) => PoolMinigame(
          pouController: pouController,
          soundController: soundController,
        ),
      ),
    );
  }

  Widget _buildOffer({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
    required int price,
    required String? blockedReason,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        enabled: blockedReason == null,
        leading: Icon(
          icon,
          size: 40,
          color: blockedReason == null ? color : Colors.grey,
        ),
        title: Text(title),
        subtitle: Text.rich(
          TextSpan(
            text: '$description\n\$$price',
            children: [
              if (blockedReason != null)
                TextSpan(
                  text: '\n$blockedReason',
                  style: const TextStyle(color: Colors.red),
                ),
            ],
          ),
        ),
        isThreeLine: true,
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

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
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: ListenableBuilder(
                listenable: pouController,
                builder: (_, _) {
                  if (pouController.pou == null) {
                    return const SizedBox.shrink();
                  }

                  String? missingFunds(int price) =>
                      pouController.canAfford(price) ? null : 'Brak środków';

                  return ListView(
                    children: [
                      _buildOffer(
                        icon: Icons.calculate,
                        color: Colors.blueAccent,
                        title: 'Korki z analizy',
                        description: 'Zeruje stres i uczy',
                        price: ActivityConfig.tutoringPrice,
                        blockedReason: missingFunds(
                          ActivityConfig.tutoringPrice,
                        ),
                        onTap: () => _buyTutoring(context),
                      ),

                      const SizedBox(height: AppDimensions.iconsPadding),

                      _buildOffer(
                        icon: Icons.pool,
                        color: Colors.lightBlue,
                        title: 'PozaWFowy basen',
                        description: 'Popływaj i spal trochę kcal',
                        price: ActivityConfig.poolPrice,
                        blockedReason: pouController.isDrunk
                            ? 'Jesteś pijany, nie pływaj w takim stanie'
                            : missingFunds(ActivityConfig.poolPrice),
                        onTap: () => _enterPool(context),
                      ),
                    ],
                  );
                },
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
