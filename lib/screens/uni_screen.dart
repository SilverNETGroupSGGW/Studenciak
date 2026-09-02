import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/widgets/room/room_bottom_bar.dart';
import '../models/enums/room_type.dart';

class UniScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final RoomType roomType = RoomType.bathroom;

  const UniScreen({
    super.key,
    required this.pouController,
    required this.inventoryController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: pouController,
        builder: (context, _) {
          final isLearning = pouController.pou!.isLearning;

          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'lib/assets/images/screens/university.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
                filterQuality: FilterQuality.high,
              ),

              if (isLearning)
                IgnorePointer(
                  child: Image.asset(
                    'lib/assets/icons/room/book.png',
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
                        if (!isLearning)
                          ...pouController.getStudentLayers().map((imagePath) =>
                              Center(
                              child: Image.asset(
                              imagePath,
                              width: 200,
                              height: 300,
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  RoomBottomBar(
                    left: IconButton(
                      onPressed: () {
                        pouController.switchLearnState(null);
                      },
                      icon:  Image.asset(
                        'lib/assets/icons/room/book.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                    center: IconButton(
                      onPressed: () {
                        //open calendar
                      },
                      icon:  Image.asset(
                        'lib/assets/icons/room/calendar.png',
                        width: 50,
                        height: 50,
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