import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/models/room_type.dart';
import 'package:pou_student/widgets/room/room_bottom_bar.dart';

class BedroomScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final RoomType roomType = RoomType.bedroom;

  const BedroomScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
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
              IgnorePointer(
                child: Image.asset(
                  'lib/assets/images/student/sleep.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  filterQuality: FilterQuality.high,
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
                  child: Center(
                    child: SizedBox(
                      width: 200,
                      height: 300,
                      child: Stack(
                        alignment: Alignment.center,
                        fit: StackFit.expand,
                        children: [
                          if (isSleeping)
                            Image.asset(
                              'lib/assets/images/student/sleep.png',
                              fit: BoxFit.contain,
                              alignment: Alignment.center,
                              filterQuality: FilterQuality.high,
                            )
                          else
                            ...pouController.getStudentLayers(),
                        ],
                      )
                    )
                  ),
                ),

                RoomBottomBar(
                  left: IconButton(
                    onPressed: () {},
                    icon: Image.asset(
                      'lib/assets/icons/room/wardrobe.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: IconButton(
                    onPressed: () {
                      pouController.switchSleepState(null);
                    },
                    icon: Image.asset(
                      'lib/assets/icons/room/bed.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  right: IconButton(
                    onPressed: () {},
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
