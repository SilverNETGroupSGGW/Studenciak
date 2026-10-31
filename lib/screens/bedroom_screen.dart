import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/sound_controller.dart';

import '../widgets/room/room_bottom_bar.dart';
import '../widgets/clothes_list_widget.dart';
import '../widgets/clothes_category_dialog.dart';
import '../widgets/shop/shop_window_dialog.dart';

import '../constants/app_dimensions.dart';

class BedroomScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final SoundController soundController;

  const BedroomScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.soundController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: pouController,
      builder: (context, _) {
        final isSleeping = pouController.pou!.isSleeping;

        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'lib/assets/images/screens/bedroom.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              filterQuality: FilterQuality.high,
            ),

            if (isSleeping)
              Positioned.fill(
                child: IgnorePointer(
                  child: Image.asset(
                    'lib/assets/images/student/sleep.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),

            if (isSleeping)
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(color: Colors.black.withValues(alpha: 0.45)),
                ),
              ),

            Column(
              children: [
                Expanded(
                  child: isSleeping
                      ? const SizedBox.shrink()
                      : Center(
                          child: SizedBox(
                            width: 200,
                            height: 300,
                            child: Stack(
                              alignment: Alignment.center,
                              fit: StackFit.expand,
                              children: pouController.getStudentLayers(),
                            ),
                          ),
                        ),
                ),

                RoomBottomBar(
                  left: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (dialogContext) => Dialog(
                          child: SizedBox(
                            width: AppDimensions.dialogWidth,
                            height:
                                MediaQuery.sizeOf(dialogContext).height *
                                AppDimensions.dialogHeightFactor,
                            child: ClothesListWidget(
                              onCategorySelected: (category) {
                                showDialog(
                                  context: dialogContext,
                                  builder: (context) =>
                                      ClothesCategoryDialog(category: category),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    icon: Image.asset(
                      'lib/assets/icons/room/wardrobe.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: IconButton(
                    onPressed: () async {
                      await soundController.playEffectAndWait('lamp_switch.mp3');
                      await pouController.switchSleepState(null);
                    },
                    icon: Image.asset(
                      'lib/assets/icons/room/bed.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  right: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => const ShopWindowDialog(),
                      );
                    },
                    icon: Image.asset(
                      'lib/assets/icons/room/shop.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
