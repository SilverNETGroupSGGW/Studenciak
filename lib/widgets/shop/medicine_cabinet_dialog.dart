import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../controllers/pou_controller.dart';
import '../../config/model_config.dart';

class MedicineCabinetDialog extends StatelessWidget {
  final PouController pouController;

  const MedicineCabinetDialog({super.key, required this.pouController});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Container(
        width: AppDimensions.dialogWidth,
        height:
            MediaQuery.sizeOf(context).height *
            AppDimensions.dialogHeightFactor,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "Apteczka",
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
                builder: (context, child) {
                  final pou = pouController.pou;
                  if (pou == null) return const SizedBox.shrink();

                  final bool canAfford = pou.money >= 5;
                  final bool isFullHp = pou.hp >= ModelConfig.maxHp;

                  return GridView.count(
                    crossAxisCount: AppDimensions.nColumns,
                    crossAxisSpacing: AppDimensions.columnsSpacing,
                    mainAxisSpacing: AppDimensions.lineSpacing,
                    childAspectRatio: AppDimensions.shape,
                    children: [
                      _buildPillTile(context, pou, canAfford, isFullHp),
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

  Widget _buildPillTile(
    BuildContext context,
    pou,
    bool canAfford,
    bool isFullHp,
  ) {
    final bool isDisabled = !canAfford || isFullHp;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: isDisabled
          ? null
          : () async {
              final updatedPou = pou.copyWith(
                money: pou.money - 5,
                hp: (pou.hp + 5).clamp(0, ModelConfig.maxHp),
              );

              await pouController.savePou(updatedPou);

              if (context.mounted) {
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    hitTestBehavior: HitTestBehavior.deferToChild,
                    content: Text('+5 HP'),
                    duration: Duration(seconds: 1),
                  ),
                );
              }
            },
      child: Card(
        color: isDisabled ? Colors.grey[200] : Colors.white,
        elevation: isDisabled ? 0 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade300),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.iconsPadding),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.medical_services,
                  size: 36,
                  color: isDisabled ? Colors.grey : Colors.redAccent,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Piguły na\nwszystko',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  isFullHp ? 'Zdrowy' : '\$5',
                  style: TextStyle(
                    color: isFullHp
                        ? Colors.grey
                        : (canAfford ? Colors.green : Colors.red),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
