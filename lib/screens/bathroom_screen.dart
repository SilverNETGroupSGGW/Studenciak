import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/widgets/room/room_bottom_bar.dart';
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
                    'lib/assets/images/student/placeholder.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    filterQuality: FilterQuality.high,
                  ),
                ),

              Column(
                children: [
                  Expanded(
                    child: DragTarget<String>(
                      onAcceptWithDetails: (details) {
                        if (details.data == 'soap') {
                          pouController.switchShowerState(null);
                        }
                      },
                      builder: (context, candidateData, rejectedData) {
                        final isSoapHovered = candidateData.contains('soap');

                        return Stack(
                          children: [
                            ...pouController.getStudentLayers().map((imagePath) =>
                              Center(
                                child: Image.asset(
                                  imagePath,
                                  width: 200,
                                  height: 300,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            if (isTakingShower && !isSoapHovered)
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: Image.asset(
                                    'lib/assets/images/student/placeholder.png',
                                    fit: BoxFit.cover,
                                    alignment: Alignment.center,
                                    filterQuality: FilterQuality.high,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),

                  RoomBottomBar(
                    left: IconButton(
                      onPressed: () {
                        pouController.switchShowerState(null);
                      },
                      icon:  Image.asset(
                        'lib/assets/icons/room/shower.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                    center: Draggable<String>(
                      data: 'soap',
                      feedback: Image.asset(
                        'lib/assets/icons/room/soap.png',
                        width: 60,
                        height: 60,
                      ),
                      childWhenDragging: Opacity(
                        opacity: 0.3,
                        child: Image.asset(
                          'lib/assets/icons/room/soap.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                      child: IconButton(
                        onPressed: () {
                          pouController.switchShowerState(null);
                        },
                        icon: Image.asset(
                          'lib/assets/icons/room/soap.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                    ),
                    right: IconButton(
                      onPressed: () {
                      },
                      icon:  Image.asset(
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
        }
    );
  }
}