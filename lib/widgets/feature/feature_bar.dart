import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../controllers/pou_controller.dart';
import 'feature_box.dart';
import '../status_window.dart';
import '../money_widget.dart';

class FeatureBar extends StatelessWidget {
  final PouController pouController;

  const FeatureBar({super.key, required this.pouController});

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
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => StatusScreen(pou: pou),
              );
            },
            child: SizedBox(
              height: 98,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Money - maksymalnie z lewej
                  Align(
                    alignment: const Alignment(-1, -0.75),
                    child: MoneyWidget(pou: pou),
                  ),

                  // Staty
                  Padding(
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
                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => Dialog(
                                child: Container(
                                  width: 200,
                                  height: 200,
                                  color: const Color(0xFFE4E4E4),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE4E4E4),
                            foregroundColor: Colors.black,
                            elevation: 0,
                            side: const BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'More',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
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
