import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/models/room_type.dart';
import 'package:pou_student/widgets/room_bottom_bar.dart';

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
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'lib/assets/images/screens/bedroom.png',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                'lib/assets/images/student/student_lump.png',
                width: 200,
                height: 300,
              ),
            )
          ),
          /*ListenableBuilder(
            listenable: inventoryController,
            builder: (context, child) {

            },
          ),*/

          RoomBottomBar(
            left: IconButton( 
              onPressed: () {
                // Handle left button press
              },
              icon:  Image.asset(
                'lib/assets/icons/placeholder.png',
                width: 50,
                height: 50,
              ),
            ), 
            center: IconButton( 
              onPressed: () {
                // Handle left button press
              },
              icon:  Image.asset(
                'lib/assets/icons/placeholder.png',
                width: 50,
                height: 50,
              ),
            ),
            right: IconButton( 
              onPressed: () {
                // Handle left button press
              },
              icon:  Image.asset(
                'lib/assets/icons/placeholder.png',
                width: 50,
                height: 50,
              ),
            ),
          ),
        ],
      ),
    );
  }
}