import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/widgets/room/room_bottom_bar.dart';
import '../models/enums/room_type.dart';
import 'package:pou_student/controllers/minigames/learning_controller.dart';

class UniScreen extends StatelessWidget {
  final PouController pouController;
  final InventoryController inventoryController;
  final RoomType roomType = RoomType.university;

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
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'lib/assets/images/screens/university.png',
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
                            children: [
                              ...pouController.getStudentLayers(),
                            ],
                          )
                      )
                  ),
                ),

                RoomBottomBar(
                  left: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Learning(pouController: pouController),
                        ),
                      );
                    },
                    icon: Image.asset(
                      'lib/assets/icons/room/book.png',
                      width: 50,
                      height: 50,
                    ),
                  ),
                  center: IconButton(
                    onPressed: () {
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
                                      image: AssetImage('lib/assets/images/screens/calendar_page.png'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top: 10,
                                        right: 10,
                                        child: IconButton(
                                          icon: const Icon(Icons.close, color: Colors.black, size: 32),
                                          onPressed: () => Navigator.pop(context),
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
                      'lib/assets/icons/room/calendar.png',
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
