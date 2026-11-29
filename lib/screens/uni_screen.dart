import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/sound_controller.dart';
import '../controllers/minigames/learning_controller.dart';

import '../widgets/room/room_bottom_bar.dart';
import '../widgets/shop/university_shop_dialog.dart';

class UniScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final SoundController soundController;

  const UniScreen({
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
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/screens/university.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              filterQuality: FilterQuality.high,
            ),

            Column(
              children: [
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: 200,
                      height: 300,
                      child: Stack(
                        alignment: Alignment.center,
                        fit: StackFit.expand,
                        children: [...pouController.getStudentLayers()],
                      ),
                    ),
                  ),
                ),

                RoomBottomBar(
                  left: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              Learning(pouController: pouController),
                        ),
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/book.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: IconButton(
                    onPressed: () async {
                      await pouController.assignNewDailyTask();

                      if (!context.mounted) {
                        return;
                      }

                      final pou = pouController.pou!;
                      String taskStatus = "";

                      if (pou.taskFailed) {
                        taskStatus =
                            "\n\nZadanie zakończone, poziom stresu wzrasta";
                      } else if (pou.taskThresholdReached ||
                          (pou.taskType == 1 &&
                              pou.taskProgress >= pou.taskTarget1) ||
                          pou.taskType == 3) {
                        taskStatus = "\n\nWymagania spełnione, utrzymaj je";
                      }

                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return Dialog(
                            backgroundColor: Colors.transparent,
                            insetPadding: const EdgeInsets.all(20),
                            child: AspectRatio(
                              aspectRatio: 850 / 1100,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  image: const DecorationImage(
                                    image: AssetImage(
                                      'assets/images/screens/calendar_page.png',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 10,
                                      right: 10,
                                      child: IconButton(
                                        icon: const Icon(
                                          Icons.close,
                                          color: Colors.black,
                                          size: 32,
                                        ),
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ),

                                    Positioned.fill(
                                      top: 64,
                                      left: 20,
                                      right: 20,
                                      bottom: 20,
                                      child: Center(
                                        child: SingleChildScrollView(
                                          child: Container(
                                            padding: const EdgeInsets.all(20),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(
                                                alpha: 0.85,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                color: Colors.grey.withValues(
                                                  alpha: 0.5,
                                                ),
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Text(
                                                  'Zadanie na dziś:',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                                const SizedBox(height: 15),
                                                Text(
                                                  pou.taskDescription +
                                                      taskStatus,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    color: Colors.black,
                                                    height: 1.3,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    icon: Image.asset(
                      'assets/icons/room/calendar.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  right: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => UniversityShopDialog(
                          pouController: pouController,
                          soundController: soundController,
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
