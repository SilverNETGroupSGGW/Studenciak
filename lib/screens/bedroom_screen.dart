import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/models/inventory_item.dart';
import 'package:pou_student/models/room_type.dart';
import 'package:pou_student/widgets/room_bottom_bar.dart';
import 'package:pou_student/widgets/item_list_widget.dart';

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
            'lib/assets/images/bedroom.png',
          ),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
        ),
      ),
      child: Column(
        children: [
          Text(
            'Bedroom',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Center(
              child: Image.asset(
                'lib/assets/images/bedroom.png',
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
        ],
      ),
    );
  }
}