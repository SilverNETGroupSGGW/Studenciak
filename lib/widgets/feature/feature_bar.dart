import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../controllers/pou_controller.dart';
import 'feature_box.dart';

class FeatureBar extends StatelessWidget {
  final PouController pouController;

  const FeatureBar({super.key, required this.pouController});

  @override
  Widget build(BuildContext context) {
    final pou = pouController.pou;

    if (pou == null) {
      return const SizedBox.shrink();
    }

    return Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  FeatureBox(
                    value: pou.hp / 100,
                    icon: SvgPicture.asset(
                      'lib/assets/icons/status/heart.svg',
                      width: 32,
                      height: 32,
                    ),
                  ),
                  FeatureBox(
                    value: pou.energy / 100,
                    icon: SvgPicture.asset(
                      'lib/assets/icons/status/bolt.svg',
                      width: 32,
                      height: 32,
                    ),
                  ),
                  FeatureBox(
                    value: pou.hunger / 100,
                    icon: SvgPicture.asset(
                      'lib/assets/icons/status/plate.svg',
                      width: 32,
                      height: 32,
                    ),
                  ),
                  FeatureBox(
                    value: pou.happiness / 100,
                    icon: SvgPicture.asset(
                      'lib/assets/icons/status/happiness.svg',
                      width: 32,
                      height: 32,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
    }
}

