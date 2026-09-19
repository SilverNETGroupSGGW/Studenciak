import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../controllers/pou_controller.dart';
import 'status_box.dart';
import '../../config/model_config.dart';

class FeatureBar extends StatelessWidget {
  final PouController pouController;

  const FeatureBar({super.key, required this.pouController});

  @override
  Widget build(BuildContext context) {
    final pou = pouController.pou;

    if (pou == null) {
      return const SizedBox.shrink();
    }

    return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          FeatureBox(
            value: pou.hp / ModelConfig.maxHp,
            icon: SvgPicture.asset(
              'lib/assets/icons/status/heart.svg',
              width: 32,
              height: 32,
            ),
          ),
          FeatureBox(
            value: pou.energy / ModelConfig.maxEnergy,
            icon: SvgPicture.asset(
              'lib/assets/icons/status/bolt.svg',
              width: 32,
              height: 32,
            ),
          ),
          FeatureBox(
            value: pou.hunger / ModelConfig.maxHunger,
            icon: SvgPicture.asset(
              'lib/assets/icons/status/plate.svg',
              width: 32,
              height: 32,
            ),
          ),
          FeatureBox(
            value: pou.happiness / ModelConfig.maxHappiness,
            icon: SvgPicture.asset(
              'lib/assets/icons/status/happiness.svg',
              width: 32,
              height: 32,
            ),
          ),
          TextButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => Dialog(child: Container()),
              );
            },
            child: const Text('More'),
          ),
        ],
      );
  }
}

