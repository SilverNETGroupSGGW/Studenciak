import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/widgets/room_bottom_bar.dart';
import '../models/enums/room_type.dart';

class BathroomScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final RoomType roomType = RoomType.bathroom;

  const BathroomScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: pouController,
        builder: (context, _) {
          final isTakingShower = pouController.pou!.isTakingShower;

          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'lib/assets/images/screens/bathroom.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
                filterQuality: FilterQuality.high,
              ),

              if (isTakingShower)
                IgnorePointer(
                  child: Image.asset(
                    'lib/assets/images/student/shower.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    filterQuality: FilterQuality.high,
                  ),
                ),

              Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        if (!isTakingShower)
                          Center(
                            child: Image.asset(
                              'lib/assets/images/student/student_lump.png',
                              width: 200,
                              height: 300,
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                            ),
                          ),
                      ],
                    ),
                  ),

                  RoomBottomBar(
                    left: IconButton(
                      onPressed: () {
                        //pouController.switchShowerState(null); (!)
                      },
                      icon:  Image.asset(
                        'lib/assets/icons/shower.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                    center: IconButton(
                      onPressed: () {
                      },
                      icon:  Image.asset(
                        'lib/assets/icons/placeholder.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                    right: IconButton(
                      onPressed: () {
                      },
                      icon:  Image.asset(
                        'lib/assets/icons/shop.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        }
    );
  }
}