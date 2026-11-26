import 'dart:async';

import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/shop_controller.dart';
import '../controllers/sound_controller.dart';

import '../widgets/room/room_bottom_bar.dart';
import '../widgets/clothes_list_widget.dart';
import '../widgets/clothes_category_dialog.dart';
import '../widgets/shop/shop_window_dialog.dart';

import '../constants/app_dimensions.dart';
import '../models/all_items.dart';

class BedroomScreen extends StatefulWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final SoundController soundController;
  final ShopController shopController;

  const BedroomScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
    required this.soundController,
    required this.shopController,
  });

  @override
  State<BedroomScreen> createState() => _BedroomScreenState();
}

class _BedroomScreenState extends State<BedroomScreen> {
  bool _sleepSoundPlaying = false;

  Future<void> _syncSleepSound(bool isSleeping) async {
    if (isSleeping == _sleepSoundPlaying) return;

    _sleepSoundPlaying = isSleeping;
    if (isSleeping) {
      await widget.soundController.startSleepSound();
    } else {
      await widget.soundController.stopSleepSound();
    }
  }

  @override
  void dispose() {
    unawaited(widget.soundController.stopSleepSound());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.pouController,
      builder: (context, _) {
        final isSleeping = widget.pouController.pou!.isSleeping;
        unawaited(_syncSleepSound(isSleeping));

        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/screens/bedroom.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              filterQuality: FilterQuality.high,
            ),

            if (isSleeping)
              Positioned.fill(
                child: IgnorePointer(
                  child: Image.asset(
                    'assets/images/student/sleep.png',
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
                              children: widget.pouController.getStudentLayers(),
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
                                final inv =
                                    widget.inventoryController.inventory;
                                final ownedItems = clothesItems.where((item) {
                                  final isOwned =
                                      inv?.items.any(
                                        (invItem) =>
                                            invItem.item.id == item.id &&
                                            invItem.quantity > 0,
                                      ) ??
                                      false;
                                  return item.category == category && isOwned;
                                }).toList();

                                showDialog(
                                  context: context,
                                  builder: (context) => ClothesCategoryDialog(
                                    category: category,
                                    items: ownedItems,
                                    pouController: widget.pouController,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/wardrobe.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: IconButton(
                    onPressed: () async {
                      final isGoingToSleep =
                          !widget.pouController.pou!.isSleeping;

                      if (!isGoingToSleep) {
                        await widget.soundController.stopSleepSound();
                      }

                      await widget.soundController.playEffectAndWait(
                        'lamp_switch.mp3',
                      );
                      await widget.pouController.switchSleepState(
                        isGoingToSleep,
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/bed.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  right: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => ShopWindowDialog(
                          playerLevel: widget.pouController.pou!.level,
                          shopController: widget.shopController,
                          inventoryController: widget.inventoryController,
                        ),
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/shop.png',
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
